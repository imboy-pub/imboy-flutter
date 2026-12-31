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
class TranslationsEnUs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEnUs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.enUs,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en-US>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEnUs _root = this; // ignore: unused_field

	@override 
	TranslationsEnUs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEnUs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$account$en_US account = _Translations$account$en_US._(_root);
	@override late final _Translations$agent$en_US agent = _Translations$agent$en_US._(_root);
	@override late final _Translations$agentTask$en_US agentTask = _Translations$agentTask$en_US._(_root);
	@override late final _Translations$appeal$en_US appeal = _Translations$appeal$en_US._(_root);
	@override late final _Translations$attachmentManager$en_US attachmentManager = _Translations$attachmentManager$en_US._(_root);
	@override late final _Translations$billing$en_US billing = _Translations$billing$en_US._(_root);
	@override late final _Translations$channel$en_US channel = _Translations$channel$en_US._(_root);
	@override late final _Translations$chat$en_US chat = _Translations$chat$en_US._(_root);
	@override late final _Translations$common$en_US common = _Translations$common$en_US._(_root);
	@override late final _Translations$complaint$en_US complaint = _Translations$complaint$en_US._(_root);
	@override late final _Translations$complaintReason$en_US complaintReason = _Translations$complaintReason$en_US._(_root);
	@override late final _Translations$contact$en_US contact = _Translations$contact$en_US._(_root);
	@override late final _Translations$customerService$en_US customerService = _Translations$customerService$en_US._(_root);
	@override late final _Translations$discovery$en_US discovery = _Translations$discovery$en_US._(_root);
	@override late final _Translations$enterpriseAnnouncements$en_US enterpriseAnnouncements = _Translations$enterpriseAnnouncements$en_US._(_root);
	@override late final _Translations$enterpriseApp$en_US enterpriseApp = _Translations$enterpriseApp$en_US._(_root);
	@override late final _Translations$enterpriseOa$en_US enterpriseOa = _Translations$enterpriseOa$en_US._(_root);
	@override late final _Translations$error$en_US error = _Translations$error$en_US._(_root);
	@override late final _Translations$group$en_US group = _Translations$group$en_US._(_root);
	@override late final _Translations$groupCategory$en_US groupCategory = _Translations$groupCategory$en_US._(_root);
	@override late final _Translations$groupDiscovery$en_US groupDiscovery = _Translations$groupDiscovery$en_US._(_root);
	@override late final _Translations$groupList$en_US groupList = _Translations$groupList$en_US._(_root);
	@override late final _Translations$groupSchedule$en_US groupSchedule = _Translations$groupSchedule$en_US._(_root);
	@override late final _Translations$groupTag$en_US groupTag = _Translations$groupTag$en_US._(_root);
	@override late final _Translations$groupTask$en_US groupTask = _Translations$groupTask$en_US._(_root);
	@override late final _Translations$groupVote$en_US groupVote = _Translations$groupVote$en_US._(_root);
	@override late final _Translations$main$en_US main = _Translations$main$en_US._(_root);
	@override late final _Translations$mention$en_US mention = _Translations$mention$en_US._(_root);
	@override late final _Translations$momentFriendPicker$en_US momentFriendPicker = _Translations$momentFriendPicker$en_US._(_root);
	@override late final _Translations$momentNotify$en_US momentNotify = _Translations$momentNotify$en_US._(_root);
	@override late final _Translations$organization$en_US organization = _Translations$organization$en_US._(_root);
	@override late final _Translations$passport$en_US passport = _Translations$passport$en_US._(_root);
	@override late final _Translations$splash$en_US splash = _Translations$splash$en_US._(_root);
	@override late final _Translations$talkRecord$en_US talkRecord = _Translations$talkRecord$en_US._(_root);
	@override late final _Translations$welcome$en_US welcome = _Translations$welcome$en_US._(_root);
	@override late final _Translations$workspace$en_US workspace = _Translations$workspace$en_US._(_root);
}

// Path: account
class _Translations$account$en_US extends Translations$account$zh_CN {
	_Translations$account$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get account => 'Account';
	@override String get accountSecurity => 'Account security';
	@override String get avatar => 'Avatar';
	@override String get accountSecurityEnhance => 'Enhance account security';
	@override String get bindMobile => 'Bind phone number';
	@override String get bindMobileFor => 'For login, password recovery, and receiving important notifications';
	@override String get linkEmail => 'Link email';
	@override String get linkEmailFor => 'For login, identity verification, and receiving bills';
	@override String get codeSentToEmail => 'Verification code sent to email';
	@override String get codeSentToMobile => 'Verification code sent to mobile';
	@override String get currentDevice => 'Current device';
	@override String get deviceAvailableSpace => 'Device available space';
	@override String get deviceList => 'Device list';
	@override String get deviceName => 'Device name';
	@override String get deviceType => 'Device type';
	@override String get deviceUsedSpace => 'Device used space';
	@override String get siteQuotaRemaining => 'Remaining quota';
	@override String get email => 'Email';
	@override String get forgotPassword => 'Forgot password?';
	@override String get gender => 'Gender';
	@override String get groupQrcode => 'Group QR code';
	@override String get hintLoginAccount => 'Account/Email';
	@override String get logOut => 'Log out';
	@override String get areYouSureLogOut => 'Are you sure you want to log out?';
	@override String get login => 'Login';
	@override String get loginDeviceManagement => 'Login device management';
	@override String get loginEmail => 'Login email';
	@override String get logoutAccount => 'Delete account';
	@override String logoutPendingBanner({required Object date}) => 'Deletion request submitted, expected by ${date}';
	@override String get logoutPendingHeader => 'DELETION REQUEST STATUS';
	@override String get logoutCancelRequest => 'Cancel deletion request';
	@override String get logoutCancelledNote => 'Deletion request cancelled';
	@override String get logoutRetainedHeader => 'DATA RETENTION';
	@override String get logoutRetainedNote => 'After deletion, audit logs and financial records are retained as required by law and anonymised; owned groups, workspaces and channels are transferred to a successor member first';
	@override String get mobile => 'Mobile';
	@override String get mobileQuickLogin => 'Quick login';
	@override String get myAccount => 'My account';
	@override String get myQrcode => 'My QR code';
	@override String get newPassword => 'New password';
	@override String get newlyRegisteredPeople => 'Newly registered';
	@override String get nickname => 'Nickname';
	@override String get nicknameHint => 'Please enter nickname';
	@override String get password => 'Password';
	@override String get recoverPassword => 'Reset password';
	@override String get birthday => 'Birthday';
	@override String get region => 'Region';
	@override String get retypePassword => 'Re-enter password';
	@override String get scanQrCode => 'Scan QR code';
	@override String get setNickname => 'Set nickname';
	@override String get signature => 'Signature';
	@override String get signup => 'Sign Up';
	@override String get sourceQrcode => 'Added by scanning';
	@override String get changeEmail => 'Change email';
	@override String get bindEmail => 'Bind email';
	@override String get currentEmail => 'Current email';
	@override String get setPassword => 'Set password';
	@override String get setLoginPassword => 'Set login password';
	@override String get enhanceAccountSecurity => 'Enhance account security';
	@override String get passwordLengthRequirement => 'Password length is 4-32 characters';
	@override String passwordMinLength({required Object min}) => 'Password must be at least ${min} characters';
	@override String get pleaseEnterPassword => 'Please enter password';
	@override String get changeMobile => 'Change mobile number';
	@override String get currentMobile => 'Current mobile number';
	@override String get newMobile => 'New mobile number';
	@override String get enterMobileHint => 'Please enter mobile number';
	@override String get privacyLogoutAccount => 'Delete account';
	@override String get wallet => 'Wallet';
	@override String get changeLoginPassword => 'Change login password';
	@override String get otherDevice => 'Other Device';
	@override String get loginPassword => 'Login Password';
	@override String get loginPasswordDesc => 'Used to login IMBoy account';
	@override String get oldPassword => 'Old Password';
	@override String get enterOldPassword => 'Please enter old password';
	@override String get enterNewPassword => 'Please enter new password';
	@override String get enterNewPasswordAgain => 'Please enter new password again';
	@override String get myQRCode => 'My QR Code';
	@override String get profile => 'Profile';
	@override String get setGender => 'Set Gender';
	@override String get setBirthday => 'Set Birthday';
	@override String get nicknameRules => '• 2-24 characters • Not just whitespace or emojis • No sensitive words • Updates apply to all chats';
	@override String get refreshDeviceKey => 'Refresh Device Key';
	@override String get refreshDeviceKeyHint => 'If messages cannot be decrypted, click to refresh keys';
	@override String get refreshingDeviceKey => 'Refreshing device key...';
	@override String get deviceKeyRefreshed => 'Device key refreshed';
	@override String get rechargeTitle => 'Top Up';
	@override String get rechargeAmountHint => 'Enter amount (CNY), ¥0.01 to ¥10,000';
	@override String get rechargeAmountExample => 'e.g. 100';
	@override String get e2eeDeviceIdLabel => 'Device ID';
	@override String get webQRLoginTitle => 'Scan to Login';
	@override String get webQRLoginHint => 'Scan the QR code with ImBoy on your phone';
	@override String get webSwitchToPassword => 'Login with account and password';
	@override String get webPasswordLoginTitle => 'Account Login';
	@override String get webAccountHint => 'Enter account / phone / email';
	@override String get webPasswordHint => 'Enter password';
	@override String get pleaseRelogin => 'Please log in again';
	@override String get otherLoginMethods => 'Other sign-in methods';
	@override late final _Translations$account$alipaySim$en_US alipaySim = _Translations$account$alipaySim$en_US._(_root);
	@override String get payCancelled => 'Payment cancelled';
	@override String get payMethodTitle => 'Select Payment Method';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodWallet => 'Wallet Balance';
	@override String get payMethodMock => 'Mock payment (development environment)';
	@override String get payMethodComingSoon => 'This payment method is coming soon. Stay tuned!';
	@override String get bindAlipay => 'Link Alipay';
	@override String get unbindAlipay => 'Unlink';
	@override String get confirmUnbindAlipay => 'Confirm unlink';
	@override String get loginHistoryTitle => 'Login history';
	@override String loginHistorySelected({required Object account}) => 'Selected account: ${account}';
	@override String get loginHistoryChooseToClear => 'Select a saved account before clearing its data';
	@override String get loginHistoryClear => 'Clear selected account data on this device';
	@override String get loginHistoryClearTitle => 'Clear this account’s device data?';
	@override String get loginHistoryClearConfirm => 'Confirm clearing';
	@override String loginHistoryClearBody({required Object account}) => 'Clear all local data for “${account}” on this device? You will need to sign in again after clearing. The account and its data on the server will not be deleted.';
	@override String get loginHistoryClearFailed => 'Cleanup incomplete';
	@override String get loginHistoryIdentityUnavailable => 'Sign in to this account once, then sign out and try again. This older history entry cannot reliably identify the account, so no data was cleared.';
	@override String get loginHistoryCleanupBusy => 'Sign out of the current account and wait for any sign-in or cleanup operation to finish, then try again.';
	@override String get loginHistorySharedData => 'This account shares local data with another sign-in environment and cannot currently be cleared separately.';
	@override String get loginHistoryOwnershipUnavailable => 'This device has older shared data whose account ownership cannot be determined. No data was cleared. To avoid affecting other accounts, address the older data before trying again.';
	@override String get switchAccount => 'Switch account';
}

// Path: agent
class _Translations$agent$en_US extends Translations$agent$zh_CN {
	_Translations$agent$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get plazaTitle => 'AI Assistants';
	@override String get transparencyBanner => 'Everyone here is an AI assistant, clearly labeled as such. In encrypted chats, there are only real people.';
	@override String get searchHint => 'Search assistants';
	@override String get emptyTitle => 'No AI assistants yet. Check back later.';
	@override String get searchEmpty => 'No matching assistants';
	@override String get sendMessage => 'Message';
	@override String get badgeAi => 'AI';
	@override String get badgeOfficial => 'Official';
	@override String get badgeAiA11y => 'AI assistant';
	@override String get badgeOfficialA11y => 'Official account';
	@override String get legacyBotMigrated => 'This bot entry has been upgraded. Chat with AI assistants in the plaza instead';
	@override String get legacyBotGoPlaza => 'Go to Assistant Plaza';
}

// Path: agentTask
class _Translations$agentTask$en_US extends Translations$agentTask$zh_CN {
	_Translations$agentTask$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI Tasks';
	@override String get working => 'Running';
	@override String get submitted => 'Submitted';
	@override String get progress => 'In Progress';
	@override String get completed => 'Completed';
	@override String get failed => 'Failed';
	@override String get cancelled => 'Cancelled';
	@override String get awaitingApproval => 'Awaiting Approval';
	@override String get approve => 'Approve';
	@override String get reject => 'Reject';
}

// Path: appeal
class _Translations$appeal$en_US extends Translations$appeal$zh_CN {
	_Translations$appeal$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enforcement & Appeals';
	@override String get actionsSection => 'Actions on me';
	@override String get actionsEmpty => 'No enforcement actions';
	@override String get appealsSection => 'My appeals';
	@override String get appealsEmpty => 'No appeals submitted';
	@override String get dialogTitle => 'Submit an appeal';
	@override String get reasonPlaceholder => 'Explain your reason (required)';
	@override String get submit => 'Submit appeal';
	@override String get submitFailed => 'Failed to submit appeal';
	@override String get appealedTag => 'Appealed';
	@override String get appealableTag => 'Appealable';
	@override String get actionWarning => 'Warning';
	@override String get actionGroupMute => 'Group mute';
	@override String get actionGroupKick => 'Removed from group';
	@override String get actionReject => 'Content rejected';
	@override String get actionAccountRestrict => 'Account restricted';
	@override String get actionContentRemoval => 'Content removed';
	@override String get statusPending => 'Under review';
	@override String get statusAccepted => 'Overturned';
	@override String get statusRejected => 'Upheld';
	@override String get allClearTitle => 'All clear';
	@override String get allClearSubtitle => 'No enforcement actions on you, and no appeals needed.';
}

// Path: attachmentManager
class _Translations$attachmentManager$en_US extends Translations$attachmentManager$zh_CN {
	_Translations$attachmentManager$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Attachments';
	@override String get centerHint => 'Find authorized group, channel and conversation attachments in this workspace.';
	@override String get allGroups => 'All groups';
	@override String get allChannels => 'All channels';
	@override String get allPeople => 'All uploaders';
	@override String get personSearch => 'Uploader name, account or ID';
	@override String get dateRange => 'Date range';
	@override String get clearFilters => 'Clear filters';
	@override String get personalTitle => 'On-device attachments';
	@override String get enterpriseTitle => 'Enterprise attachments';
	@override String get personalHint => 'Find attachments in local chat history. Tap a file to return to its source message.';
	@override String get personalBoundary => 'Local availability is not a cloud backup. Clearing cache keeps the message index; deleted chat history is not automatically restored. Encrypted content still requires available keys.';
	@override String get groupSource => 'Group attachments';
	@override String get enterpriseHint => 'Choose a group in the current workspace to browse its cloud files.';
	@override String get enterpriseBoundary => 'Attachments marked enterprise retained remain in enterprise cloud storage after local cache or chat history cleanup. Source group, channel or conversation permissions still control access.';
	@override String get searchHint => 'Search attachment names';
	@override String get searchGroupsHint => 'Search groups';
	@override String get emptyLocal => 'No locally viewable attachments';
	@override String get emptySearch => 'No matching attachments';
	@override String get openSource => 'View source message';
	@override String get loadMore => 'Load more';
	@override String get localOnly => 'Local message index';
	@override String get cacheConfirmTitle => 'Clear temporary cache?';
	@override String get cacheConfirmBody => 'Clear temporary downloads and previews without deleting chat history, encryption keys or enterprise cloud attachments. Some content must be downloaded again.';
	@override String get cacheFailed => 'Could not clear cache. Try again.';
	@override String get cacheAction => 'Clear temporary cache';
	@override String get storageHint => 'Manage device usage here. Use on-device attachments to find and view files.';
	@override String get unavailableSource => 'The source conversation no longer exists. This attachment cannot be opened safely.';
	@override String get moreFailed => 'Could not load more. Retry.';
	@override String get loadFailed => 'Couldn\'t load attachments. Tap to retry';
	@override String resultCount({required Object count}) => '${count} attachments';
	@override String get emptyHint => 'Try a different keyword or filter';
	@override String get clearFiltersAction => 'Clear filters';
	@override String get retryAction => 'Retry';
	@override String get selectGroupTitle => 'Select a group';
	@override String get selectChannelTitle => 'Select a channel';
	@override String get enterpriseRetained => 'Enterprise retained';
	@override String get enterpriseUnmanaged => 'Retention not registered';
	@override String get sourceAll => 'All sources';
	@override String get sourceGroups => 'Groups';
	@override String get sourceChannels => 'Channels';
	@override String get sourceTalkRecords => 'Conversation records';
	@override String get talkRecordSourceHint => 'Open the conversation record. Playback and export require record permissions.';
	@override String get organizationCenterHint => 'Find authorized attachments in this organization, including conversation records without a workspace.';
	@override String get governanceAction => 'Attachment governance';
	@override String get governancePurgeApproved => 'Cleanup approved';
	@override String get governancePhysicalPending => 'Approval does not mean the file has been deleted. Check its cleanup status for progress.';
	@override String get governanceRefreshConflict => 'The record version changed. Refresh and review before submitting again.';
	@override String get governanceHoldReason => 'Hold reason (up to 200 characters)';
	@override String get governanceExtendUntil => 'Extend retention until';
	@override String get governancePurgeConfirm => 'Approve cleanup for this attachment? This governance approval cannot be reversed. Cleanup still requires all reference, upload and processing safeguards to pass.';
	@override String get governanceHoldAction => 'Set hold';
	@override String get governanceReleaseHoldAction => 'Release hold';
	@override String get governanceExtendAction => 'Extend retention';
	@override String get governancePurgeAction => 'Approve cleanup';
}

// Path: billing
class _Translations$billing$en_US extends Translations$billing$zh_CN {
	_Translations$billing$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Subscriptions';
	@override String get planPeriodMonthly => 'Monthly';
	@override String get planPeriodYearly => 'Yearly';
	@override String get subscribe => 'Subscribe';
	@override String get currentPlan => 'Current plan';
	@override String get noPlans => 'No plans available yet. Stay tuned';
	@override String get loadFailed => 'Failed to load. Pull down to retry';
	@override String get retry => 'Retry';
	@override String get paySuccess => 'Subscribed successfully';
	@override String get payFailed => 'Payment failed';
	@override String get payCancelled => 'Payment cancelled';
	@override String get payMethodTitle => 'Choose a payment method';
	@override String get payMethodMock => 'Sandbox pay (dev only)';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodComingSoon => 'This payment method is coming soon';
	@override String get quotaUnlimited => 'Unlimited';
}

// Path: channel
class _Translations$channel$en_US extends Translations$channel$zh_CN {
	_Translations$channel$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get composeLeaveImagesLost => 'Selected images will not be saved. Leave anyway?';
	@override String get title => 'Channels';
	@override String get loading => 'Loading...';
	@override String get subscribed => 'Subscribed';
	@override String get managed => 'Managed';
	@override String get discover => 'Discover';
	@override String get create => 'Create Channel';
	@override String get creationRecoveryUnavailable => 'Creation result unknown, please try again later';
	@override String get searchHint => 'Search channel name or ID';
	@override String get noResults => 'No channels found';
	@override String get noRecommendedChannels => 'No recommended channels Check back later';
	@override String get noSubscribedChannels => 'No subscribed channels yet Discover more channels';
	@override String get noManagedChannels => 'No managed channels yet Create a channel to start';
	@override String get subscribers => 'subscribers';
	@override String get readFull => 'Read full';
	@override String get subscribe => 'Subscribe';
	@override String get subscribeSuccess => 'Subscribed successfully';
	@override String get subscribeFailed => 'Failed to subscribe';
	@override String get unsubscribe => 'Unsubscribe';
	@override String get unsubscribeConfirm => 'Unsubscribe';
	@override String get unsubscribeConfirmDesc => 'Are you sure you want to unsubscribe? You won\'t receive messages from this channel.';
	@override String get share => 'Share';
	@override String get shareNotImplemented => 'Share feature coming soon';
	@override String get nameLabel => 'Channel Name';
	@override String get nameHint => 'Enter channel name';
	@override String get nameRequired => 'Channel name is required';
	@override String get nameTooLong => 'Channel name cannot exceed 50 characters';
	@override String get descriptionLabel => 'Description';
	@override String get descriptionHint => 'Describe your channel (optional)';
	@override String get customIdLabel => 'Custom ID (optional)';
	@override String get customIdHint => 'e.g., my_channel';
	@override String get customIdHelper => 'Set to make your channel searchable by ID';
	@override String get customIdInvalid => 'Only letters, numbers, and underscores allowed';
	@override String get customIdLength => 'Must be 4-30 characters';
	@override String get typePublic => 'Public';
	@override String get typePrivate => 'Private';
	@override String get typePublicDesc => 'Anyone can find and subscribe to your channel';
	@override String get typePrivateDesc => 'Only accessible via invitation link';
	@override String get createTips => 'After creating, you can publish messages to all subscribers. Only admins can publish messages.';
	@override String get today => 'Today';
	@override String get yesterday => 'Yesterday';
	@override String get daysAgo => 'days ago';
	@override String get messages => 'Messages';
	@override String get views => 'Views';
	@override String get editChannel => 'Edit Channel';
	@override String get editChannelNotImplemented => 'Edit channel coming soon';
	@override String get manageAdmins => 'Manage Admins';
	@override String get manageAdminsNotImplemented => 'Manage admins coming soon';
	@override String get manageSubscribers => 'Manage Subscribers';
	@override String get manageSubscribersNotImplemented => 'Manage subscribers coming soon';
	@override String get deleteChannel => 'Delete Channel';
	@override String get deleteChannelConfirm => 'Are you sure you want to delete this channel? This cannot be undone.';
	@override String get deleteChannelNotImplemented => 'Delete channel coming soon';
	@override String get channelNotFound => 'Channel not found';
	@override String get channelDeleted => 'Channel deleted';
	@override String get deleteChannelFailed => 'Failed to delete channel';
	@override String get writeMessage => 'Write a message...';
	@override String get publishFailed => 'Failed to publish';
	@override String get writeArticle => 'Write Post';
	@override String get publish => 'Publish';
	@override String get preview => 'Preview';
	@override String get addImage => 'Add Image';
	@override String get titleOptional => 'Title (optional)';
	@override String get coverLabel => 'Cover';
	@override String get coverSet => 'Set as cover';
	@override String get formatBold => 'Bold';
	@override String get formatItalic => 'Italic';
	@override String get formatStrikethrough => 'Strikethrough';
	@override String get formatHeading => 'Heading';
	@override String get formatList => 'List';
	@override String get formatQuote => 'Quote';
	@override String get formatLink => 'Link';
	@override String get linkTextPlaceholder => 'link text';
	@override String get pinMessage => 'Pin Message';
	@override String get unpinMessage => 'Unpin Message';
	@override String get pinMessageNotImplemented => 'Pin feature coming soon';
	@override String get unpinMessageNotImplemented => 'Unpin feature coming soon';
	@override String get messagePinned => 'Message pinned';
	@override String get messageUnpinned => 'Message unpinned';
	@override String get deleteMessage => 'Delete Message';
	@override String get deleteMessageConfirm => 'Are you sure you want to delete this message?';
	@override String get messageDeleted => 'Message deleted';
	@override String get addAdmin => 'Add Admin';
	@override String get addAdminSuccess => 'Admin added successfully';
	@override String get addAdminFailed => 'Failed to add admin';
	@override String get removeAdmin => 'Remove Admin';
	@override String get removeAdminConfirm => 'Are you sure you want to remove this admin?';
	@override String get removeAdminSuccess => 'Admin removed';
	@override String get removeAdminFailed => 'Failed to remove admin';
	@override String get changeRole => 'Change Role';
	@override String get updateRoleSuccess => 'Role updated successfully';
	@override String get updateRoleFailed => 'Failed to update role';
	@override String get selectFromContacts => 'Select from contacts';
	@override String get searchContactsHint => 'Search by name or account';
	@override String get noContactsToAdd => 'All friends are already admins';
	@override String get selectRole => 'Select role';
	@override String get noAdmins => 'No admins yet';
	@override String get roleCreator => 'Creator';
	@override String get roleAdmin => 'Admin';
	@override String get roleAdminDesc => 'Can manage channel';
	@override String get roleEditor => 'Editor';
	@override String get roleEditorDesc => 'Can publish messages';
	@override String get searchSubscribers => 'Search Subscribers';
	@override String get subscriberSearchHint => 'Search by nickname or ID';
	@override String get noSearchResults => 'No matching subscribers found';
	@override String get noSubscribers => 'No subscribers yet';
	@override String get removeSubscriber => 'Remove Subscriber';
	@override String get removeSubscriberConfirm => 'Are you sure you want to remove this subscriber?';
	@override String get removeSubscriberSuccess => 'Subscriber removed';
	@override String get removeSubscriberFailed => 'Failed to remove subscriber';
	@override String get subscribedAt => 'Subscribed at';
	@override String get viewProfile => 'View Profile';
	@override String get inviteFromContacts => 'Invite Friends';
	@override String get inviteSearchHint => 'Search by nickname or account';
	@override String get noContactsToInvite => 'All friends are already invited or subscribed';
	@override String get inviteSuccess => 'Invitation sent';
	@override String get inviteFailed => 'Failed to send invitation';
	@override String get updateSuccess => 'Channel updated successfully';
	@override String get updateFailed => 'Failed to update channel';
	@override String get typeCannotChange => 'Cannot be changed after creation';
	@override String get stats => 'Statistics';
	@override String get shareToChat => 'Send to Friend';
	@override String get qrcode => 'Channel QR Code';
	@override String qrcodeTips({required Object days, required Object date}) => 'QR code valid for ${days} days (until ${date})';
	@override String get defaultName => 'Unnamed Channel';
	@override String get noMessagesManaged => 'No content published yet';
	@override String get noMessagesManagedDesc => 'As a channel manager, you can publish the first piece of content below.';
	@override String get noMessagesVisitor => 'Subscribe to see content';
	@override String get noMessagesVisitorDesc => 'Stay tuned! The content of this channel will be available after you subscribe.';
	@override String get noMessagesSubscribed => 'No content yet';
	@override String get noMessagesSubscribedDesc => 'Subscribed successfully! Please stay tuned for new updates.';
	@override String get continueEditing => 'Continue Editing';
	@override String get publishFirstContent => 'Publish first content';
	@override String get noSubscribersDesc => 'No subscribers yet, share it with your friends!';
	@override String get allCategories => 'All';
	@override String get sortPopular => 'Popular';
	@override String get sortNewest => 'Newest';
	@override String get emoji => 'Emoji';
	@override String get justNow => 'Just now';
	@override String get minutesAgo => 'min ago';
	@override String get hoursAgo => 'hours ago';
	@override String get weeksAgo => 'weeks ago';
	@override String get visibilityLabel => 'Visibility';
	@override String get accessTypeLabel => 'Pricing';
	@override String get accessTypeFree => 'Free';
	@override String get accessTypePaid => 'Paid';
	@override String get typePublicPaidDesc => 'Anyone can discover the channel and subscribe after purchase';
	@override String get typePrivatePaidDesc => 'Only invited users can enter the purchase flow and subscribe after payment';
	@override String get articleBodyHint => 'Write something… Bold, italic, headings, lists and other formats are supported';
	@override String get cancelOrder => 'Cancel Order';
	@override String get cancelOrderConfirmTitle => 'Confirm Cancellation';
	@override String get cancelOrderConfirmMessage => 'Are you sure you want to cancel this pending order? It cannot be paid after cancellation.';
	@override String get cancelOrderSuccess => 'Order cancelled';
	@override String get comment => 'Comment';
	@override String get commentDeleteNoPermission => 'You do not have permission to delete this comment';
	@override String get commentFailed => 'Failed to post comment';
	@override String get deleteComment => 'Delete Comment';
	@override String get deleteCommentConfirm => 'Are you sure you want to delete this comment?';
	@override String get like => 'Like';
	@override String get myOrders => 'My Orders';
	@override String get noComments => 'No comments yet';
	@override String get noOrders => 'No orders yet';
	@override String get orderAmount => 'Amount';
	@override String get orderChannel => 'Channel';
	@override String get orderContinuePay => 'Continue Payment';
	@override String get orderCreatedAt => 'Order Time';
	@override String get orderDetail => 'Order Details';
	@override String get orderNo => 'Order No.';
	@override String get orderPaidAt => 'Paid At';
	@override String get orderPaymentMethod => 'Payment Method';
	@override String get orderStatusLabel => 'Status';
	@override String get orderStatusPending => 'Pending Payment';
	@override String get orderStatusPaid => 'Paid';
	@override String get orderStatusCancelled => 'Cancelled';
	@override String get orderStatusRefunding => 'Refunding';
	@override String get orderStatusRefunded => 'Refunded';
	@override String get orderStatusExpired => 'Expired';
	@override String get paywallUnavailable => 'Paid features unavailable';
	@override String get paywallUnavailableHint => 'Paid content for this channel is not available yet. Please check back later.';
	@override String get orderSubscriptionPeriod => 'Subscription Period';
	@override String get orderValidUntil => 'Valid Until';
	@override String get payAlipay => 'Alipay';
	@override String get payWechat => 'WeChat Pay';
	@override String get payWallet => 'Wallet Balance';
	@override String get refundApply => 'Request Refund';
	@override String get refundConfirmTitle => 'Confirm Refund';
	@override String get refundConfirmMessage => 'Are you sure you want to request a refund for this order? Your subscription will be cancelled after the refund.';
	@override String get refundSuccess => 'Refund request submitted';
	@override String get reply => 'Reply';
	@override String get replyTo => 'Reply to';
	@override String get writeComment => 'Write a comment...';
	@override String get info => 'Channel Info';
	@override String get settings => 'Channel Settings';
	@override String get inviteAdmins => 'Invite Admins';
	@override String get shareToMyStatus => 'Share to My Status';
	@override String get creator => 'Creator';
	@override String get admin => 'Admin';
	@override String get editor => 'Editor';
	@override String get privacyTitle => 'Public channels & privacy';
	@override String get privacyDesc => 'Anyone can find and follow this channel. Your phone number remains completely hidden from other followers and channel admins.';
	@override String get aboutThisChannel => 'About this channel';
	@override String get changePhoto => 'Change photo';
	@override String get addPhoto => 'Add photo';
	@override String get addDescription => 'Add description';
	@override String channelCreated({required Object name}) => 'Channel "${name}" created';
	@override String startGrowing({required Object name}) => 'Start growing "${name}"';
	@override String shareInviteText({required Object name, required Object url}) => 'Come and follow my channel "${name}" at ${url}';
	@override String get discussion => 'Discussion';
	@override String get joinDiscussion => 'Join discussion';
	@override String get discussionIneligible => 'Subscribe to this channel to join its discussion group';
	@override String get essence => 'Highlights';
	@override String get allPosts => 'All posts';
	@override String get editPostTags => 'Edit tags';
	@override String get linkTitle => 'Channel link';
	@override String get copyLink => 'Copy link';
	@override String get shareLink => 'Share link';
	@override String get linkAccessHint => 'Links open this channel. Access and subscriptions remain subject to channel permissions. Enterprise channels require membership.';
	@override String get personalChannelLabel => 'Personal channel';
	@override String get enterpriseChannelLabel => 'Internal enterprise channel';
	@override String get subscribePending => 'Subscribed; refreshing';
	@override String get subscribeRefresh => 'Refresh subscription';
	@override String unseenUpdatesBanner({required Object count}) => '${count} new updates';
	@override String get editLeaveUnsaved => 'Your changes are not saved. Discard them and leave?';
	@override String get avatarNotUploaded => 'The avatar has not uploaded. Retry or restore it before saving.';
	@override String get restoreAvatar => 'Restore avatar';
}

// Path: chat
class _Translations$chat$en_US extends Translations$chat$zh_CN {
	_Translations$chat$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get bankCard => 'Bank Card';
	@override String get receivePayment => 'Receive & Pay';
	@override String get alreadyMember => 'Already a member';
	@override String get awaitingReply => 'Awaiting reply';
	@override String get businessCard => 'Business card';
	@override String get busyTryAgainLater => 'User is busy. Please try again later.';
	@override String get later => 'Later';
	@override String peerIsTyping({required Object name}) => '${name} is typing...';
	@override String get chatHoldDownTalk => 'Hold to speak';
	@override String get chatMessage => 'Chat messages';
	@override String get chatSettingMute => 'Mute notifications';
	@override String get chatSettingMuted => 'Muted';
	@override String get chatSettingUnmuted => 'Unmuted';
	@override String get createGroupF2f => 'Face-to-face group creation';
	@override String get displayProfile => 'Display your profile';
	@override String get file => 'File';
	@override String get unknownFile => 'Unknown file';
	@override String get fileSize => 'File size';
	@override String get forward => 'Forward';
	@override String get forwardTo => 'Forward to';
	@override String get forwardToFriend => 'Forward to friend';
	@override String forwardedToChats({required Object count}) => 'Forwarded to ${count} chats';
	@override String batchForwardTargetLimit({required Object max}) => 'Select up to ${max} chats';
	@override String batchForwardProgress({required Object completed, required Object total}) => 'Forwarding ${completed}/${total}';
	@override String batchForwardDone({required Object success, required Object failed}) => 'Forward complete: ${success} succeeded, ${failed} failed';
	@override String get batchForwardRetryFailed => 'Retry failed only';
	@override String batchForwardLimitMessages({required Object max}) => 'Forward up to ${max} messages';
	@override String get bundleTitle => 'Chat history';
	@override String bundlePreview({required Object count}) => '[Chat history] ${count} messages';
	@override String get great => 'Excellent';
	@override String get groupFile => 'Group Files';
	@override String get groupFileImagePreview => 'Image preview';
	@override String get groupFileVideoPreview => 'Video preview';
	@override String get groupFileAudioPreview => 'Audio preview';
	@override String get groupFileMediaPause => 'Pause';
	@override String get groupFileMediaPlay => 'Play';
	@override String get groupFileUrlMissing => 'File URL missing, cannot open';
	@override String get groupFileUrlInvalid => 'Invalid file URL';
	@override String get groupFilePreview => 'File Preview';
	@override String get groupFileUnnamed => 'Unnamed file';
	@override String groupFileCategoryEmpty({required Object category}) => 'No ${category} files';
	@override String get groupFileEmpty => 'No group files';
	@override String get groupFileCategoryDoc => 'Documents';
	@override String get groupFileCategoryImage => 'Images';
	@override String get groupFileCategoryVideo => 'Videos';
	@override String get groupFileCategoryAudio => 'Audio';
	@override String get groupFileCategoryOther => 'Other';
	@override String get groupChat => 'Group chat';
	@override String get image => 'Image';
	@override String get imageMessage => '[Image]';
	@override String get initiateChat => 'Start group chat';
	@override String get exportMyData => 'Export My Data';
	@override String get exportDataDesc => 'Export your personal info, contacts, and chat history';
	@override String get customMessage => 'Custom message';
	@override String get card => 'Card';
	@override String get messageWasWithdrawn => 'recalled a message';
	@override String messageWasWithdrawnWithTitle({required Object param}) => '${param} recalled a message';
	@override String get offline => 'Offline';
	@override String get online => 'Online';
	@override String paramAlreadyExist({required Object param}) => '${param} already exists';
	@override String get pin => 'Pin';
	@override String get pinned => 'Pinned';
	@override String get rating => 'Rating';
	@override String readAgreeParam({required Object param}) => 'Have read and agree to ${param}';
	@override String get remindMeLater => 'Remind me later';
	@override String get quickReplyManage => 'Manage quick replies';
	@override String get quickReplyEmpty => 'No quick replies yet — tap the button below to add one';
	@override String get quickReplyDuplicate => 'This phrase already exists';
	@override String quickReplyMaxReached({required Object max}) => 'At most ${max} entries';
	@override String get quickReplyHint => 'Type your phrase...';
	@override String get muteMember => 'Mute Member';
	@override String get unmuteMember => 'Unmute';
	@override String get muted => 'Muted';
	@override String mutedFor({required Object label}) => 'Muted ${label}';
	@override String muteUnitMinutes({required Object count}) => '${count} min';
	@override String muteUnitHours({required Object count}) => '${count} hr';
	@override String muteUnitDays({required Object count}) => '${count} day(s)';
	@override String get youAreMuted => 'You are muted';
	@override String youAreMutedWithTime({required Object minutes}) => 'You are muted, ${minutes} minutes remaining';
	@override String get repliedAt => 'Replied at';
	@override String get reply => 'Reply';
	@override String get resendCode => 'Resend verification code';
	@override String get revoke => 'Recall';
	@override String get scanQrCodeBusinessCard => 'Scan QR code card';
	@override String get scanQrEntry => 'Scan QR code';
	@override String get privateChat => 'Private Chat';
	@override String get sendFriendRequest => 'Send friend request';
	@override String get sendMsgRejected => 'Message was rejected';
	@override String get sendTo => 'Send to';
	@override String get send => _root.common.buttonSend;
	@override String get sending => 'Sending...';
	@override String get socialProfile => 'Social profile';
	@override String get sureOpenTheFile => 'Are you sure you want to open the file?';
	@override String get titleMessage => 'Messages';
	@override String get unpin => 'Unpin';
	@override String get userData => 'User data';
	@override String get video => 'Video';
	@override String get videoMessage => '[Video]';
	@override String get viewAttachments => 'View attachments';
	@override String get viewLargeImage => 'View large image';
	@override String get voice => 'Voice';
	@override String get voiceMessage => 'Voice message';
	@override String get youWithdrewAMessage => 'You recalled a message';
	@override String get formatCheck => 'Format check';
	@override String get featureRequest => 'Feature request';
	@override String get chatResend => 'Resend';
	@override String get profileExportProfile => 'Export profile';
	@override String get momentsSend => 'Send';
	@override String get loginExpiredMessage => 'Session expired. Please log in again.';
	@override String get alipayLoginInterrupted => 'Alipay sign-in was interrupted. Please try again.';
	@override String get customImage => 'Custom Image';
	@override String get burnAfterReading => 'Burn After Reading';
	@override String get goodReadability => 'Good readability';
	@override String get profileCompleteness => 'Profile Completeness';
	@override String get tagStatistics => 'Tag Statistics';
	@override String get unsupportedMessageType => 'Unsupported message type';
	@override String get passwordMismatch => 'Passwords do not match';
	@override String get pleaseTryAgainLater => 'Please try again later';
	@override String get historyUnavailable => 'History messages are temporarily unavailable';
	@override String get historyUnavailableHint => 'Server-side history archive is disabled or unavailable. Tap retry to re-sync';
	@override String get momentsRecordVideo => 'Record Video';
	@override String get momentsVisibilityPrivate => 'Private';
	@override String get momentsMediaTooManyImages => 'You can select at most 9 images';
	@override String get momentsMediaTooManyVideos => 'You can select at most 1 video';
	@override String get momentsMediaMixedImageAndVideo => 'Images and videos cannot be posted together';
	@override String get momentsReplyPrefix => 'Reply @';
	@override String get momentsReplySeparator => ': ';
	@override String get momentsReplyingTo => 'Replying to @{name}';
	@override String get sendNewMessage => 'Send new message';
	@override String get markRead => 'Mark as read';
	@override String get markUnread => 'Mark as unread';
	@override String get manualPendingBadge => 'Pending';
	@override String get cancelManualPending => 'Cancel pending';
	@override String get manualPendingOff => 'Not pending';
	@override String manualPendingConflict({required Object param}) => 'Server\'s current state: ${param}';
	@override String get pleaseEnterSignature => 'Please enter signature';
	@override String get exportProfile => 'Export Profile';
	@override String get setSignature => 'Set Signature';
	@override String get setAvatar => 'Set Avatar';
	@override String fastForward({required Object seconds}) => 'Fast Forward ${seconds}';
	@override String get messageId => 'Message ID';
	@override String get chatType => 'Chat type';
	@override String get chatStatusSending => 'Sending';
	@override String get chatStatusSent => 'Sent';
	@override String get chatStatusDelivered => 'Delivered';
	@override String get chatStatusSeen => 'Seen';
	@override String get deletingMessage => 'Deleting...';
	@override String get deletingLocalMessage => 'Deleting local message...';
	@override String get quickReplyReceived => 'Received';
	@override String get quickReplyThanks => 'Thanks';
	@override String get quickReplyWait => 'Wait a moment';
	@override String groupCategoryGroupCount({required Object count}) => '${count} groups';
	@override String get groupAlbumCreateTitle => 'New Album';
	@override String get groupAlbumCreated => 'Album created';
	@override String get profileCompleted => 'Profile complete!';
	@override String profileProgress({required Object percent}) => '${percent}% complete';
	@override String createdAtLabel({required Object time}) => 'Created: ${time}';
	@override String expiredAtLabel({required Object time}) => 'Expires: ${time}';
	@override String get myReceivedTab => 'Received';
	@override String orderStatusLabel({required Object status}) => 'Status: ${status}';
	@override String orderCreatedAtLabel({required Object time}) => 'Created: ${time}';
	@override String orderPaymentAtLabel({required Object time}) => 'Paid: ${time}';
	@override String get orderStatusPending => 'Pending Payment';
	@override String get orderStatusPaid => 'Paid';
	@override String get orderStatusRefunded => 'Refunded';
	@override String get orderStatusExpired => 'Expired';
	@override String get defaultFileName => 'File';
	@override String get fileUrlInvalid => 'Invalid file link';
	@override String get e2eeStatusAvailable => 'Available';
	@override String get e2eeGenerateNewKey => 'Generate New Key';
	@override String get e2eeGenerateNewKeyDesc => 'Generate a new E2EE key pair (old messages will be unreadable)';
	@override String get e2eeActivated => 'Active';
	@override String get e2eeCreatedAtLabel => 'Created At';
	@override String get e2eeGeneratingKey => 'Generating key, please wait...';
	@override String get e2eeNewKeyGenerated => 'New E2EE key pair generated!';
	@override String get webFeatureMultiDevice => 'Multi-Device Sync';
	@override String get webFeatureMultiDeviceDesc => 'Switch seamlessly between phone and computer, messages sync in real time';
	@override String get webFeatureE2EE => 'End-to-End Encryption';
	@override String get webFeatureE2EEDesc => 'All messages are end-to-end encrypted, ensuring privacy and security';
	@override String get webFeatureFileTransfer => 'File Transfer';
	@override String get webFeatureFileTransferDesc => 'Drag and drop to send files, supports various formats';
	@override String get webQRStatusWaiting => 'Open ImBoy on your phone > Messages > Scan at top right';
	@override String get webQRStatusScanned => 'Please tap "Confirm Login" on your phone';
	@override String get webQRStatusVerifying => 'Verifying...';
	@override String get webQRStatusExpired => 'Please click refresh to scan again';
	@override String get e2eeErrInvalidFormat => 'Message format error, encryption failed';
	@override String get e2eeRecreatingKey => 'Recreating key...';
	@override String get e2eeKeyRecreated => 'Key recreated successfully';
	@override String get e2eeRecoveryNewDeviceTitle => 'New device detected';
	@override String get e2eeRecoveryNewDeviceBody => 'To protect your messages, a new end-to-end encryption key was generated on this device.\nHistorical messages were encrypted with the key from your old device and can only be viewed after restoring the key. You can restore it via "Import local backup".';
	@override String get e2eeRecoveryDecryptFailedTitle => 'Cannot decrypt this message';
	@override String get e2eeRecoveryDecryptFailedBody => 'This message was encrypted with another device\'s key.\n\nIf you switched devices or reinstalled the app, recover your encryption key to view history messages.';
	@override String get e2eeRecoveryLater => 'Later';
	@override String get e2eeRecoveryGoRecover => 'Recover';
	@override String get e2eeRecoveryBannerText => 'Encrypted history messages detected — recover your key to view them. Tap to recover.';
	@override String get liveRoomCreateTitle => 'Create Live Room';
	@override String get liveRoomCreating => 'Creating...';
	@override String get liveRoomWatch => 'Watch Live';
	@override String get sendMessage => 'Send Message';
	@override String get switchToVoiceInput => 'Switch to voice input';
	@override String get switchToKeyboardInput => 'Switch to keyboard input';
	@override String get extraItems => 'Extras';
	@override String get messageInputHint => 'Say something...';
	@override String get invalidMessageType => '[Unsupported message]';
	@override String get burnReadBadge => 'Burn';
	@override String get convertToText => 'Convert to Text';
	@override String get releaseConvertToText => 'Release to convert to text';
	@override String get voiceReleaseCancelSend => 'Release to cancel sending';
	@override String get voiceReleaseCancel => 'Release to cancel';
	@override String get voiceSlideHint => 'Slide up to cancel / convert to text';
	@override String get encryptedMessagePlaceholder => '[Encrypted message]';
	@override String get e2eeDecryptStoreUnavailable => 'Encrypted storage is temporarily unavailable and this message could not be decrypted. Please restart the app and try again';
	@override String get invalidMessagePlaceholder => '[Invalid message]';
	@override String get videoCallPlaceholder => '[Video call]';
	@override String get voiceCallPlaceholder => '[Voice call]';
	@override String get notFriendCannotSend => 'You are not friends, unable to send messages';
	@override late final _Translations$chat$inbox$en_US inbox = _Translations$chat$inbox$en_US._(_root);
	@override String get multiSelect => 'Select';
	@override String multiSelectCount({required Object count}) => '${count} selected';
	@override String multiSelectLimit({required Object count}) => 'You can select up to ${count} messages';
	@override String get multiSelectUnavailable => 'This message cannot be selected';
	@override String get multiSelectCancel => 'Cancel';
	@override String get multiSelectDeselectAll => 'Deselect all';
	@override String get multiSelectForwardEach => 'Forward separately';
	@override String get multiSelectForwardBundle => 'Forward together';
	@override String get multiSelectExport => 'Export';
	@override String get exportE2eeConfirmTitle => 'Export encrypted conversation';
	@override String get exportE2eeConfirmBody => 'The exported content will leave the encrypted environment. Anyone who obtains the file can read it.';
	@override String get exportConfirmOk => 'Export anyway';
	@override String get exportConfirmCancel => 'Cancel';
	@override String get exportShared => 'Shared';
	@override String get exportFailed => 'Export failed';
	@override String get exportNothingToExport => 'No messages to export';
	@override String get exportPlaceholderImage => '[Image]';
	@override String get exportPlaceholderVoice => '[Voice]';
	@override String get exportPlaceholderVideo => '[Video]';
	@override String get exportPlaceholderFile => '[File]';
	@override String get exportPlaceholderLocation => '[Location]';
	@override String get exportPlaceholderExpression => '[Sticker]';
	@override String get exportPlaceholderMessage => '[Message]';
	@override String get exportLabelConversation => 'Conversation';
	@override String get exportLabelExportedAt => 'Exported at';
	@override String get exportLabelCount => 'Messages';
	@override String get exportHtmlTitle => 'IMBoy Chat History';
	@override String get exportHtmlLang => 'en-US';
	@override String get unknownSender => 'Unknown sender';
	@override String fileWithNameSize({required Object name, required Object size}) => '${name} (${size})';
	@override String voiceDurationSeconds({required Object seconds}) => '${seconds} s';
	@override String get bundleInvalidOrEmpty => 'Invalid or empty chat history';
	@override String bundleForwardedBy({required Object name}) => 'Forwarded by ${name}';
	@override String get retrySubmitted => 'Retry submitted. Waiting for confirmation.';
	@override String get retryAwaitingConfirmation => 'Sending has not been confirmed yet. Please do not resend.';
	@override String get chatStatusOutcomeUnknown => 'This attempt was rejected; delivery is unconfirmed';
	@override String get e2eeMsgBeforeDevice => 'This message was sent before this device joined and cannot be shown here';
	@override String get e2eeMsgBeforeDeviceTapHint => 'This message was encrypted without this device (e.g. history from before a device switch) and cannot be decrypted here; new messages sent to and from this device are unaffected';
}

// Path: common
class _Translations$common$en_US extends Translations$common$zh_CN {
	_Translations$common$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get about => 'About';
	@override String get aboutApp => 'About App';
	@override String get accept => 'Accept';
	@override String get acceptFriendRequest => 'Accept friend request';
	@override String get addFriend => 'Add friend';
	@override String get dataNotFound => 'This page\'s data is missing or has expired';
	@override String get smallChange => 'Pocket Money';
	@override String get addTag => 'Add tag';
	@override String get addToContacts => 'Add to contacts';
	@override String get addToDenylist => 'Add to blocklist';
	@override String get added => 'Added';
	@override String get addedToDenylistTips => 'Added to blocklist. You will no longer receive messages from this user.';
	@override String get all => 'All';
	@override String get allTime => 'All time';
	@override String get allTypes => 'All types';
	@override String get allowSearchMe => 'Allow others to search me';
	@override String get allowedBeSearched => 'Recently registered friends who allow search';
	@override String get appSizeTips => 'Includes APK, compiler output, and native library files required for the app to function.';
	@override String get applyAddFriend => 'Request to add friend';
	@override String get awaitingVerification => 'Awaiting verification';
	@override String get buttonAccomplish => 'Done';
	@override String get buttonAdd => 'Add';
	@override String get buttonBack => 'Back';
	@override String get bindMobileAndEmailTips => 'Bind phone number and email to make your account more secure';
	@override String get bindNow => 'Bind now';
	@override String get buttonCancel => 'Cancel';
	@override String get buttonCreate => 'Create';
	@override String get phoneInputHint => 'Enter phone number';
	@override String get buttonMore => 'More';
	@override String get buttonRefresh => 'Refresh';
	@override String get buttonClose => 'Close';
	@override String get buttonConfirm => 'Confirm';
	@override String get buttonContinue => 'Continue';
	@override String get buttonGotIt => 'Got it';
	@override String get buttonCopy => 'Copy';
	@override String get buttonDelete => 'Delete';
	@override String get buttonLogout => 'Log out';
	@override String get buttonOk => 'OK';
	@override String get buttonRetry => 'Retry';
	@override String get buttonSave => 'Save';
	@override String get buttonSelectFromAlbum => 'Select from album';
	@override String get buttonSend => 'Send';
	@override String get buttonTakingPictures => 'Camera';
	@override String get cacheTips => 'Cache is temporary data generated during app usage. Clearing cache will not affect your normal use.';
	@override String get callDuration => 'Call duration';
	@override String get callEnded => 'Call ended';
	@override String get calling => 'Calling';
	@override String get returnToCall => 'Return to current call';
	@override String get callInProgressHint => 'A call is already in progress';
	@override String get networkUnstable => 'Unstable network';
	@override String get cancel => _root.common.buttonCancel;
	@override String get ok => _root.common.buttonOk;
	@override String get operationSuccessful => 'Operation successful';
	@override String get save => _root.common.buttonSave;
	@override String get reset => 'Reset';
	@override String get clear => 'Clear';
	@override String saveTag({required Object count}) => 'Save tags (${count})';
	@override String get cancelLogoutBody => 'This account is in the account deletion reconsideration period. If you successfully log in, the deletion process will be terminated. To continue with deletion, please do not log in to IMBoy within 15 days after submitting the deletion request.';
	@override String get cancelLogoutTitle => 'Terminate deletion process?';
	@override String get cancelled => 'Cancelled';
	@override String get chatSettingBackground => 'Chat background';
	@override String get chatSettingPinnedSuccess => 'Pinned successfully';
	@override String get chatSettingUnpinnedSuccess => 'Unpinned successfully';
	@override String get chatSettings => 'Chat settings';
	@override String get checkForUpdates => 'Check for updates';
	@override String get clearAll => 'Clear all';
	@override String get clearChatRecord => 'Clear chat history';
	@override String get complaintSuccess => 'Complaint submitted';
	@override String get complaintFailed => 'Complaint failed, please try again';
	@override String get confirmDeleteChatRecord => 'Delete chat records?';
	@override String get confirmRecoverSuccess => 'Password changed successfully.';
	@override String get contactSetting => 'Contact setting';
	@override String get contactTags => 'Contact tags';
	@override String get continueDownloading => 'Continue downloading';
	@override String get copy => 'Copy';
	@override String get createGroupF2fConfirmTips => 'These friends will also join the group chat';
	@override String get createGroupF2fTips => 'Enter the same four digits as friends nearby to join the same group chat';
	@override String get f2fSecretCode => 'Secret Code';
	@override String f2fEnteringGroup({required Object count}) => '${count} people have joined the group chat';
	@override String get delete => _root.common.buttonDelete;
	@override String get deleteCollectConfirmDesc => 'Cannot be recovered after deletion, are you sure you want to delete this favorite?';
	@override String get deleteContact => 'Delete contact';
	@override String get deleteForEveryone => 'Delete for everyone';
	@override String get deleteForMe => 'Delete for me';
	@override String get deleteTagTips => 'After deleting the tag, contacts in the tag will not be deleted';
	@override String get deleteThisDevice => 'Delete this device';
	@override String get deleteThisDeviceTips => 'After deletion, security verification will be required when logging in to this device next time.';
	@override String get denylistNoteDesc => 'Blocked users cannot send you messages or view your updates. Click on user to view details.';
	@override String get denylistNoteTitle => 'Blocklist description';
	@override String get details => 'Details';
	@override String get deviceDetails => 'Device details';
	@override String get downloaded => 'Downloaded';
	@override String get edit => 'Edit';
	@override String get editTag => 'Edit tag';
	@override String errorEmptyDirectory({required Object param}) => '${param} is empty';
	@override String get errorFailedConnectServer => _root.common.error;
	@override String get errorHttpNotSupported => _root.common.error;
	@override String get errorInternalServer => _root.common.error;
	@override String errorInvalid({required Object param}) => '${param} is invalid';
	@override String get errorInvalidRequest => _root.common.error;
	@override String errorLengthBetween({required Object param, required Object min, required Object max}) => '${param} length must be between ${min} and ${max}';
	@override String get errorManyRequest => 'Too many requests';
	@override String get errorPassword => 'Incorrect password';
	@override String get errorRequestForbidden => _root.common.error;
	@override String get errorRequestSyntax => _root.common.error;
	@override String errorRequired({required Object param}) => '${param} is required';
	@override String get errorRetypePassword => _root.common.error;
	@override String get errorServerDown => _root.common.error;
	@override String get errorServerRefused => _root.common.error;
	@override String get errorUnexpected => _root.common.error;
	@override String get failedGetLatLong => _root.common.errorNetwork;
	@override String get failedGetMapTryAgain => _root.common.errorNetwork;
	@override String get failedRequestPleaseCheckNetwork => _root.common.errorNetwork;
	@override String get feedback => 'Feedback';
	@override String get feedbackContentRequired => 'Feedback content cannot be empty';
	@override String get feedbackDetails => 'Feedback details';
	@override String get feedbackSuccessMsg => 'We have received your feedback and will process it as soon as possible!';
	@override String get followSystemTips => 'When enabled, dark mode will follow system settings';
	@override String get themeBrowserLocalOnly => 'Theme preferences are saved only in this browser and do not sync to other devices.';
	@override String get genderUpdateFailed => 'Gender setting failed, please try again';
	@override String get groupAnnouncement => 'Group announcement';
	@override String get groupFileUploadSuccess => 'File uploaded successfully';
	@override String get groupFileUploadFailed => 'Upload failed, please try again';
	@override String groupFileUploadRetry({required Object name}) => 'Retry uploading "${name}"';
	@override String get groupFileDeleteSuccess => 'File deleted';
	@override String get groupFileDeleteFailed => 'Delete failed, please try again';
	@override String get groupFileUploadTooltip => 'Upload file';
	@override String get groupFileSearch => 'Search group files';
	@override String get groupFileReadFailed => 'File read failed, please try again';
	@override String get groupFileDeleteTitle => 'Delete Group File';
	@override String groupFileDeleteConfirm({required Object name}) => 'Delete file "${name}"?';
	@override String get groupFileImageLoadFailed => 'Image failed to load';
	@override String get groupFileOpenFailed => 'Cannot open file link';
	@override String get groupFileCategoryAll => 'All';
	@override String get groupFileSearchEmpty => 'No matching files';
	@override String get groupFileAudioLoadFailed => 'Audio failed to load';
	@override String get groupFileAudioLoading => 'Loading audio...';
	@override String groupQrcodeTips({required Object days, required Object date}) => 'This QR code is valid for ${days} days (before ${date}), will update when re-entering';
	@override String get helpDocument => 'Help documentation';
	@override String incomingCall({required Object param}) => '${param} calling';
	@override String get installNow => 'Install now';
	@override String iosAppIdUnknown({required Object param}) => 'AppStore not listed or AppID[${param}] does not exist';
	@override String get koKr => 'Korean (South Korea)';
	@override String get languageSetting => 'Language Settings';
	@override String get lastActiveTips => 'When the device is in a secure state, the login time will be automatically extended to ensure timely message delivery, and the last active time will be updated.';
	@override String get lastSeenJustNow => 'Just online';
	@override String get lastSeenLongTimeAgo => 'Online a long time ago';
	@override String lastSeenMonthsAgo({required Object param}) => '${param} months ago';
	@override String get loadError => 'Loading failed, please try again';
	@override String get loadMore => 'Load more';
	@override String get loading => 'Loading...';
	@override String get locationMessage => 'Location message';
	@override String get loginDeviceManagementTips => 'Your account has been logged in on the following devices. You can delete devices, and security verification will be required when logging in to those devices.';
	@override String get messageCall => 'Send message';
	@override String get messageContent => 'Message content';
	@override String get messageRevoked => 'Message recalled';
	@override String get quoteMessageNotAvailable => 'Referenced message is unavailable';
	@override String get quoteMessageUnavailable => 'This referenced message may have expired or be outside your accessible history. Retry or check with the sender.';
	@override String get quoteMessageAuthorizationUnavailable => 'Access to this historical message cannot be verified right now. Try again later or contact the conversation administrator.';
	@override String get quoteMessageExpired => 'The referenced message has expired and cannot be restored. Ask the sender to confirm its content.';
	@override String get quoteMessageForbidden => 'You do not have access to this referenced message. Contact the conversation administrator to check your permissions.';
	@override String get quoteMessageLoadFailed => 'The referenced message could not be loaded. Check your connection, then tap again to retry.';
	@override String get quoteMessageUndecryptable => 'This device cannot decrypt the referenced message. Retry or ask the sender to resend it.';
	@override String get microphone => 'Microphone';
	@override String get microphonePermissionNotObtained => 'Microphone permission not granted';
	@override String get moreInfo => 'More info';
	@override String get nearbyPeopleTips => 'Exchange contact information with nearby people and make new friends';
	@override String get needContinueWorkHard => 'Keep going!';
	@override String networkErrorWithAction({required Object param}) => '${param} failed, please check your network connection';
	@override String get networkException => 'Network connection error';
	@override String get errorNetwork => 'Network error';
	@override String get networkExceptionPlaseNeedNetworkToViewData => 'Network error. Please connect to view data.';
	@override String get newVersionDetected => 'New version detected';
	@override String newVersionDetectedWithVersion({required Object param}) => 'New version detected ${param}';
	@override String get nextStep => 'Next';
	@override String get nicknameEmojiOnlyError => 'Nickname cannot contain only emojis';
	@override String get nicknameEmptyError => 'Nickname cannot be empty';
	@override String get nicknameLengthError => 'Nickname length should be between 2-24 characters';
	@override String get nicknameSensitiveWordError => 'Nickname contains sensitive words, please re-enter';
	@override String get nicknameUpdateFailed => 'Nickname update failed, please try again';
	@override String get nicknameWhitespaceError => 'Nickname cannot contain only whitespace';
	@override String get noAvatar => 'No avatar';
	@override String get noBarcodeFound => 'No QR code detected';
	@override String get noContacts => 'No contacts';
	@override String get noConversationMessages => 'No conversation messages';
	@override String get noData => 'No data';
	@override String get noMembersInCurrentTag => 'No members in current tag';
	@override String get noNewFriends => 'No new friends';
	@override String get noPermission => 'No permission';
	@override String get noReply => 'No reply yet';
	@override String get noUpdateDescription => 'No update description';
	@override String get notAuthorizedLatLong => 'You have not authorized to get latitude and longitude';
	@override String get notBad => 'Not bad';
	@override String get notBound => 'Not bound';
	@override String get notFilled => 'Not filled';
	@override String get notInstallAnyMapApp => 'You don\'t have any map app installed';
	@override String get notReceiveCoeQ => 'Didn\'t receive verification code?';
	@override String get notSet => 'Not set';
	@override String get notTurnedLocationService => 'You have not turned on location service';
	@override String get nowNewVersion => 'No new version detected';
	@override String get offlineNotification => 'Offline notification';
	@override String get operationFailedAgainLater => 'Operation failed. Please try again later.';
	@override String get pauseDownloading => 'Pause download';
	@override String get peerNoResponse => 'Other party not responding...';
	@override String get permissionAcquisitionFailed => 'Permission acquisition failed';
	@override String get personalCard => 'Personal card';
	@override String get personalInformation => 'Profile';
	@override String get pinCodeFillTips => 'Please fill all squares';
	@override String get profileSettings => 'Profile settings';
	@override String get reEdit => 'Re-edit';
	@override String get regionSearchHint => 'Search by region name';
	@override String regionSelectedLevelHint({required Object region, required Object level}) => 'Selected ${region} (level ${level}). You can finish now, or keep drilling down.';
	@override String get releaseFingerCancelSending => 'Release finger to cancel sending';
	@override String get removeContactFromTag => 'Remove contact from tag';
	@override String get removeMember => 'Remove member';
	@override String get atMentionYouTag => '[@you] ';
	@override String get atMentionLeftMember => '@Left member';
	@override String get muteNotifications => 'Mute notifications';
	@override String get muteNotificationsHint => 'You won\'t get new-message alerts; unread counts still show in the list';
	@override String get revokeExpired => 'Can\'t revoke messages older than 2 minutes';
	@override String get quickReplyAddTitle => 'Add quick reply';
	@override String get quickReplyEditTitle => 'Edit quick reply';
	@override String get removeAdmin => 'Remove Admin';
	@override String get setAdminConfirm => 'Set this member as admin?';
	@override String get removeAdminConfirm => 'Remove admin role from this member?';
	@override String get unmuteMemberConfirm => 'Unmute this member?';
	@override String get kickMemberConfirm => 'Remove this member from the group?';
	@override String get setAdminSuccess => 'Admin set';
	@override String get setAdminFailed => 'Failed to set admin';
	@override String get removeAdminSuccess => 'Admin removed';
	@override String get removeAdminFailed => 'Failed to remove admin';
	@override String get muteMemberSuccess => 'Member muted';
	@override String get muteMemberFailed => 'Failed to mute member';
	@override String get unmuteMemberSuccess => 'Member unmuted';
	@override String get unmuteMemberFailed => 'Failed to unmute member';
	@override String get kickMemberSuccess => 'Member removed';
	@override String get kickMemberFailed => 'Failed to remove member';
	@override String get notMuted => 'Not Muted';
	@override String get muteDuration => 'Mute Duration';
	@override String get muteDuration1hour => '1 Hour';
	@override String get muteDuration1day => '1 Day';
	@override String get muteDuration7days => '7 Days';
	@override String get muteDuration5min => '5 Minutes';
	@override String get muteDuration10min => '10 Minutes';
	@override String get muteDuration30min => '30 Minutes';
	@override String get muteDuration30days => '30 Days';
	@override String muteUnitSeconds({required Object count}) => '${count} sec';
	@override String get throttleWarning => 'Too many requests, please try again later';
	@override String throttleRetryAfter({required Object seconds}) => 'Too many requests, please retry after ${seconds} seconds';
	@override String get mutedCannotSend => 'Cannot send messages while muted';
	@override String get resetFilters => 'Reset filters';
	@override String get saveQrCode => 'Save QR code';
	@override String get saveSuccess => 'Saved successfully';
	@override String get scanQrcodeAddFriend => 'Scan the QR code above to add me as a friend';
	@override String get search => 'Search';
	@override String get searchScope => 'Search scope';
	@override String get searchAll => 'All messages';
	@override String get searchChatContent => 'Find chat content';
	@override String get searchChatRecord => 'Find chat history';
	@override String get searchError => 'Search error';
	@override String get searchHint => 'Enter keywords to search messages';
	@override String get searchHistory => 'Search history';
	@override String get searchLocation => 'Search location';
	@override String get searchMessagesHint => 'Search chat content';
	@override String get searchNoFound => 'Search results empty :(';
	@override String get searchNoResults => 'No search results';
	@override String get noSearchHistory => 'No search history yet';
	@override String get searchResults => 'Search results';
	@override String get selectAll => 'Select all';
	@override String get selectContacts => 'Select contacts';
	@override String get selectedRegion => 'Selected region';
	@override String get sendMsgNotFriendTips => 'Friend verification required. Please send a friend request first to chat.';
	@override String get share => 'Share';
	@override String get slideUpCancelSending => 'Swipe up to cancel sending';
	@override String get storagePermissionNotObtained => 'Storage permission not granted';
	@override String get submittedAt => 'Submitted at';
	@override String get sureDeleteData => 'Confirm deletion? This action cannot be undone.';
	@override String get sureDeleteGroupChatRecord => 'Delete group chat records?';
	@override String get switchEnvironment => 'Switch environment';
	@override String timeDaysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} day ago',
		other: '${n} days ago',
	);
	@override String timeHoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} hour ago',
		other: '${n} hours ago',
	);
	@override String get timeJustNow => 'Just now';
	@override String timeMinutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} minute ago',
		other: '${n} minutes ago',
	);
	@override String get tipConnectDesc => 'No network';
	@override String tipConnectDescWithParen({required Object param}) => '(${param})';
	@override String tipDeleteContact({required Object param}) => 'Delete contact "${param}" and also delete chat records with this contact';
	@override String tipDeviceSpace({required Object param1, required Object param2}) => 'Occupies ${param1}% of device storage(${param2})';
	@override String tipSiteQuota({required Object param1, required Object param2}) => 'Uses ${param1}% of site quota (quota limit ${param2})';
	@override String get tipDraft => 'Draft';
	@override String get tipFailed => 'Operation failed!';
	@override String get tipSuccess => 'Operation successful!';
	@override String get tipTips => 'Tips';
	@override String get titleContact => 'Contacts';
	@override String get today => 'Today';
	@override String get unknown => 'Unknown';
	@override String get unknownMessage => 'Unknown message';
	@override String get updateLog => 'Update log';
	@override String get updateNow => 'Update now';
	@override String get uploading => 'Uploading';
	@override String get uploadSuccess => 'Upload successful';
	@override String get uploadFailed => 'Upload failed';
	@override String get userDataTips => 'Includes app runtime files and all user data like chat messages and friend connections.';
	@override String get userDisabledOrDeleted => 'User is disabled or deleted';
	@override String get userNotExist => 'User does not exist';
	@override String get version => 'Version';
	@override String get videoCall => 'Video call';
	@override String get viewAllGroupMember => 'View all group members';
	@override String get voiceCall => 'Voice call';
	@override String get groupCall => 'Group call';
	@override String get callDisconnected => 'Call disconnected';
	@override String get connecting => 'Connecting…';
	@override String get voiceInputNotImplemented => 'Voice input feature not implemented';
	@override String get waitingDownload => 'Waiting for download';
	@override String get waitingPeerAccept => 'Waiting for the other party to accept invite...';
	@override String get warning => 'Warning:';
	@override String get webpageLoading => 'Loading webpage...';
	@override String get yesterday => 'Yesterday';
	@override String get confirmRemoveFromDenylist => 'Confirm to remove this user from blocklist?';
	@override String get buttonRemove => 'Remove';
	@override String get removedFromDenylist => 'Removed from blocklist';
	@override String get newEmailAddress => 'New email address';
	@override String get emailAddress => 'Email address';
	@override String get enterEmailAddress => 'Please enter email address';
	@override String get getVerificationCode => 'Get verification code';
	@override String get confirmChange => 'Confirm change';
	@override String get verificationCodeSentToEmail => 'Verification code will be sent to this email. Please verify within the validity period.';
	@override String get verificationCodeSentToMobile => 'Verification code will be sent to this phone. Please verify within the validity period.';
	@override String get sendFailed => 'Failed to send';
	@override String get forceOffline => 'Offline';
	@override String get forceDeviceOffline => 'Make this device offline';
	@override String get forceDeviceOfflineConfirm => 'Will send offline command to this device, confirm to continue?';
	@override String get confirmForceOffline => 'Confirm offline';
	@override String get forceOfflineCommandSent => 'Offline command sent';
	@override String get feedbackSlogan => 'Your suggestions are our motivation for improvement';
	@override String get newFeedback => 'New feedback';
	@override String get feedbackHistory => 'Feedback history';
	@override String get confirmDelete => 'Confirm delete';
	@override String get verificationCode => 'Verification code';
	@override String get feedbackContent => 'Feedback content';
	@override String get officialReply => 'Official reply';
	@override String get setPasswordSecurityTips => 'Set a login password to enhance security and ensure you can always access your account.';
	@override String get locationHidden => 'Your location has been hidden';
	@override String get locationVisible => 'Your location has been shown';
	@override String get noNearbyPeople => 'No nearby people yet';
	@override String get clickSearchButtonToFind => 'Click the search button above to find nearby people';
	@override String get operationFailed => _root.common.error;
	@override String get featureInDevelopment => 'Feature under development...';
	@override String get addedToDenylist => 'Added to blocklist';
	@override String get groupAnnouncementPublish => 'Publish announcement';
	@override String get pleaseEnterAnnouncementContent => 'Please enter announcement content';
	@override String get selectExpirationDateOptional => 'Select expiration date (optional)';
	@override String get groupAnnouncementDeleteConfirm => 'Are you sure you want to delete this announcement?';
	@override String get groupAnnouncementDelete => 'Delete';
	@override String get groupAnnouncementLoadFailed => 'Failed to load announcements, please try again later';
	@override String get groupAnnouncementPublishFailed => 'Failed to publish announcement';
	@override String get groupAnnouncementPublishSuccess => 'Announcement published';
	@override String get groupAnnouncementDeleteFailed => 'Failed to delete announcement';
	@override String get groupAnnouncementDeleteSuccess => 'Announcement deleted';
	@override String get privacyClearChatHistory => 'Clear chat history';
	@override String get privacyClearChatHistoryConfirm => 'Are you sure you want to clear all chat history? This action cannot be undone.';
	@override String get privacyLogoutAccountConfirm => 'Are you sure you want to delete your account? This action will permanently delete your account and all data, and cannot be undone.';
	@override String get privacySettings => 'Privacy settings';
	@override String get searchSettings => 'Search settings';
	@override String get allowSearchByAccount => 'Allow search by account';
	@override String get allowSearchByAccountDesc => 'Other users can find you through your account';
	@override String get allowAddByPhone => 'Allow add by phone';
	@override String get allowAddByPhoneDesc => 'Other users can add you as a friend through your phone number';
	@override String get allowAddByQR => 'Allow add by QR code';
	@override String get allowAddByQRDesc => 'Other users can add you as a friend by scanning your QR code';
	@override String get statusSettings => 'Status settings';
	@override String get showOnlineStatus => 'Show online status';
	@override String get showOnlineStatusDesc => 'When off, friends cannot see your online status or last seen time; message delivery is unaffected';
	@override String get allowNearbyVisible => 'Visible to nearby people';
	@override String get dataSettings => 'Data settings';
	@override String get clearChatRecords => 'Clear chat records';
	@override String get clearChatRecordsDesc => 'Clear all chat records, this action cannot be undone';
	@override String get deleteAccountAction => 'Delete account';
	@override String get deleteAccountActionDesc => 'Permanently delete account and all data, this action cannot be undone';
	@override String get chatHistoryCleared => 'Chat history cleared';
	@override String get chatDeleteMessage => 'Delete message';
	@override String get chatCopy => 'Copy';
	@override String get chatSaveImage => 'Save image';
	@override String get chatDeleteLocalOnly => 'Delete local only';
	@override String get chatDeleteFailed => 'Delete failed';
	@override String get chatNetworkErrorDeleteLocal => 'Network connection failed. Delete local message only?';
	@override String get chatDeleteConfirm => 'Are you sure you want to delete this message? This action cannot be undone.';
	@override String get chatDeleteOnlyLocal => 'Delete only for you, still visible to others';
	@override String get chatDeleteAll => 'Delete for everyone, cannot be undone';
	@override String get chatInitFailed => 'Chat initialization failed';
	@override String get cameraShootFailed => 'Camera failed';
	@override String get cameraCapture => 'Camera';
	@override String get cameraModePhoto => 'Photo';
	@override String get cameraModeVideo => 'Video';
	@override String get cameraRetake => 'Retake';
	@override String get cameraUse => 'Use';
	@override String get cameraNoDevice => 'No camera available';
	@override String get avatarEditAvatar => 'Edit avatar';
	@override String get backgroundUseCustomColor => 'Use custom color';
	@override String get backgroundOnlySolidColor => 'Only applies to solid color backgrounds';
	@override String get backgroundSelectColor => 'Select color';
	@override String get profileShareProfile => 'Share profile';
	@override String get tagClearAllConfirm => 'Are you sure you want to clear all tags?';
	@override String get tagClearAll => 'Confirm clear';
	@override String get audioPlayFailed => 'Playback failed';
	@override String forcedOfflineByDevice({required Object device}) => 'You have been forced offline by device [${device}]';
	@override String get loadingTagDataFailed => 'Failed to load tag data';
	@override String get pleaseEnterContent => 'Please enter content';
	@override String get comingSoon => 'Coming soon';
	@override String get backgroundTransparency => 'Background Transparency';
	@override String get defaultBackground => 'Default Background';
	@override String get solidColorBackground => 'Solid Color Background';
	@override String get selectImageFailed => 'Failed to select image';
	@override String get locationSelectNotImplemented => 'Location selection feature not implemented';
	@override String get selectLocationFailed => 'Failed to select location';
	@override String get sendCardNotImplemented => 'Card sending feature not implemented';
	@override String get voiceSendFailed => 'Failed to send voice';
	@override String get featureNotImplemented => 'Feature not implemented';
	@override String get sendCollectionNotImplemented => 'Collection sending feature not implemented';
	@override String get fileOpenNotImplemented => 'File opening feature not implemented';
	@override String get fileShareNotImplemented => 'File sharing feature not implemented';
	@override String get retrySuccess => 'Resent successfully';
	@override String get deleteSuccess => 'Deleted successfully';
	@override String get localDeleteSuccess => 'Local deletion successful';
	@override String get localDeleteFailed => 'Local deletion failed';
	@override String get revokeSuccess => 'Revoked successfully';
	@override String get editContentCannotBeEmpty => 'Edit content cannot be empty';
	@override String get editSuccess => 'Edit successful';
	@override String get enabled => 'Enabled';
	@override String get disabled => 'Disabled';
	@override String get fontSizeSettingUpdated => 'Font size setting updated';
	@override String get fontSizeSetting => 'Font Size Setting';
	@override String get fontTooSmallMayAffect => 'Font is too small and may affect reading';
	@override String get dragSliderAdjustFontSize => 'Drag slider to adjust font size';
	@override String get personalInfo => 'Personal Info';
	@override String get nicknameNotSet => 'Nickname not set';
	@override String get basicInfo => 'Basic Info';
	@override String get contactInfo => 'Contact Info';
	@override String get editTags => 'Edit Tags';
	@override String get quickActions => 'Quick Actions';
	@override String get noNewFriendRequests => 'No new friend requests for now';
	@override String get pleaseEnterVerificationMessage => 'Please enter verification message';
	@override String get unknownRegion => 'Unknown region';
	@override String get noCommonGroups => 'No common groups';
	@override String get noMoreInfo => 'No more information';
	@override String get verificationMessage => 'Verification Message';
	@override String burnEnabledMessage({required Object duration}) => 'After enabling: Messages will be auto-destroyed ${duration} after being read';
	@override String get burnDisabledMessage => 'After disabling: Messages will not be auto-destroyed';
	@override String get noGroupAnnouncement => 'No group announcement';
	@override String get featureComingSoon => 'Feature coming soon';
	@override String get understood => 'Understood';
	@override String get noProblem => 'No problem';
	@override String get onMyWay => 'On my way';
	@override String get operationOptions => 'Operation Options';
	@override String get copyTextContent => 'Copy text content';
	@override String get shareWithOtherFriends => 'Share with other friends';
	@override String get addTagsToFavorites => 'Add tags to favorites';
	@override String get addRemarkToFavorites => 'Add remark to favorites';
	@override String get deleteThisCollection => 'Delete this collection';
	@override String get changeSuccess => 'Changed successfully';
	@override String get lengthOk => 'Length OK';
	@override String get confirmNewPassword => 'Confirm New Password';
	@override String get validationPassed => 'Validation passed';
	@override String get momentsContentHint => 'Share something...';
	@override String get momentsAddMedia => 'Add media';
	@override String get momentsAllowUidsLabel => 'Visible to these UIDs (comma-separated)';
	@override String get momentsNoData => 'No moments yet';
	@override String get momentsDeleteConfirm => 'Are you sure you want to delete this moment?';
	@override String get momentsDeleteCommentConfirm => 'Are you sure you want to delete this comment?';
	@override String get momentsNotFound => 'Moment not found or no permission to view';
	@override String get momentsContentOrMediaRequired => 'Content or media is required';
	@override String get momentsPublishFailed => 'Failed to publish';
	@override String get momentsAllowComment => 'Allow Comments';
	@override String get momentsNoComments => 'No comments yet';
	@override String get momentsCommentFailed => 'Comment failed, please try again';
	@override String get momentsDeleteFailed => 'Delete failed, please try again';
	@override String get momentsReportSubmitted => 'Report submitted';
	@override String get momentsReportFailed => 'Report failed, please try again';
	@override String get momentReportReasonSpam => 'Spam or ads';
	@override String get momentReportReasonHarassment => 'Harassment';
	@override String get momentReportReasonPorn => 'Pornography';
	@override String get momentReportReasonFraud => 'Fraud or scam';
	@override String get momentReportReasonInfringement => 'Copyright infringement';
	@override String get momentReportReasonOther => 'Other';
	@override String get momentReportReasonPrompt => 'Select a reason';
	@override String get momentsLoadMoreComments => 'Load more comments';
	@override String get momentsUploadFailed => 'Media upload failed, please try again';
	@override String get saveFailed => 'Save failed';
	@override String get confirm => 'Confirm';
	@override String get success => 'Success';
	@override String get personalDisplay => 'Personal Display';
	@override String get personalSignature => 'Personal Signature';
	@override String get personalBackground => 'Personal Background';
	@override String get expression => 'Expression';
	@override String get extendedInfo => 'Extended Info';
	@override String get profession => 'Profession';
	@override String get shareFailed => 'Share failed';
	@override String exportSuccessThenCopiedToClipboard({required Object param}) => '${param} format profile exported and copied to clipboard';
	@override String get setRegion => 'Set Region';
	@override String get deleteOperationAbnormal => 'Delete operation failed, please try again';
	@override String get revoking => 'Revoking...';
	@override String get editing => 'Editing...';
	@override String get messageIdCannotBeEmpty => 'Message ID is empty, cannot perform operation';
	@override String get startRevokeMessageFlow => 'Recalling message';
	@override String get revokeMessageTracking => 'Processing recall';
	@override String get useNewActionMechanism => 'Processing';
	@override String get revokeMessageSendResult => 'Recall result';
	@override String get revokeRequestSendComplete => 'Recall request sent';
	@override String get revokeFailed => 'Revoke failed';
	@override String get revokeMessageException => 'Recall error';
	@override String get revokeOperationAbnormal => 'Recall operation failed';
	@override String get startEditMessageFlow => 'Editing message';
	@override String get editMessageTracking => 'Processing edit';
	@override String get newContent => 'New content';
	@override String get editMessageSendResult => 'Edit result';
	@override String get editRequestSendComplete => 'Edit request sent';
	@override String get editFailed => 'Edit failed';
	@override String get editMessageException => 'Edit error';
	@override String get editOperationAbnormal => 'Edit operation failed';
	@override String get error => 'Error';
	@override String get cannotOpenWebpage => 'Cannot open webpage';
	@override String get selectImageFailedWithError => 'Failed to select image';
	@override String get reactionAdded => 'Reaction added';
	@override String get reactionCancelled => 'Reaction cancelled';
	@override String get retryFailedPleaseCheckNetwork => 'Retry failed, please check your network connection';
	@override String get retryAbnormal => 'Retry failed';
	@override String get deleteFailedPleaseTryAgain => 'Delete failed, please try again';
	@override String get deleteFailedPleaseCheckNetwork => 'Delete failed, please check your network connection';
	@override String get seconds => 'seconds';
	@override String get settingFailedPleaseTryAgain => 'Setting failed, please try again';
	@override String partialDeleteSuccess({required Object success, required Object fail}) => 'Partial delete success: ${success} successful, ${fail} failed';
	@override String get recordingCancelled => 'Recording cancelled';
	@override String get pullOfflineMessagesFailed => 'Failed to pull offline messages';
	@override String get pullOfflineMessagesAbnormal => 'Failed to pull offline messages';
	@override String get logoutRequestFailedPleaseCheckNetwork => 'Logout request failed, please check your network connection';
	@override String get permissionOnlySupportAndroidAndIos => 'Permission only supports Android and iOS';
	@override String get chatStatusFailed => 'Failed';
	@override String get chatErrorInDenylist => 'You are on their blacklist';
	@override String get notificationFriendRequest => 'Friend Request';
	@override String notificationFriendRequestBody({required Object requesterName}) => '${requesterName} wants to add you as a friend';
	@override String get notificationGroupInvite => 'Group Invite';
	@override String notificationGroupInviteBody({required Object inviterName, required Object groupName}) => '${inviterName} invited you to join ${groupName}';
	@override String get youRevokedMessage => 'You revoked a message';
	@override String get otherRevokedMessage => 'The other party revoked a message';
	@override String get networkFailureTryAgain => 'Network error. Please try again!';
	@override String get networkNotAvailable => 'No internet connection.';
	@override String get pleaseCheckNetworkConnection => 'Please check your network connection.';
	@override String lastSeenMinutesAgo({required num n}) => _root.common.timeMinutesAgo(n: n);
	@override String lastSeenHoursAgo({required num n}) => _root.common.timeHoursAgo(n: n);
	@override String lastSeenDaysAgo({required num n}) => _root.common.timeDaysAgo(n: n);
	@override String get fontSettings => _root.common.fontSizeSetting;
	@override String get retryingSend => 'Retrying send...';
	@override String get quickReplyOk => 'OK';
	@override String get quickReplyOkThanks => 'OK, thanks';
	@override String get noDetailedInfo => 'This user has not set detailed personal information';
	@override String get noNewRegisteredUsers => 'No new registered users Please check back later';
	@override String get newRegisteredUsersTip => 'Recently registered users are shown here, you can add them as friends';
	@override String get noFavoritesYet => 'No favorites yet. Start collecting interesting messages!';
	@override String get fontPreviewText => 'This is the body text. You can see how different font sizes look here.';
	@override String get smaller => 'Smaller';
	@override String currentFontScale({required Object param1, required Object param2}) => 'Current: ${param1} ${param2}%';
	@override String groupAnnouncementExpiry({required Object time}) => 'Expires: ${time}';
	@override String get groupAlbumCreateFailed => 'Create failed, please try again';
	@override String get groupAlbumDeleteTitle => 'Delete Album';
	@override String groupAlbumDeleteConfirm({required Object name}) => 'Delete album「${name}」?';
	@override String get groupAlbumDeleted => 'Album deleted';
	@override String get groupAlbumDeleteFailed => 'Delete failed, please try again';
	@override String get groupAlbumRenameFailed => 'Update failed, please try again';
	@override String get groupAlbumUploadTooltip => 'Upload photo';
	@override String get groupAlbumDeleteTooltip => 'Delete album';
	@override String get groupAlbumNoAlbum => 'No albums yet';
	@override String get groupAlbumPhotoReadFailed => 'Failed to read photo, please retry';
	@override String get groupAlbumPhotoUploaded => 'Photo uploaded';
	@override String get groupAlbumPhotoUploadFailed => 'Upload failed, please try again';
	@override String groupAlbumUploadRetryFailed({required Object count}) => 'Retry uploading ${count} failed photos';
	@override String groupAlbumPhotoUploadedPartial({required Object success, required Object fail}) => '${success} uploaded, ${fail} failed';
	@override String get groupAlbumCreateTooltip => 'New album';
	@override String get groupAlbumPhotoBatchDeleteTitle => 'Bulk delete photos';
	@override String groupAlbumPhotoBatchDeleteConfirm({required Object count}) => 'Delete ${count} selected photos?';
	@override String get groupAlbumPhotoDeleteFailed => 'Delete failed, please try again';
	@override String groupAlbumPhotoDeletedAll({required Object count}) => 'Deleted ${count} photos';
	@override String groupAlbumPhotoDeletedPartial({required Object success, required Object fail}) => 'Deleted ${success}, ${fail} failed';
	@override String get groupAlbumPhotoDeleteTitle => 'Delete Photo';
	@override String get groupAlbumPhotoDeleteConfirm => 'Delete this photo?';
	@override String get groupAlbumPhotoDeleted => 'Photo deleted';
	@override String get groupAlbumPhotoBatchDeleteTooltip => 'Bulk delete';
	@override String get groupAlbumPhotoExitSelection => 'Exit selection';
	@override String get groupAlbumPhotoOpenFailed => 'Cannot open photo link';
	@override String get groupAlbumPhotoNotFound => 'Photo not found or deleted';
	@override String get groupAlbumPhotoOpenExternal => 'Open in app';
	@override String get groupAlbumPhotoCoverUpdated => 'Set as album cover';
	@override String get groupAlbumPhotoCoverFailed => 'Set cover failed, please try again';
	@override String get groupAlbumPhotoNext => 'Next';
	@override String get groupAlbumPhotoResolution => 'Resolution';
	@override String get groupAlbumPhotoUploader => 'Uploaded by';
	@override String get sectionDisplay => 'Display';
	@override String get sectionTheme => 'Theme';
	@override String get selectLanguage => 'Select Language';
	@override String get completionSuggestions => 'Suggestions:';
	@override String get sectionGeneral => 'General';
	@override String get sectionPrivacySecurity => 'Privacy & Security';
	@override String get sectionHelpAbout => 'Help & About';
	@override String get msgOnlyVisibleToParties => 'Message readable only by sender and recipient';
	@override String get msgNotEncrypted => 'Message transmitted unencrypted';
	@override String unreadCount({required Object count}) => '${count} unread';
	@override String durationMinutes({required Object count}) => '${count}min';
	@override String durationSeconds({required Object count}) => '${count}s';
	@override String get rechargeAmountError => 'Please enter an amount between ¥0.01 and ¥10,000';
	@override String get rechargeSuccess => 'Top up successful';
	@override String get rechargeConfirm => 'Confirm Top Up';
	@override String get transactionHistory2 => 'Transaction History';
	@override String get noTransactionHistory => 'No transactions yet';
	@override String get transactionTypeIncome => 'Top Up';
	@override String get transactionTypeExpense => 'Purchase';
	@override String get sectionLoginCredentials => 'Login Credentials';
	@override String get channelInvitations => 'Channel Invitations';
	@override String get acceptInvitationFailed => 'Failed to accept invitation';
	@override String get rejectInvitationFailed => 'Failed to reject invitation';
	@override String get invitationAccepted => 'Invitation accepted';
	@override String get invitationRejected => 'Invitation rejected';
	@override String get invitationStatusPending => 'Pending';
	@override String get invitationStatusAccepted => 'Accepted';
	@override String get invitationStatusRejected => 'Rejected';
	@override String get invitationStatusExpired => 'Expired';
	@override String get invitationStatusCancelled => 'Cancelled';
	@override String get invitationStatusUnknown => 'Unknown';
	@override String get noReceivedInvitations => 'No invitations received';
	@override String get noSentInvitations => 'No invitations sent';
	@override String get processingDots => 'Processing...';
	@override String get purchaseFailed => 'Purchase failed, please try again';
	@override String get purchaseSuccess => 'Purchase successful';
	@override String get noOrders => 'No orders yet';
	@override String get orderDetailLoadFailed => 'Failed to load order details';
	@override String orderNoLabel({required Object no}) => 'Order No: ${no}';
	@override String get orderStatusCancelled => 'Cancelled';
	@override String get orderStatusUnknown => 'Unknown';
	@override String get fileOpenFailed => 'Unable to open this file';
	@override String get e2eeLocalBackup => 'Local Backup';
	@override String get e2eeLocalBackupDesc => 'Export encrypted backup file locally or to cloud';
	@override String get e2eeDeleteKey => 'Delete Key';
	@override String get e2eeDeleteKeyDesc => 'Delete locally stored key (cannot be recovered)';
	@override String get e2eeCurrentKeyInfo => 'Current Key Info';
	@override String get e2eeE2EEEnabled => 'End-to-end encryption enabled';
	@override String get e2eeNoKeyDetected => 'No E2EE Key Detected';
	@override String get e2eeNoKeyDesc => 'Please generate a key pair or restore from backup';
	@override String get e2eeAboutTitle => 'About End-to-End Encryption';
	@override String get e2eeInfoPoint1 => '• Your messages are encrypted before sending, the server cannot read them';
	@override String get e2eeInfoPoint2 => '• Old messages may become unreadable after changing device or deleting key';
	@override String get e2eeInfoPoint3 => '• Please back up your key regularly to prevent data loss';
	@override String get e2eeExportBackup => 'Export Backup';
	@override String get e2eeExportBackupDesc => 'Generate encrypted backup file';
	@override String get e2eeImportBackup => 'Import Backup';
	@override String get e2eeImportBackupDesc => 'Restore key from backup file';
	@override String get e2eeGenerateKeyConfirm => 'Generate a new E2EE key pair?';
	@override String get e2eeWarnOldMessagesLost => '• Old messages will be unreadable';
	@override String get e2eeWarnNeedNewBackup => '• A new backup file will need to be generated';
	@override String get e2eeConfirmGenerate => 'Confirm Generate';
	@override String get aiPlaintextConfirmTitle => 'Plaintext chat with AI assistant';
	@override String get aiPlaintextConfirmBody => 'Messages and attachments in this chat are NOT end-to-end encrypted; the server can read them.';
	@override String get aiPlaintextConfirmNote => 'This device will remember your confirmation and ask again if the peer\'s identity or key changes.';
	@override String get aiPlaintextConfirmOk => 'I understand, send';
	@override String get aiPlaintextConfirmCancel => 'Cancel';
	@override String get e2eeDeleteKeyConfirm => 'Delete the current key?';
	@override String get e2eeWarnCannotRestore => '• Cannot be recovered after deletion';
	@override String get e2eeWarnAllMsgsLost => '• All E2EE messages will be unreadable';
	@override String get e2eeConfirmDelete => 'Confirm Delete';
	@override String get e2eeKeyGeneratedSuccess => 'Key Generated Successfully';
	@override String e2eeDeviceIdInfo({required Object id}) => 'Device ID: ${id}';
	@override String e2eeKeyIdInfo({required Object id}) => 'Key ID: ${id}';
	@override String e2eeCreatedAtInfo({required Object time}) => 'Created: ${time}';
	@override String get e2eeImportantNote => 'Important Note';
	@override String get e2eeWarnOldMayNotDecrypt => '• Old messages may be unreadable';
	@override String get e2eeSuggestBackupNow => '• It is recommended to export a backup immediately';
	@override String get e2eeGoBackup => 'Go Backup';
	@override String get e2eeKeyGenerateFailed => 'Key generation failed, please try again';
	@override String get e2eeKeyDeleted => 'Key deleted';
	@override String get e2eeDeleteFailed => 'Deletion failed, please try again';
	@override String get webFeatureNotification => 'Desktop Notifications';
	@override String get webFeatureNotificationDesc => 'Receive new message alerts even when you\'re away from the page';
	@override String get webQRConfirmOnPhone => 'Please confirm login on your phone';
	@override String get webQRLoginFailed => 'Login failed';
	@override String get webQRLoginSuccess => 'Login successful';
	@override String webQRExpiresIn({required Object seconds}) => 'Expires in ${seconds} seconds';
	@override String get webQRStatusFailed => 'Login failed, please try again';
	@override String get webQRStatusSuccess => 'Redirecting...';
	@override String get webLoginEmptyError => 'Please enter account and password';
	@override String get webQRGenerateFailed => 'Failed to generate QR code';
	@override String get webQRTokenInvalid => 'Invalid login token';
	@override String get e2eeErrNoRecipientKey => 'Cannot get recipient\'s device key, message not sent';
	@override String get e2eeErrPeerNotOnboarded => 'The other person has never signed in on any device yet, so the message cannot be encrypted. Please try again after they sign in.';
	@override String get e2eeDecryptFailed => 'Message cannot be decrypted';
	@override String get e2eeDecryptFailedReasons => 'This message cannot be decrypted. Possible reasons:';
	@override String get e2eeDecryptReasonOtherDevice => '• You logged in on another device';
	@override String get e2eeDecryptReasonKeyExpired => '• Device key has expired';
	@override String get e2eeDecryptReasonDataCorrupt => '• App data is corrupted';
	@override String get e2eeDecryptChooseSolution => 'Please choose a solution:';
	@override String get e2eeDecryptRecreateHint => 'Note: after recreating, the other party needs to fetch your new key; encrypted messages not yet delivered during the change may not be resent automatically. Message history is not affected.';
	@override String get e2eePeerKeyChanged => 'This contact\'s safety number has changed (they may have reinstalled the app or switched devices). If security matters to you, verify their identity through another channel.';
	@override String get complianceKeyChangedTitle => 'Compliance audit key has changed';
	@override String get complianceKeyChangedBody => 'The compliance audit public key from the server does not match the locally pinned value. If this is an intentional key rotation by your administrator, tap "Confirm rotation". Otherwise, do not send encrypted messages and contact your administrator.';
	@override String get complianceKeyChangedActionConfirm => 'Confirm rotation';
	@override String get complianceKeyChangedActionKeep => 'Not now';
	@override String get e2eeDecryptActionRecreateKey => 'Recreate key (recommended)';
	@override String get e2eeDecryptActionRelogin => 'Log in again';
	@override String get e2eeDecryptActionRemindLater => 'Remind me later';
	@override String get e2eeBackupExportTitle => 'Export E2EE Backup';
	@override String get e2eeBackupPwdCantRecover => '• Backup password cannot be recovered, please remember it!';
	@override String get e2eeBackupStoreMultipleNote => '• Store backup file in multiple secure locations (email, cloud, USB)';
	@override String get e2eeBackupPwdLabel => 'Backup Password *';
	@override String get e2eeBackupPwdHint => 'At least 12 chars, with upper/lowercase letters, numbers and special symbols';
	@override String get e2eeBackupConfirmPwdLabel => 'Confirm Password *';
	@override String get e2eeBackupConfirmPwdHint => 'Enter password again';
	@override String get e2eeBackupNoteLabel => 'Note (optional)';
	@override String get e2eeBackupNoteHint => 'e.g. Main phone backup - Jan 2026';
	@override String get e2eeBackupPwdStrengthLabel => 'Password strength';
	@override String get e2eeBackupPwdWeak => 'Weak - add more complexity';
	@override String get e2eeBackupPwdMedium => 'Medium - add more length or complexity';
	@override String get e2eeBackupPwdStrong => 'Strong - acceptable';
	@override String get e2eeBackupPwdVeryStrong => 'Very strong - secure';
	@override String get e2eeBackupGenerateBtn => 'Generate backup file';
	@override String get e2eeBackupFileGenerated => 'Backup file generated!';
	@override String get e2eeBackupShareBtn => 'Share via email / cloud';
	@override String get e2eeBackupShareContent => 'This is my Imboy E2EE key backup file. Keep it safe and do not share with others.';
	@override String get e2eeBackupErrPwdMismatch => 'Passwords do not match';
	@override String get e2eeBackupErrNoKeyData => 'Unable to retrieve key data';
	@override String get e2eeBackupErrExportFailed => 'Export failed, please try again';
	@override String get e2eeBackupErrShareFailed => 'Share failed, please try again';
	@override String get e2eeBackupExportSuccessTitle => 'Backup exported successfully';
	@override String get e2eeBackupExportSuccessBody => 'Your E2EE key backup has been successfully generated.';
	@override String get e2eeBackupImportantNoteColon => 'Important:';
	@override String get e2eeBackupKeepSafe => '• Keep the backup file and password safe';
	@override String get e2eeBackupStoreMultipleLoc => '• Store the file in multiple secure locations';
	@override String get e2eeBackupPwdCantRecoverNote => '• Password cannot be recovered, please remember it';
	@override String get e2eeBackupImportTitle => 'Import E2EE Backup';
	@override String get e2eeBackupImportGuide => 'Import Instructions';
	@override String get e2eeBackupImportReplaceKey => '• Importing will replace the current E2EE key';
	@override String get e2eeBackupImportTrustedSource => '• Ensure the backup file comes from a trusted source';
	@override String get e2eeBackupSelectFile => 'Select backup file';
	@override String get e2eeBackupSelectFileHint => 'Tap to select backup file (.enc)';
	@override String get e2eeBackupInfoTitle => 'Backup info';
	@override String get e2eeBackupVersionLabel => 'Version';
	@override String get e2eeBackupAlgorithmLabel => 'Algorithm';
	@override String get e2eeBackupFileSizeLabel => 'File size';
	@override String e2eeBackupFileBytes({required Object bytes}) => '${bytes} bytes';
	@override String e2eeBackupGeneratedFile({required Object name}) => 'File: ${name}';
	@override String get e2eeBackupFileValid => '✓ File format is valid';
	@override String get e2eeBackupImportPwdHint => 'Enter the password set during backup';
	@override String get e2eeBackupImportBtn => 'Import key';
	@override String get e2eeBackupErrSelectFile => 'Failed to select file, please try again';
	@override String get e2eeBackupErrValidateFailed => 'File validation failed, please check file format';
	@override String get e2eeBackupErrImportFailed => 'Import failed, please check your password';
	@override String get e2eeBackupImportSuccessTitle => 'Import successful';
	@override String get e2eeBackupImportSuccessBody => 'E2EE key has been restored successfully!';
	@override String get e2eeBackupImportSuccessNote => 'Note: Only group sessions included in this backup and written successfully can unlock their corresponding history. One-to-one history cannot be recovered because 1:1 keys are not backed up across devices.';
	@override String get e2eeBackupHistoryGrantTitle => 'Restore historical group keys';
	@override String e2eeBackupHistoryGrantBody({required Object count}) => 'This separately authorizes this device to restore ${count} group keys and decrypt history only within each membership generation and message sequence range. Identity keys are already restored; canceling skips these group keys.';
	@override String e2eeBackupHistoryRestoreResult({required Object restored, required Object omitted}) => 'Historical group keys: ${restored} authorized and restored, ${omitted} omitted';
	@override String get e2eeBackupErrAccountMismatch => 'This backup belongs to a different account; restore rejected';
	@override String get e2eeBackupErrStaleBackup => 'This backup is older than the most recent successful restore on this device (possible replay); rejected';
	@override String get e2eeBackupRestorePartialTitle => 'Partially completed';
	@override String e2eeBackupRestorePartialBody({required Object written, required Object total}) => 'E2EE keys restored; group key restore interrupted (${written}/${total} entries written). Re-import the same backup to resume — repeated writes are safe';
	@override String get e2eeBackupSafetyNumberChangedNote => 'Your identity key has changed, so safety numbers with your contacts will change. Please re-verify';
	@override String get e2eeBackupCreatedAtRow => 'Created at';
	@override String get e2eeBackupCloudUploadBtn => 'Back up to cloud';
	@override String e2eeBackupCloudUploadSuccess({required Object version}) => 'Backed up to cloud (version ${version})';
	@override String get e2eeBackupErrCloudUploadFailed => 'Cloud backup failed, please retry';
	@override String get e2eeBackupCloudRestoreTitle => 'Restore from cloud backup';
	@override String e2eeBackupCloudRestoreHint({required Object version}) => 'Cloud backup detected (version ${version})';
	@override String get e2eeBackupCloudRestoreBtn => 'Restore from cloud';
	@override String get e2eeBackupCloudRestoreConfirmNote => 'Restoring will overwrite the current E2EE keys on this device';
	@override String get e2eeBackupCloudPwdHint => 'Enter your backup passphrase';
	@override String get e2eeBackupErrNoCloudBackup => 'No cloud backup found';
	@override String get e2eeBackupErrCloudPwd => 'Wrong passphrase or corrupted backup';
	@override String get e2eeBackupErrCloudRestoreFailed => 'Cloud restore failed, please retry';
	@override String get e2eeBackupUrlImportTitle => 'Or import from a link';
	@override String get e2eeBackupUrlImportHint => 'Paste the backup file URL (HTTPS only); it will be downloaded and verified automatically';
	@override String get e2eeBackupUrlFieldLabel => 'Backup file URL';
	@override String get e2eeBackupUrlFieldHint => 'https://...';
	@override String get e2eeBackupUrlImportBtn => 'Download and verify';
	@override String get e2eeBackupUrlDownloading => 'Downloading…';
	@override String get e2eeBackupErrUrlInvalid => 'Invalid URL, HTTPS only';
	@override String get e2eeBackupErrUrlDownload => 'Download failed, please check the URL and network';
	@override String get e2eeBackupErrUrlTimeout => 'Download timed out, please retry';
	@override String get e2eeBackupErrUrlTls => 'Secure connection failed, unable to verify server certificate';
	@override String get e2eeBackupErrUrlHttp => 'Server returned an error';
	@override String get e2eeBackupErrUrlEmpty => 'Server returned empty content';
	@override String get e2eeBackupErrUrlTooLarge => 'File too large (exceeds 10MB limit)';
	@override String get passwordEncryptFailed => 'Password encryption failed';
	@override String get initConfigTimeout => 'Config fetch timed out: please check network or server status';
	@override String initConfigNetworkError({required Object code}) => 'Network or server error (HTTP ${code})';
	@override String get initConfigProtocolError => 'Server returned an invalid protocol response';
	@override String get initConfigFetchFailed => 'Failed to fetch config, please check your network connection';
	@override String get initConfigDecryptFailed => 'Configuration decryption failed: the app and server security keys do not match. Please update the app or contact support.';
	@override String get saveFailedRetry => 'Save failed, please try again';
	@override String get downloadFileNotFound => 'Download file not found, please retry';
	@override String downloadHashRetrying({required Object retry, required Object max}) => 'File verification failed, re-downloading (${retry}/${max})';
	@override String get downloadHashFailed => 'File verification failed repeatedly, please check your network and retry';
	@override String get buttonBackHome => 'Back to Home';
	@override String get featureNotEnabled => 'This feature is not enabled';
	@override String featureDisabledName({required Object name}) => '${name} is not enabled and temporarily unavailable';
	@override String get imageLoadFailed => 'Load failed';
	@override String loadFailedWithError({required Object error}) => 'Load failed: ${error}';
	@override String get webAudioNotSupported => 'Voice messages are not supported on the web platform';
	@override String e2eeKeyRecreationFailed({required Object error}) => 'Key creation failed: ${error}';
	@override String get redPacket => 'Red Packet';
	@override String get transfer => 'Transfer';
	@override String get withdraw => 'Withdraw';
	@override String get redPacketSend => 'Send Red Packet';
	@override String get redPacketDetail => 'Red Packet Details';
	@override String get transferSend => 'Send Transfer';
	@override String get greetingDefault => 'Best wishes!';
	@override String transferAmountYuan({required Object amount}) => 'Transfer: ${amount} CNY';
	@override String get insufficientBalance => 'Insufficient Balance';
	@override String get withdrawSuccess => 'Withdrawal Successful';
	@override String get withdrawConfirm => 'Confirm Withdrawal';
	@override String get withdrawFeeNotice => 'Fees and arrival time are subject to actual settlement';
	@override String get withdrawAmountError => 'Amount must be at least ¥0.01';
	@override String get withdrawAccountEmpty => 'Please enter your withdrawal account';
	@override String get withdrawMethod => 'Withdrawal Method';
	@override String get withdrawAmountLabel => 'Withdrawal Amount';
	@override String get withdrawAlipay => 'Alipay';
	@override String get withdrawWechat => 'WeChat';
	@override String walletBalanceLabel({required Object balance}) => 'Wallet Balance ￥${balance}';
	@override String get withdrawAccountHintAlipay => 'Withdrawal Account (email or phone number)';
	@override String get withdrawAccountHintWechat => 'Withdrawal Account (WeChat ID)';
	@override String get withdrawAlipayFormatError => 'Please enter a valid Alipay email or phone number';
	@override String get withdrawWechatFormatError => 'Please enter a valid WeChat ID (6-20 characters, starting with a letter)';
	@override String withdrawConfirmAmount({required Object amount}) => 'Withdrawal Amount: ￥${amount}';
	@override String withdrawConfirmMethod({required Object method}) => 'Withdrawal Method: ${method}';
	@override String withdrawConfirmAccount({required Object account}) => 'Withdrawal Account: ${account}';
	@override String get contactInfoNotSynced => 'Contacts not synced';
	@override String get logoutFailed => 'Logout failed';
	@override String get notLoggedIn => 'Not logged in';
	@override String get insufficientBalanceTitle => 'Insufficient Balance';
	@override String insufficientBalanceContent({required Object currency, required Object balance, required Object price}) => 'Current balance ${currency} ${balance}, requires ${currency} ${price}. Please top up first.';
	@override String get goRecharge => 'Top Up';
	@override String get showPassword => 'Show password';
	@override String get hidePassword => 'Hide password';
	@override String get turnOnFlashlight => 'Turn on flashlight';
	@override String get turnOffFlashlight => 'Turn off flashlight';
	@override String get pauseScan => 'Pause scanning';
	@override String get resumeScan => 'Resume scanning';
	@override String get enterFullscreen => 'Enter fullscreen';
	@override String get exitFullscreen => 'Exit fullscreen';
	@override String get developer => 'Developer';
	@override String get fontSizeOptionSmall => 'Small';
	@override String get fontSizeOptionNormal => 'Standard';
	@override String get fontSizeOptionMedium => 'Medium';
	@override String get fontSizeOptionLarge => 'Large';
	@override String get fontSizeOptionExtraLarge => 'Extra large';
	@override String get fontSizeOptionHuge => 'Huge';
	@override String get searchFailedRetry => 'Search failed, please try again';
	@override String get searchDisabledTitle => 'Message search unavailable';
	@override String get searchDisabledByEncryption => 'End-to-end encryption is on, so the server cannot read your messages and full-text search is not available';
	@override String get amountMustPositive => 'Amount must be greater than 0';
	@override String get answer => 'Answer';
	@override String get collapse => 'Collapse';
	@override String get declineCall => 'Decline';
	@override String get e2eeRecoveryKeyTitle => 'Recovery Key';
	@override String get e2eeUseRecoveryKey => 'Generate recovery key (backup credential if you forget your passphrase)';
	@override String get e2eeRecoveryKeySaveNote => 'Save this recovery key now (take a screenshot or store it in a password manager). If you forget your passphrase, it is the only credential that can decrypt your backup; once lost, the backup cannot be recovered.';
	@override String e2eeRecoveryKeyCopiedAutoClear({required Object seconds}) => 'Recovery key copied. The clipboard will be cleared in ${seconds} seconds — save it now.';
	@override String get e2eeErrAttachmentSeal => 'Failed to seal the encrypted attachment; the file was not uploaded. Please try again later';
	@override String get e2eeErrForwardPlaintextTarget => 'The target chat is not end-to-end encrypted, so the encrypted attachment cannot be forwarded';
	@override String get e2eeErrForwardUndecryptable => 'The original encrypted attachment cannot be decrypted on this device; forwarding failed';
	@override String get e2eeRetryFailedMessages => 'Retry messages that failed to decrypt';
	@override String e2eeRetryFailedDone({required Object count}) => 'Retried ${count} messages that failed to decrypt';
	@override String get e2eeRetryFailedNone => 'No failed messages to retry';
	@override String get e2eeModeStandard => 'Standard mode';
	@override String get e2eeModeCompliance => 'Compliance encryption';
	@override String get e2eeModeStrict => 'End-to-end encryption';
	@override String get enterAmount => 'Please enter an amount';
	@override String get expandFull => 'Expand';
	@override String get justNow => 'Just now';
	@override String get minutesAgo => 'minutes ago';
	@override String get hoursAgo => 'hours ago';
	@override String get me => 'Me';
	@override String get minimize => 'Minimize';
	@override String get momentsHasFailedUploads => 'Some media failed to upload. Retry or remove them before posting.';
	@override String get noHistory => 'No history yet';
	@override String get noNewRegisteredUsersTitle => 'No newly registered users';
	@override String get payReceiveSuccess => 'Payment received!';
	@override String get purchaseConfirming => 'Payment is being confirmed. Check your order status shortly.';
	@override String get reconnecting => 'Poor connection, reconnecting…';
	@override String get redPacketBrand => 'IMBoy Red Packet';
	@override String get redPacketDialogTitle => 'A red packet for you';
	@override String get redPacketDialogSubtitle => 'Wishing you good fortune and prosperity';
	@override String get redPacketTotalAmount => 'Total Amount';
	@override String get redPacketSingleAmount => 'Amount per Red Packet';
	@override String get redPacketCount => 'Number of Red Packets';
	@override String get redPacketCountUnit => 'packets';
	@override String get redPacketCountEmpty => 'Please enter the number of red packets';
	@override String get redPacketCountMin => 'The number of red packets must be at least 1';
	@override String get redPacketAmountTooSmall => 'Total amount must be at least ¥0.01 per red packet';
	@override String get redPacketGreetingLabel => 'Message / Greeting';
	@override String get redPacketCurrentLucky => 'Current mode: Lucky Red Packet';
	@override String get redPacketCurrentNormal => 'Current mode: Normal Red Packet';
	@override String get redPacketSwitchToLucky => 'Switch to Lucky Red Packet';
	@override String get redPacketSwitchToNormal => 'Switch to Normal Red Packet';
	@override String get redPacketStuffLucky => 'Send Lucky Red Packet';
	@override String get redPacketStuffNormal => 'Send Normal Red Packet';
	@override String redPacketReceiverLabel({required Object uid}) => 'User: ${uid}';
	@override String get redPacketView => 'View Red Packet';
	@override String get redPacketFetchError => 'Error loading red packet details';
	@override String get redPacketFetchFailed => 'Failed to load red packet details';
	@override String get redPacketNotFound => 'Red packet not found or has been deleted';
	@override String get switchCamera => 'Switch Camera';
	@override String get timeNowShort => 'now';
	@override String timeMinutesShort({required Object count}) => '${count}m';
	@override String timeHoursShort({required Object count}) => '${count}h';
	@override String timeDaysShort({required Object count}) => '${count}d';
	@override String get transferAccepted => 'Received';
	@override String get transferAmountLabel => 'Transfer Amount';
	@override String get transferConfirm => 'Confirm Transfer';
	@override String get transferDefaultRemark => 'Transfer to a friend';
	@override String get transferMinAmountError => 'The minimum transfer amount is ¥0.01';
	@override String get transferPending => 'Waiting for the recipient to confirm';
	@override String get transferReceiving => 'Receiving...';
	@override String get transferRefunded => 'Returned';
	@override String get transferRemarkLabel => 'Transfer Note';
	@override String get transferTapToReceive => 'Tap to receive';
	@override String uploadPartialFailed({required Object count}) => '${count} items failed to upload';
	@override String get voiceSttConverting => 'Transcribing...';
	@override String get voiceSttNotConfigured => 'Voice-to-text is not configured yet';
	@override String get voiceSttPreviewTitle => 'Voice-to-Text Preview';
	@override String get collectedVideoFormatIncorrectCannotFindVideoUri => 'Unsupported video format, the video could not be found';
	@override String get retry => 'Retry';
	@override String get retrying => 'Retrying…';
	@override String get denylistResultUnknown => 'The result is unknown. Check the blocklist before trying again.';
	@override String get denylistLocalNotSynced => 'The server processed the request, but local state is not synced.';
	@override String get friendConfirmResultUnknown => 'Friend confirmation result is unknown. Check the friendship before trying again.';
	@override String get legacyUploadRecoveryTitle => 'Attachment recovery';
	@override String get legacyUploadRecoveryBody => 'The original upload record is kept. Check chat history first; if the original message was not sent, select a file to send as a new message.';
	@override String get legacyUploadSelectOriginal => 'Select file and send new message';
	@override String get legacyUploadOutboxCheck => 'The message may already be queued. Check the chat history before sending again.';
	@override String get legacyUploadRecoveryMismatch => 'The selected file does not match or recovery is unavailable.';
	@override String get legacyUploadRecoveryContinues => 'Attachment recovered; continuing the original message.';
	@override String get legacyUploadReturnToOriginalPage => 'The upload is incomplete. Return to the original screen, select the file again and submit; the old record is kept.';
	@override String get f2fLocationRequired => 'Enable location permission and services, then try again with nearby friends.';
	@override String get f2fMemberHint => 'Tap a friend’s avatar to view their profile and add them.';
	@override String get pleaseSelectLocation => 'Please select a location';
	@override String get myLocation => 'My location';
	@override String get searchConversations => 'Conversations';
	@override String get webpageLoadProblem => 'There was a problem loading page content. Please retry.';
	@override String get webReadOnlySettingsHint => 'Read only on the web. Make changes in the app.';
	@override String get legacyUploadCheckLocal => 'Check local send status';
	@override String get textTooLarge => 'Text exceeds 64 KiB. Edit it and try again.';
	@override String get e2eeBackupDeviceKeySyncPending => 'Note: device identity sync is not finished yet, so this device may temporarily be unable to decrypt new messages; signing in again completes the sync automatically';
	@override String get e2eeBackupSetupBlockedToast => 'Complete key backup setup first';
	@override String get e2eeBackupSetupBody => 'Set a recovery passphrase and upload a cloud backup so encrypted chat history can be restored on a new device or after reinstalling; without a backup, past messages cannot be decrypted on a new device.';
	@override String get e2eeBackupSetupBusyHint => 'Encrypting on this device and uploading to the cloud; on a weak network you can tap “Later” below to skip for now';
	@override String get e2eeBackupSetupLater => 'Later (you will be reminded again at next launch)';
	@override String get e2eeBackupSetupLaterConfirmBody => 'If you skip setup, these encrypted chats cannot be decrypted or recovered after switching devices or reinstalling. You will be reminded again at next launch.';
	@override String get e2eeBackupSetupLaterConfirmLeave => 'Skip for now';
	@override String get e2eeBackupSetupLaterConfirmStay => 'Continue setup';
	@override String get e2eeBackupSetupLaterConfirmTitle => 'Skip backup setup?';
	@override String get e2eeBackupSetupPostponedToast => 'Postponed; you will be reminded again at next launch';
	@override String get e2eeBackupSetupPwdHint => 'Choose your own recovery passphrase, or tap below to generate a random recovery key';
	@override String get e2eeBackupSetupPwdTooShort => 'Passphrase must be at least 8 characters';
	@override String get e2eeBackupSetupSavedNote => 'The recovery passphrase is stored in this device\'s secure storage; it will be reused automatically to re-upload the backup whenever keys change, without asking again.';
	@override String get e2eeBackupSetupSubmit => 'Finish and upload cloud backup';
	@override String get e2eeBackupSetupTimeoutToast => 'Upload timed out. Check the network and try again, or set up later';
	@override String get e2eeBackupSetupTitle => 'Protect your encrypted history';
	@override String get e2eeBackupSetupUploading => 'Uploading…';
	@override String get e2eeBackupSetupWeakHint => 'This passphrase is short; 12 characters or more is recommended, or use a random key via “Generate recovery key” below';
	@override String get attachmentRecoveryUnavailable => 'The original attachment could not be recovered. The task was kept.';
	@override String get attachmentRecoveryContinue => 'Recover selected attachment';
	@override String get attachmentRecoveryCheckSubmission => 'Check the original page to confirm whether your changes were submitted.';
	@override String get attachmentRecoveryReselect => 'Select the file again on the original page to start a new upload.';
}

// Path: complaint
class _Translations$complaint$en_US extends Translations$complaint$zh_CN {
	_Translations$complaint$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get complaint => 'Complaint';
	@override String get e2eeConsentTitle => 'Submit encrypted evidence';
	@override String get e2eeConsentBody => 'This message is end-to-end encrypted and the server cannot see its content. Submitting an excerpt will disclose the selected plaintext to moderators for review. Do you consent?';
	@override String get e2eeConsentSubmit => 'Consent & submit evidence';
	@override String get e2eeConsentDecline => 'Report only (no content)';
}

// Path: complaintReason
class _Translations$complaintReason$en_US extends Translations$complaintReason$zh_CN {
	_Translations$complaintReason$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get spam => 'Spam';
	@override String get harassment => 'Harassment';
	@override String get inappropriate => 'Inappropriate content';
	@override String get other => 'Other';
}

// Path: contact
class _Translations$contact$en_US extends Translations$contact$zh_CN {
	_Translations$contact$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get blocked => 'Blocked';
	@override String get applyChanges => 'Please restart the app to apply the changes.';
	@override String get inputNewTag => 'Enter new tag...';
	@override String get denylist => 'Blocklist';
	@override String get denylistEmpty => 'Blocklist is empty';
	@override String get favoriteGroupTagsEtc => 'Favorite names, group names, tags, etc.';
	@override String get newFriend => 'New friends';
	@override String get recommendToFriend => 'Recommend to friends';
	@override String get remark => 'Remark';
	@override String get remarksTags => 'Remarks and tags';
	@override String get selectAGroup => 'Select a group';
	@override String get selectFriends => 'Select friends';
	@override String get tags => 'Tags';
	@override String get suggestedTags => 'Suggested Tags';
	@override String get pleaseEnterRemark => 'Please enter remark';
	@override String get enterRemark => 'Enter remark name';
	@override String get pleaseEnterTags => 'Please enter tags';
	@override String get momentsVisibilityFriends => 'Friends Only';
	@override String tagLengthExceeded({required Object param}) => 'Tag length cannot exceed ${param} characters';
	@override String maxTagsExceeded({required Object param}) => 'Maximum ${param} tags allowed';
	@override String selectedTags({required Object param, required Object max}) => 'Selected tags (${param}/${max})';
	@override String get friendRequestSent => 'Sent';
	@override String get channelMaxTagsCount => 'Maximum 8 tags allowed';
	@override String get tagInputHint => 'Enter tag...';
}

// Path: customerService
class _Translations$customerService$en_US extends Translations$customerService$zh_CN {
	_Translations$customerService$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get entryTitle => 'Support Workspace';
	@override String get entrySubtitle => 'Claim and handle queued customer conversations';
	@override String get title => 'Support Workspace';
	@override String get tabQueued => 'Queued';
	@override String get tabActive => 'Active';
	@override String get tabClosed => 'Closed';
	@override String get countUnavailable => '--';
	@override String get orgSelectorLabel => 'Organization';
	@override String get noSeatTitle => 'No eligible seat available';
	@override String get noSeatHint => 'You have no enabled customer-service seat. Contact your organization administrator';
	@override String get waitingJustNow => 'just now';
	@override String waitingMinutes({required Object n}) => '${n} min';
	@override String waitingHoursMinutes({required Object h, required Object m}) => '${h} h ${m} min';
	@override String waitingDaysHours({required Object d, required Object h}) => '${d} d ${h} h';
	@override String get sourceWidget => 'Web';
	@override String get sourceLabel => 'Source';
	@override String get queuedEmptyTitle => 'No queued conversations';
	@override String get queuedEmptyHint => 'Pull to refresh — new conversations will appear here';
	@override String get loadingMore => 'Loading more…';
	@override String get loadMoreFailed => 'Failed to load more, scroll up to retry';
	@override String get noMore => 'No more conversations';
	@override String get claimAction => 'Claim';
	@override String get claimSuccess => 'Claimed';
	@override String get claimConflict => 'This conversation was claimed by another seat or its state changed. The queue has been refreshed';
	@override String get claimOffboardingRequired => 'Offboarding handover in progress; claiming is unavailable';
	@override String get claimForbidden => 'Seat is suspended; claiming is unavailable';
	@override String get claimFailed => 'Claim failed, please try again later';
	@override String get seatAtCapacity => 'Seat concurrency is full (active sessions reached the limit). Close an active session or ask an admin to raise the limit';
	@override String get activeEmptyTitle => 'No active conversations';
	@override String get activeEmptyHint => 'Claim a conversation from the queue and it will appear here';
	@override String get closedEmptyTitle => 'No closed conversations';
	@override String get closedEmptyHint => 'Closed conversations will be archived here';
	@override String get loadFailedTitle => 'Failed to load';
	@override String get offlineHint => 'Network unavailable, please check your connection and retry';
	@override String get seatSuspendedNotice => 'Seat suspended; the queue is read-only';
	@override String get sessionTitle => 'Support Conversation';
	@override String get channelUnavailable => 'Message channel unavailable — waiting for session binding';
	@override String get visitorLabel => 'Customer';
	@override String get seatLabel => 'Seat';
	@override String get inputHint => 'Type a reply…';
	@override String get attachAction => 'Attach';
	@override String get attachUploaded => 'Attachment uploaded';
	@override String get attachPreviewTitle => 'Attachment preview (enterprise secure channel)';
	@override String get attachUnnamedFile => 'Attachment';
	@override String attachStatusUnavailable({required Object size}) => 'Unavailable · ${size}';
	@override String get attachUnsupportedType => 'Unsupported file type. Please choose another';
	@override String get attachBinaryNoPreview => 'Binary content, preview unavailable';
	@override String get transferAction => 'Transfer';
	@override String get transferTitle => 'Transfer to a seat in this organization';
	@override String get transferEmpty => 'No eligible customer-service seats in this organization';
	@override String get targetAvailable => 'Available';
	@override String get targetBusy => 'Busy';
	@override String get transferConfirmTitle => 'Confirm transfer';
	@override String transferConfirmBody({required Object name}) => 'Transfer this conversation to ${name}? You will no longer handle it.';
	@override String get transferSuccess => 'Transferred';
	@override String get transferConflict => 'Conversation state changed. Refresh, review, and confirm again.';
	@override String get transferFailed => 'Transfer failed, please try again later';
	@override String get closeAction => 'Close conversation';
	@override String get closeTitle => 'Confirm close';
	@override String get closeBody => 'After closing, the customer will be asked to rate; the conversation becomes read-only.';
	@override String get closeReasonLabel => 'Reason (optional)';
	@override String closeReasonTooLong({required Object max}) => 'Reason must be at most ${max} characters';
	@override String get closeSuccess => 'Conversation closed';
	@override String get closeConflict => 'Conversation state changed. Refresh, review, and confirm again.';
	@override String get closeFailed => 'Close failed, please try again later';
	@override String get waitingRatingTitle => 'Closed — waiting for the customer to rate';
	@override String get ratedTitle => 'The customer has rated this conversation';
	@override String ratingScoreLabel({required Object score}) => 'Customer rating: ${score} stars';
	@override String get readOnlySuspended => 'Seat suspended; the channel is read-only and background sync has stopped';
	@override String get offboardingRequired => 'Offboarding handover in progress; handling has been handed over and this conversation is read-only';
	@override String get closedReadonly => 'Conversation closed; content is view-only';
	@override String get ratedReadonly => 'Conversation rated and finished; content is view-only';
	@override String get sendFailed => 'Send failed. Please try again later';
	@override String get sendConflict => 'The session state has changed; the latest state has been refreshed for you';
	@override String get attachUploadFailed => 'Attachment upload failed. Please retry';
	@override String get transferredAway => 'This conversation has been transferred to another agent and is read-only for you';
	@override String get presenceMenuLabel => 'Seat status';
	@override String get presenceUnavailable => 'Status unavailable';
	@override String get seatDisabledNotice => 'Seat disabled';
	@override String get presenceStatusOnline => 'Online';
	@override String get presenceStatusAway => 'Away';
	@override String get presenceStatusBusy => 'Busy';
	@override String get presenceStatusOffline => 'Offline';
	@override String get presenceAwayAction => 'Set away';
	@override String get presenceResumeAction => 'Resume auto';
	@override String presenceCapacityLabel({required Object active, required Object max}) => '${active}/${max} sessions';
	@override String unreadBadgeLabel({required Object n}) => '${n} unread';
	@override late final _Translations$customerService$governance$en_US governance = _Translations$customerService$governance$en_US._(_root);
	@override String get actionDraftWarning => 'There is an unsent draft. Confirming this action will not send it.';
	@override String get actionSendingWarning => 'A message is being sent. Wait for completion and review before confirming.';
	@override String get actionUploadingWarning => 'An attachment is uploading. Wait for completion and review before confirming.';
	@override String get actionUnconfirmedWarning => 'A message remains unconfirmed. Review its outcome before submitting a session action.';
	@override String get ratingUnknownTitle => 'Rating status unknown';
	@override String ratingTimeLabel({required Object time}) => 'Rated at: ${time}';
	@override String get attachSave => 'Save file';
	@override String get attachSaved => 'File saved';
	@override String get attachSaveFailed => 'Save failed. You can retry.';
	@override String get attachPreparing => 'Preparing attachment';
	@override String get attachPresigning => 'Requesting upload permission';
	@override String attachUploading({required Object sent, required Object total}) => 'Uploading bytes: ${sent} / ${total}';
	@override String get attachConfirming => 'Confirming uploaded file';
	@override String get attachCancelled => 'Attachment cancelled before upload';
	@override String get attachUnknown => 'The upload outcome is not fully confirmed. No automatic retry or message was sent.';
	@override String get attachRetry => 'Retry attachment upload';
	@override String get attachCancel => 'Stop subsequent upload steps';
	@override String get attachTooLarge => 'Attachment must be nonempty and at most 25 MiB.';
	@override String get attachPreviewTruncated => 'Only part of the text is shown. Saving keeps the complete file.';
	@override String get attachUploadedNotSent => 'The file is uploaded, but message delivery is not confirmed. Check the send outcome rather than uploading again.';
	@override String get attachUploadStopped => 'Upload did not complete. Further steps are stopped. Check permissions and session state before choosing a file again.';
	@override String get newMessagesJump => 'New messages · Jump to latest';
}

// Path: discovery
class _Translations$discovery$en_US extends Translations$discovery$zh_CN {
	_Translations$discovery$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get findNearbyPeople => 'Find nearby people';
	@override String get moment => 'Moments';
	@override String get nearbyPeopleExplain => 'Nearby users can view your profile and send you messages. This may help you find new friends, but may also attract unwanted attention. You can stop sharing at any time.\nYour phone number stays hidden.';
	@override String get peopleNearby => 'Nearby people';
	@override String get scanResult => 'Scan result';
	@override String get myChannels => 'My Channels';
	@override String get otherUsersCanFindMe => 'Other users can find me through search';
	@override String get momentsDenyUidsLabel => 'Hidden from these UIDs (comma-separated)';
	@override String get moments => 'Moments';
	@override String get momentsWriteComment => 'Write a comment...';
	@override String get momentsVisibility => 'Visibility';
	@override String get momentsVisibilityPublic => 'Public';
	@override String get momentsVisibilityPartial => 'Partial';
	@override String get momentsVisibilityExclude => 'Exclude';
	@override String get momentsDraftRestored => 'Restored your last unsent draft';
	@override String get momentsFeedStale => 'Network error — showing cached content';
	@override String get momentActionLike => 'Like';
	@override String get momentActionCancelLike => 'Unlike';
	@override String get momentActionComment => 'Comment';
	@override String get momentActionDelete => 'Delete';
	@override String get momentActionReport => 'Report';
	@override String get momentActionCancel => 'Cancel';
	@override String momentLikedBy({required Object names}) => '${names} liked this';
	@override String momentAndOthersLiked({required Object names, required Object count}) => '${names} and ${count} others liked this';
	@override String get momentContentPlaceholder => 'What\'s on your mind...';
	@override String get momentShowFull => 'Show full';
	@override String get momentCollapse => 'Collapse';
	@override String get momentsDraftKeepTitle => 'Keep draft?';
	@override String get momentsDraftKeepMessage => 'You can continue editing next time';
	@override String get momentsDraftDiscard => 'Discard';
	@override String get momentsDraftKeep => 'Keep';
	@override String get openChannel => 'Open Channel';
	@override String get paidChannelLocked => 'Paid Channel Content Locked';
	@override String get webQRScanned => 'Scanned';
	@override String get momentLocation => 'Location';
	@override String get momentLocationNone => 'Do not show location';
	@override String get momentAtWho => 'Remind who';
	@override String momentAtReminded({required Object name}) => 'Reminded ${name}';
	@override String momentAtRemindedMore({required Object name, required Object count}) => 'Reminded ${name} and ${count} others';
	@override String momentAtCount({required Object count}) => '${count} people';
	@override String get momentActionMore => 'More';
	@override String momentLikesCountOnly({required Object count}) => '${count} people liked this';
}

// Path: enterpriseAnnouncements
class _Translations$enterpriseAnnouncements$en_US extends Translations$enterpriseAnnouncements$zh_CN {
	_Translations$enterpriseAnnouncements$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Company announcements';
	@override String get nextPage => 'Next page';
}

// Path: enterpriseApp
class _Translations$enterpriseApp$en_US extends Translations$enterpriseApp$zh_CN {
	_Translations$enterpriseApp$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enterprise app';
	@override String get badgeAppDelegated => 'Via application';
	@override String get badgeHumanDelegated => 'Human via app';
	@override String get badgeSystemSent => 'System notice';
	@override String get originTitle => 'Message origin';
	@override String get originSenderApplication => 'Sent by the application (Application)';
	@override String get originSenderHuman => 'Sent on behalf of a human (Human sender)';
	@override String get originSenderSystem => 'Sent by the system (System)';
	@override String originApplicationId({required Object id}) => 'Source application ${id}';
	@override String originSystemId({required Object id}) => 'Source system ${id}';
	@override String get originHosted => 'Enterprise-hosted (not a personal chat)';
	@override String get originLabelSender => 'Sender origin';
	@override String get originLabelEncryption => 'Encryption';
	@override String get originNonE2ee => 'Not end-to-end encrypted';
	@override String get originE2ee => 'End-to-end encrypted (human direct)';
	@override String get originMismatchTitle => 'Inconsistent origin';
	@override String get originMismatchHint => 'This message carries both an enterprise application origin and an end-to-end encrypted payload. It is shown as a non-encrypted enterprise-hosted message, not as a human direct encrypted message.';
	@override String get originUnrecognized => 'Origin marker not recognized; shown as unencrypted';
	@override String get actionDetails => 'Details';
	@override String get cardLinkBadge => 'Link card';
	@override String get cardLinkOpen => 'Open link';
	@override String get cardActionBadge => 'Business action card';
	@override String get cardActionOpen => 'Run action';
	@override String get cardActionUnavailable => 'No runnable action yet';
	@override String get cardPayloadInvalid => 'Card content unavailable';
	@override String get groupTitle => 'Enterprise group';
	@override String get groupArchivedBadge => 'Archived';
	@override String get groupActionArchive => 'Archive';
	@override String get groupArchiveTitle => 'Archive enterprise group';
	@override String get groupArchiveHint => 'Archiving is one-way: the group becomes invisible to all enterprise endpoints and cannot be restored.';
	@override String get groupActionRename => 'Rename group';
	@override String get groupRenameHint => 'New group name';
	@override String get groupMembersTitle => 'Members and roles';
	@override String get groupRoleMember => 'Member';
	@override String get groupRoleGuest => 'Guest';
	@override String get groupRoleAdmin => 'Administrator';
	@override String get groupRoleOwner => 'Owner';
	@override String get groupRoleViceOwner => 'Vice owner';
	@override String get groupRoleOwnerLocked => 'The owner role cannot be changed or assigned by an application';
	@override String get groupOverLimit => 'Member count exceeds the page limit; loading stopped';
	@override String get groupEmpty => 'No enterprise groups';
	@override String get directoryTitle => 'Member search';
	@override String get directoryHint => 'Search by name or staff ID';
	@override String get directoryEmpty => 'No matching members';
	@override String get directoryBounded => 'Bounded directory: paged only, no bulk export';
	@override String get directoryLoadMore => 'Load more';
	@override String get directoryEnd => 'End of list';
	@override String get retentionTitle => 'Attachment retention';
	@override String retentionUntil({required Object time}) => 'Retained until ${time}';
	@override String get holdNone => 'Not on hold';
	@override String get holdHeld => 'On hold';
	@override String holdReason({required Object reason}) => 'Hold reason: ${reason}';
	@override String get purgeLive => 'Not purged';
	@override String get purgePurged => 'Purged';
	@override String get retentionNoDelete => 'Governance records cannot be deleted';
	@override String get retentionExtendOnly => 'Retention can only be extended, never shortened';
	@override String get purgeBlockedHold => 'A hold is active; purge is blocked';
	@override String get purgeBlockedRetention => 'Retention has not elapsed; purge is blocked';
	@override String get purgeBlockedPurged => 'Already purged; cannot be reverted';
	@override String get actionRetry => 'Retry';
	@override String get actionSignIn => 'Sign in again';
	@override String get error400Title => 'Request rejected';
	@override String get error400Hint => 'The submitted content is not acceptable. Please review and retry.';
	@override String get error401Title => 'Sign-in expired';
	@override String get error401Hint => 'Please sign in again and retry.';
	@override String get error403Title => 'Application disabled';
	@override String get error403Hint => 'This application or its organization is disabled. Contact your enterprise administrator.';
	@override String get error403ScopeTitle => 'Insufficient scope';
	@override String get error403ScopeHint => 'The current credential has not been granted the scope this operation requires.';
	@override String get error403BoundaryTitle => 'Outside enterprise boundary';
	@override String get error403BoundaryHint => 'This resource does not belong to the enterprise or workspace of the current application.';
	@override String get error404Title => 'Resource not found';
	@override String get error404Hint => 'The resource does not exist, or is outside your accessible enterprise scope.';
	@override String get error409Title => 'Operation conflict';
	@override String get error409Hint => 'Duplicate submission or the state has changed. Refresh and retry.';
	@override String get error422IdentityTitle => 'Identity not mapped';
	@override String get error422IdentityHint => 'This member has no bound enterprise external identity yet. Bind it first.';
	@override String get error429Title => 'Too many requests';
	@override String get error429Hint => 'Enterprise rate limit reached. Please try again later.';
	@override String get error500Title => 'Internal error';
	@override String get error500Hint => 'The service is temporarily unavailable. Please retry later.';
	@override String get error503Title => 'Service unavailable';
	@override String get error503Hint => 'The enterprise security gate is closed. Please try again later.';
	@override String get errorUnboundTitle => 'This build has no enterprise channel bound';
	@override String get errorUnboundHint => 'Enterprise governance endpoints require a system-level Root credential, which is never embedded in the client. Ask your deployment owner to bind a channel.';
	@override String get errorNetworkTitle => 'Network unavailable';
	@override String get errorNetworkHint => 'Check your connection and retry.';
	@override String get errorUnknownTitle => 'Unrecognized result';
	@override String get errorUnknownHint => 'The service returned an unrecognized result. Please retry later.';
}

// Path: enterpriseOa
class _Translations$enterpriseOa$en_US extends Translations$enterpriseOa$zh_CN {
	_Translations$enterpriseOa$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'OA';
	@override String get statusLoading => 'Connecting to enterprise workspace…';
	@override String get statusErrorTitle => 'Unable to load OA';
	@override String get statusErrorHint => 'Network issue or service temporarily unavailable. Please try again later.';
	@override String get statusExpiredTitle => 'Sign-in expired';
	@override String get statusExpiredHint => 'The OA single sign-on code has expired or was already used. Please sign in again.';
	@override String get statusLoggedOutTitle => 'Signed out of OA';
	@override String get statusLoggedOutHint => 'The OA session has ended. Single sign-on is required to continue.';
	@override String get statusMismatchTitle => 'Blocked navigation away from OA';
	@override String get statusMismatchHint => 'An unauthorized address was detected. Loading was stopped to protect your account.';
	@override String statusMismatchBlockedHost({required Object host}) => 'Blocked: ${host}';
	@override String get statusOa401Title => 'OA session unauthorized';
	@override String get statusOa401Hint => 'The OA service returned unauthorized. Please sign in again.';
	@override String get actionRetry => 'Retry';
	@override String get actionRestartSso => 'Sign in again';
	@override String get webviewSlotHint => 'OA page container (integration in W3)';
	@override String get badgeDelegated => 'Via OA';
	@override String get markerNoE2ee => 'Enterprise-hosted · not end-to-end encrypted';
	@override String senderVia({required Object origin}) => 'sent via ${origin}';
	@override String get ssoIssuing => 'Requesting single sign-on code…';
	@override String ssoCountdown({required Object seconds}) => 'Code valid for ${seconds} seconds. Please sign in soon.';
	@override String get workbenchTitle => 'Workbench';
	@override String get apps => 'Apps';
	@override String get inboundTitle => 'OA identity login';
	@override String get startInbound => 'Verify identity with OA';
	@override String get accountChoice => 'Link an existing IMBoy account or explicitly create a new account.';
	@override String get confirmLink => 'Confirm linking this account';
	@override String get useExistingAccount => 'Sign in to an existing IMBoy account';
	@override String get confirmCreate => 'Confirm creating a new IMBoy account';
	@override String get ssoInboundTitle => 'Third-party account sign-in';
	@override String get ssoStartInbound => 'Sign in with your enterprise account';
}

// Path: error
class _Translations$error$en_US extends Translations$error$zh_CN {
	_Translations$error$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get restartRequired => 'Restart Required';
	@override String get pleaseCheckNetwork => 'Please check your network settings.';
	@override String get networkTroubleshootingStep1 => '1. Open phone \'Settings\' and keep \'Wi-Fi\' switch on.';
	@override String get networkTroubleshootingStep2 => '2. Open phone \'Settings\' - \'General\' - \'Cellular Data\' and keep \'Cellular Data\' switch on.';
	@override String get networkTroubleshootingStep3 => '3. If still unable to connect to network, please check if the \'Wi-Fi\' connected by phone has access to Internet or contact network operator.';
	@override String get suggestCheckNetwork => 'Please check your network settings.';
	@override String get e2eeErrTimeout => 'Encryption timed out, please check your connection and retry';
	@override String get e2eeErrNetwork => 'Network error, encryption failed, message not sent';
	@override String get e2eeErrPolicyNotReady => 'End-to-end encryption policy is not ready yet, please try again later';
	@override String get liveRoomTitleRequired => 'Title cannot be empty';
}

// Path: group
class _Translations$group$en_US extends Translations$group$zh_CN {
	_Translations$group$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get enterSameGroup => 'Join the same group chat with friends nearby';
	@override String get enterTheGroup => 'Enter this group';
	@override String get groupAlias => 'My nickname in this group';
	@override String get groupAlbum => 'Group Album';
	@override String get groupDissolve => 'Dissolve group';
	@override String get groupLeave => 'Leave group';
	@override String get groupMembers => 'Group members';
	@override String get groupName => 'Group chat name';
	@override String get mutualGroupsWithHer => 'Groups in common';
	@override String get groupOwner => 'Owner';
	@override String get groupAdmin => 'Admin';
	@override String get groupGuest => 'Guest';
	@override String get groupInfo => 'Group Info';
	@override String get groupMemberRoleLabel => 'Member';
	@override String noMemberWithRole({required Object roleName}) => 'No ${roleName} yet';
	@override String get moreActions => 'More Actions';
	@override String get touchContactAddMember => 'Tap contacts to add group members';
	@override String get groupCreated => 'Group created';
	@override String get groupCreatedSuccess => 'Group created successfully! Invite members or enter the group now';
	@override String get enterGroupChat => 'Enter Group';
	@override String get perfectionGroupInfo => 'Complete Group Info';
	@override String get setAdmin => 'Set as Admin';
	@override String get selectGroup => 'Select group chat';
	@override String get sureToDissolveGroup => 'Are you sure you want to dissolve this group?';
	@override String get sureToLeaveGroup => 'Are you sure you want to leave this group?';
	@override String get groupAlbumNameHint => 'Enter album name';
	@override String get groupAlbumRenameTitle => 'Rename Album';
	@override String get groupAlbumRenamed => 'Album name updated';
	@override String get groupAlbumUnnamed => 'Unnamed album';
	@override String groupAlbumPhotoCount({required Object count}) => '${count} photos';
	@override String get groupAlbumPhotoIdMissing => 'Photo ID missing, cannot view details';
	@override String get groupAlbumPhotoListTitle => 'Album Photos';
	@override String groupAlbumPhotoSelectedCount({required Object count}) => '${count} selected';
	@override String get groupAlbumPhotoEmpty => 'No photos yet';
	@override String get groupAlbumPhotoUrlMissing => 'Photo URL missing, cannot open';
	@override String get groupAlbumPhotoUrlInvalid => 'Invalid photo URL';
	@override String get groupAlbumPhotoDetailTitle => 'Photo Details';
	@override String get groupAlbumPhotoSetCover => 'Set as cover';
	@override String get groupAlbumPhotoPrev => 'Previous';
	@override String get groupAlbumPhotoLikeCount => 'Likes';
	@override String get groupAlbumPhotoCommentCount => 'Comments';
	@override String get groupAlbumPhotoMyLike => 'My like';
	@override String get groupAlbumPhotoIdLabel => 'Photo ID';
	@override String get e2eeKeyManagement => 'E2EE Key Management';
	@override String get e2eeKeyManagementSubtitle => 'Backup, restore and manage end-to-end encryption keys';
	@override String get e2eeTitle => 'End-to-End Encryption';
	@override String get e2eeEnableConfirm => 'Once enabled, group messages will be end-to-end encrypted and only readable on members\' devices. This cannot be undone. Enable?';
	@override String get transferAndLeave => 'Transfer and leave';
	@override String get sureToTransferAndLeave => 'You will transfer ownership and leave this group. Continue?';
	@override String get transferredButLeaveFailed => 'Ownership transferred, but leaving failed. Please retry leaving.';
	@override String get noEligibleSuccessor => 'No member available to transfer to';
	@override String get searchLoadedMembers => 'Search loaded members only';
}

// Path: groupCategory
class _Translations$groupCategory$en_US extends Translations$groupCategory$zh_CN {
	_Translations$groupCategory$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Group Categories';
	@override String get createCategory => 'Create Category';
	@override String get categoryName => 'Category Name';
	@override String get noCategory => 'No categories yet';
	@override String get deleteCategory => 'Delete Category';
	@override String get deleteCategoryConfirm => 'Are you sure? Groups won\'t be deleted.';
	@override String get categoryDeleted => 'Category deleted';
	@override String get renameCategory => 'Rename Category';
	@override String get categoryRenamed => 'Category renamed';
	@override String get renameFailed => 'Rename failed, please retry';
	@override String get deleteFailed => 'Delete failed, please retry';
	@override String get categoryDetailTip => 'Groups under this category can be managed via "Move to Category" in the group list.';
}

// Path: groupDiscovery
class _Translations$groupDiscovery$en_US extends Translations$groupDiscovery$zh_CN {
	_Translations$groupDiscovery$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Discover Groups';
	@override String get searchHint => 'Search public groups';
	@override String get allCategories => 'All';
	@override String get sortPopular => 'Popular';
	@override String get sortNewest => 'Newest';
	@override String get emptyTitle => 'No public groups yet, come back later';
	@override String get searchEmpty => 'No matching public groups';
}

// Path: groupList
class _Translations$groupList$en_US extends Translations$groupList$zh_CN {
	_Translations$groupList$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get attrAll => 'All';
	@override String get attrOwner => 'Created by me';
	@override String get attrManager => 'I manage';
	@override String get attrJoin => 'I joined';
	@override String get refresh => 'Refresh';
}

// Path: groupSchedule
class _Translations$groupSchedule$en_US extends Translations$groupSchedule$zh_CN {
	_Translations$groupSchedule$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Group Schedule';
	@override String get createSchedule => 'Create Schedule';
	@override String get scheduleTitle => 'Title';
	@override String get selectDate => 'Select Date';
	@override String get selectTime => 'Select Time';
	@override String get location => 'Location';
	@override String get noSchedule => 'No schedules yet';
	@override String get startTime => 'Start Time';
	@override String get endTime => 'End Time';
	@override String get participants => 'Participants';
	@override String get statusCancelled => 'Cancelled';
	@override String get statusInProgress => 'In Progress';
	@override String get statusNotStarted => 'Not Started';
	@override String get statusEnded => 'Ended';
	@override String get cancelSuccess => 'Schedule cancelled';
	@override String get cancelFailed => 'Cancel failed, please try again';
	@override String get confirmAttend => 'Confirm Attendance';
	@override String get declineAttend => 'Decline';
	@override String get cancelSchedule => 'Cancel Schedule';
	@override String get scheduleIdMissing => 'Schedule ID missing, cannot view details';
	@override String get untitledSchedule => 'Untitled schedule';
	@override String get cardViewAndAttend => 'View details and RSVP';
	@override String get cardViewDetail => 'View details';
	@override String get organizer => 'Organizer';
	@override String get participantAttending => 'Joined';
	@override String get participantDeclined => 'Declined';
	@override String get participantPending => 'Pending';
	@override String attendSummary({required Object attending, required Object total}) => '${attending}/${total} joined';
	@override String remindBefore({required Object minutes}) => 'Reminds ${minutes} min before';
	@override String duration({required Object minutes}) => 'About ${minutes} min';
	@override String get hintToday => 'today';
	@override String get hintTomorrow => 'tomorrow';
	@override String startsHint({required Object hint, required Object time}) => 'Starts ${hint} at ${time}';
	@override String get sectionToday => 'Today';
	@override String get sectionThisWeek => 'This Week';
	@override String get sectionLater => 'Later';
	@override String allParticipants({required Object count}) => 'All participants (${count})';
	@override String get collapseParticipants => 'Collapse';
}

// Path: groupTag
class _Translations$groupTag$en_US extends Translations$groupTag$zh_CN {
	_Translations$groupTag$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Group Tags';
	@override String get addTag => 'Add Tag';
	@override String get tagName => 'Tag Name';
	@override String get noTag => 'No tags yet';
	@override String get removeTitle => 'Remove Tag';
	@override String get removeConfirm => 'Remove this tag?';
}

// Path: groupTask
class _Translations$groupTask$en_US extends Translations$groupTask$zh_CN {
	_Translations$groupTask$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'To-dos';
	@override String get createTask => 'Create To-do';
	@override String get editTask => 'Edit To-do';
	@override String get taskTitle => 'To-do Title';
	@override String get taskDescription => 'Description';
	@override String get deadline => 'Deadline';
	@override String get noDeadline => 'No deadline';
	@override String get noTask => 'No to-dos yet';
	@override String get all => 'All';
	@override String get pending => 'Pending';
	@override String get completed => 'Completed';
	@override String get taskSubmitted => 'To-do submitted';
	@override String get submitTask => 'Submit To-do';
	@override String get overdue => 'Overdue';
	@override String daysLeft({required Object days}) => '${days} days left';
	@override String hoursLeft({required Object hours}) => '${hours} hours left';
	@override String get dueSoon => 'Due soon';
	@override String get submitFailed => 'Submit failed, please try again';
	@override String get pendingReview => 'Pending Review';
	@override String get taskIdMissing => 'To-do ID missing, cannot view details';
	@override String get taskIdMissingSubmit => 'To-do ID missing, cannot submit';
	@override String publishedAt({required Object time}) => 'Published ${time}';
	@override String completedAt({required Object time}) => 'Completed ${time}';
}

// Path: groupVote
class _Translations$groupVote$en_US extends Translations$groupVote$zh_CN {
	_Translations$groupVote$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Group Votes';
	@override String get createVote => 'Create Vote';
	@override String get voteTitle => 'Vote Title';
	@override String get noVote => 'No votes yet';
	@override String get voteEnded => 'Vote ended';
	@override String totalVotes({required Object count}) => '${count} votes';
	@override String get voteSuccess => 'Voted successfully';
	@override String get cancelVoteSuccess => 'Vote cancelled';
	@override String get eachOptionPerLine => 'One option per line';
	@override String get statusInProgress => 'In Progress';
	@override String get updateVote => 'Update Vote';
	@override String get cancelMyVote => 'Cancel my vote';
	@override String get voteIdMissing => 'Vote ID missing, cannot view details';
	@override String participantCount({required Object count}) => '${count} participants';
	@override String get singleChoice => 'Single choice';
	@override String get multipleChoice => 'Multiple choice';
	@override String get endVote => 'End vote';
	@override String get alreadyVoted => 'Voted';
	@override String selectedCount({required Object count}) => '${count} selected';
	@override String voteCount({required Object count}) => '${count} votes';
}

// Path: main
class _Translations$main$en_US extends Translations$main$zh_CN {
	_Translations$main$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get totalAssets => 'Total Assets';
	@override String get album => 'Photos';
	@override String get appSize => 'App size';
	@override String get arSa => 'Arabic (Saudi Arabia)';
	@override String get audio => 'Audio';
	@override String get barcodeFound => 'QR code detected';
	@override String get botQianFan => 'Qianfan Bot';
	@override String get liveRoomWhipLabel => 'WHIP Stream URL';
	@override String get liveRoomWhepLabel => 'WHEP Stream URL';
	@override String get cache => 'Cache';
	@override String get camera => 'Camera';
	@override String changeParam({required Object param}) => 'Change ${param}';
	@override String get chooseFromAlbum => 'Select from album';
	@override String get clean => 'Clean';
	@override String codeSentToParam({required Object param}) => 'Verification code sent to ${param}';
	@override String get collected => 'Favorited';
	@override String get completed => 'Completed';
	@override String get copied => 'Copied';
	@override String get darkModel => 'Dark mode';
	@override String get deDd => 'German (Germany)';
	@override String get disable => 'Disable';
	@override String get enUs => 'English (US)';
	@override String get enable => 'Enable';
	@override String get expired => 'Expired';
	@override String get e2eeCollectRotating => 'Key rotation in progress, please try again later';
	@override String get e2eeCollectUnsupported => 'Server does not support end-to-end encrypted favorites yet, please upgrade the server';
	@override String get favorites => 'Favorite';
	@override String get female => 'Female';
	@override String get followSystem => 'Follow system';
	@override String get frFr => 'French (France)';
	@override String get from => 'From';
	@override String get good => 'Great';
	@override String get hangup => 'Hang up';
	@override String get iAm => 'I am';
	@override String get itIt => 'Italian (Italy)';
	@override String get jaJp => 'Japanese (Japan)';
	@override String get keepSecret => 'Private';
	@override String get lastActiveTime => 'Last active time';
	@override String get lastSeenHide => 'Hide online status';
	@override String get lastSeenNever => 'Never online';
	@override String lastSeenWeeksAgo({required Object param}) => '${param} weeks ago';
	@override String lastSeenExactTime({required Object param}) => 'Last online ${param}';
	@override String get licenseAgreement => 'Software License and Service Agreement';
	@override String get loudspeaker => 'Speaker';
	@override String get makeYourselfInvisible => 'Make yourself invisible';
	@override String get makeYourselfVisible => 'Make yourself visible';
	@override String get male => 'Male';
	@override String get manage => 'Manage';
	@override String get markStar => 'Favorite';
	@override String get multiSelect => 'Multi-select';
	@override String get myFavorites => 'My favorites';
	@override String get myLive => 'My live';
	@override String get name => 'Name';
	@override String numUnit({required Object param}) => '${param} items';
	@override String get openInBrowser => 'Open in browser';
	@override String get or => 'Or';
	@override String get otherParty => 'Other party';
	@override String get packageSize => 'Package size';
	@override String get peerHasHungUp => 'Other party hung up';
	@override String get play => 'Play';
	@override String pleaseInputParam({required Object param}) => 'Please enter ${param}';
	@override String get pleaseSelect => 'Please select';
	@override String get quote => 'Quote';
	@override String get recentlyUsed => 'Recently used';
	@override String get releaseEnd => 'Release to end';
	@override String get memberDetail => 'Member Details';
	@override String get replied => 'Replied';
	@override String get ringing => 'Ringing...';
	@override String get ruRu => 'Russian (Russia)';
	@override String selectedCount({required Object count}) => 'Selected (${count})';
	@override String get selected => 'Selected';
	@override String get sent => 'Sent';
	@override String get sentByMe => 'Sent by me';
	@override String setParam({required Object param}) => 'Set ${param}';
	@override String get setting => 'Settings';
	@override String get siginQ => 'Already have an account?';
	@override String get source => 'Source';
	@override String get speakingTooShort => 'Speaking time too short';
	@override String get speed => 'Speed';
	@override String get stillNeeded => 'Still need';
	@override String get storageSpace => 'Storage space';
	@override String get text => 'Text';
	@override String get thisWeek => 'This week';
	@override String get titleMine => 'Me';
	@override String get tooBad => 'Too bad';
	@override String get tryAgainQ => 'Want to try again?';
	@override String get type => 'Type';
	@override String get unanswered => 'Unanswered';
	@override String get unnamed => 'Unnamed';
	@override String get usedSpace => 'Used space';
	@override String get you => 'You';
	@override String get zhCn => 'Simplified Chinese';
	@override String get zhHant => 'Traditional Chinese';
	@override String get bound => 'Bound';
	@override String get correct => 'Correct';
	@override String get pendingInput => 'Pending input';
	@override String get lengthCheck => 'Length check';
	@override String get bugReport => 'Bug report';
	@override String get deleting => 'Deleting...';
	@override String get publish => 'Publish';
	@override String get privacyPolicy => 'Privacy Policy';
	@override String get termsOfService => 'Terms of Service';
	@override String get saving => _root.common.loading;
	@override String get systemDefault => 'System Default';
	@override String get gradientBlue => 'Gradient Blue';
	@override String get gradientPurple => 'Gradient Purple';
	@override String get copiedToClipboard => 'Copied to clipboard';
	@override String get destroyTime => 'Destroy Time';
	@override String get previewEffect => 'Preview Effect';
	@override String get thisIsTitleText => 'This is title text';
	@override String get thisIsAuxiliaryText => 'This is auxiliary text';
	@override String get toBeCompleted => 'To be completed';
	@override String get availableCount => 'Available';
	@override String get mostUsed => 'Most Used';
	@override String get school => 'School';
	@override String get hobbiesAndInterests => 'Hobbies & Interests';
	@override String get interests => 'Interests';
	@override String get selectFromAlbum => 'Select from Album';
	@override String get volumeUp => 'Volume Up';
	@override String get volumeDown => 'Volume Down';
	@override String fastRewind({required Object seconds}) => 'Fast Rewind ${seconds}';
	@override String get pleaseTryAgain => 'Please try again';
	@override String get secret => 'Secret';
	@override String get takePhoto => 'Take Photo';
	@override String get deletingInProgressPleaseWait => 'Deleting in progress, please wait...';
	@override String get collecting => 'Collecting...';
	@override String get user => 'User';
	@override String get recommended => 'Recommended';
	@override String get larger => 'Larger';
	@override String get fillIn => 'Fill In';
	@override String get msgProtectedByComplianceKey => 'Message protected by compliance key';
	@override String inviterLabel({required Object uid}) => 'Inviter: ${uid}';
	@override String inviteeLabel({required Object uid}) => 'Invitee: ${uid}';
	@override String get mySentTab => 'Sent';
	@override String get reject => 'Reject';
	@override String get myOrders => 'My Orders';
	@override String get purchaseUnlockHint => 'Purchase to unlock channel history and future updates.';
	@override String get payingDots => 'Paying...';
	@override String get purchaseAndUnlock => 'Purchase & Unlock Now';
	@override String get orderDetail => 'Order Details';
	@override String orderAmountLabel({required Object currency, required Object amount}) => 'Amount: ${currency} ${amount}';
	@override String get e2eeKeyRecoveryTitle => 'End-to-End Encryption Key Management';
	@override String get e2eeRecoveryMethods => 'Key Recovery Methods';
	@override String get e2eeDangerousOps => 'Dangerous Operations';
	@override String get e2eeKeyIdLabel => 'Key ID';
	@override String get e2eeWarnIrreversible => '• This action cannot be undone';
	@override String get e2eeWarnNeedRestoreOrNew => '• Must restore from backup or generate a new key';
	@override String get gotIt => 'Got it';
	@override String get webQRLoggingIn => 'Logging in...';
	@override String get webQRExpired => 'QR code expired';
	@override String get webQRRefresh => 'Refresh QR Code';
	@override String get webSwitchToQR => 'Login with QR code';
	@override String get e2eeErrDefault => 'End-to-end encryption failed, message not sent';
	@override String get e2eeErrPeerDeviceNotReady => 'Some members\' devices haven\'t finished security setup, message not sent; please try again later';
	@override String get e2eeErrComplianceChanged => 'Compliance audit key changed, message not sent. Confirm rotation and retry';
	@override String get e2eeErrComplianceUnavailable => 'Compliance key temporarily unavailable, message not sent, please try again later';
	@override String get e2eeErrComplianceExpired => 'The compliance key has expired, please contact the administrator';
	@override String get complianceKeyRotationConfirmed => 'Compliance key rotation confirmed, you can resend the message';
	@override String get complianceKeyRotationNoPending => 'No pending key change to confirm';
	@override String get e2eeErrDeviceNotReady => 'Your device hasn\'t finished security initialization, please log out and back in then retry';
	@override String get e2eeErrSessionExportFailed => 'Group session key generation failed, please try again later';
	@override String get e2eeErrProtocolMismatch => 'Encryption protocol mismatch, please update the app and retry';
	@override String get e2eeErrPeerSuiteUnsupported => 'The recipient\'s device does not support the required encryption suite; message not sent. Please ask them to update the app and retry';
	@override String get complianceKeyInfoTitle => 'Compliance Audit Key';
	@override String get complianceKeyInfoServerKey => 'Public key from server';
	@override String get complianceKeyInfoLocalPin => 'Local pin (TOFU)';
	@override String get complianceKeyInfoKeyId => 'Key ID';
	@override String get complianceKeyInfoAlgorithm => 'Algorithm';
	@override String get complianceKeyInfoFingerprint => 'Public key fingerprint';
	@override String get complianceKeyInfoFetchedAt => 'Fetched at';
	@override String get complianceKeyInfoPinnedAt => 'Pinned at';
	@override String get complianceKeyInfoPinnedNone => 'Not pinned yet (will be pinned on next fetch)';
	@override String get complianceKeyInfoChangedWarning => 'Warning: the compliance public key from the server does not match the locally pinned value! If this is not an intentional rotation by your administrator, stop sending encrypted messages and contact your administrator.';
	@override String get complianceKeyInfoRefreshFailed => 'Failed to fetch. Check your network and retry';
	@override String get complianceKeyInfoHint => 'The compliance audit key is used for double encryption in compliance_e2ee mode. If the fingerprint above differs from the one published by your administrator, the server may have been compromised.';
	@override String get safetyNumberTitle => 'Safety Number';
	@override String get safetyNumberHint => 'Compare this safety number with your contact in person or over the phone. If they match, your conversation is not being intercepted by a man-in-the-middle. If they do not match, stop the conversation immediately and verify identity through another channel. Verification status is stored locally only.';
	@override String get safetyNumberCopy => 'Copy';
	@override String get safetyNumberCopied => 'Copied';
	@override String get safetyNumberMarkVerified => 'Mark as verified';
	@override String get safetyNumberMarkedVerified => 'Marked as verified';
	@override String get safetyNumberPeerDevice => 'Contact device';
	@override String get safetyNumberNoDevices => 'This contact has not enabled end-to-end encryption yet';
	@override String get safetyNumberVerifyFailed => 'Failed to get safety number, please retry later';
	@override String get safetyNumberReporting => 'Reporting verification result...';
	@override String get safetyNumberReportRejected => 'The server rejected this verification event (signature/expiry mismatch); not marked';
	@override String get safetyNumberReportUnavailable => 'Could not get device info; not reported';
	@override String get safetyNumberVerified => '✓ Verified';
	@override String get safetyNumberNotVerified => 'Not verified';
	@override String safetyNumberDeviceCount({required Object count}) => '${count} device(s)';
	@override String get liveRoomTitleLabel => 'Live Room Title';
	@override String get liveRoomTitleHint => 'Enter live room title';
	@override String channelPriceLabel({required Object currency, required Object amount}) => 'Price: ${currency} ${amount}';
	@override String get lightModel => 'Light mode';
	@override String get complianceKeyNotConfigured => 'No compliance audit key configured for this deployment';
	@override String get mineContent => 'My content';
	@override String get mineCommonEntries => 'Quick access';
	@override String get mineManagementSupport => 'Management & support';
	@override String get mineSettingsSupport => 'Settings & support';
	@override String get mineStorageUsage => 'Manage usage';
}

// Path: mention
class _Translations$mention$en_US extends Translations$mention$zh_CN {
	_Translations$mention$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get mentionAll => 'Everyone';
	@override String get mentionAllHint => 'Notify all group members';
	@override String get noMatchedMember => 'No matching members';
	@override String get title => '@Mentions';
	@override String get noMention => 'No mentions yet';
	@override String get allRead => 'All read';
	@override String get mentionAllDenied => 'Only admins can @everyone';
	@override String get navInfoMissing => 'Message location info missing, unable to navigate';
	@override String get pickButtonTooltip => '@Mention a member';
}

// Path: momentFriendPicker
class _Translations$momentFriendPicker$en_US extends Translations$momentFriendPicker$zh_CN {
	_Translations$momentFriendPicker$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get confirm => 'OK';
	@override String confirmWithCount({required Object count}) => 'OK (${count})';
	@override String selectedCount({required Object count}) => '${count} selected';
	@override String get emptyFriends => 'No friends';
	@override String get tagLoadFailed => 'Failed to load tag';
	@override String get searchHint => 'Search friends';
}

// Path: momentNotify
class _Translations$momentNotify$en_US extends Translations$momentNotify$zh_CN {
	_Translations$momentNotify$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Interactions';
	@override String get emptyTitle => 'No new notifications';
	@override String get emptyHint => 'Likes and comments on your moments will appear here';
	@override String get actionLike => 'liked your moment';
	@override String get actionComment => 'commented on your moment';
	@override String get markAllRead => 'Mark all read';
	@override String get clearAll => 'Clear all';
	@override String get clearConfirmTitle => 'Clear all notifications?';
	@override String get clearConfirmMessage => 'This action cannot be undone';
	@override String get confirm => 'OK';
	@override String get cancel => 'Cancel';
	@override String get delete => 'Delete';
	@override String get loadFailed => 'Load failed, please retry';
}

// Path: organization
class _Translations$organization$en_US extends Translations$organization$zh_CN {
	_Translations$organization$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$organization$common$en_US common = _Translations$organization$common$en_US._(_root);
	@override late final _Translations$organization$home$en_US home = _Translations$organization$home$en_US._(_root);
	@override late final _Translations$organization$detail$en_US detail = _Translations$organization$detail$en_US._(_root);
	@override late final _Translations$organization$members$en_US members = _Translations$organization$members$en_US._(_root);
	@override late final _Translations$organization$invitations$en_US invitations = _Translations$organization$invitations$en_US._(_root);
	@override late final _Translations$organization$departments$en_US departments = _Translations$organization$departments$en_US._(_root);
	@override late final _Translations$organization$picker$en_US picker = _Translations$organization$picker$en_US._(_root);
	@override late final _Translations$organization$inviteColleagues$en_US inviteColleagues = _Translations$organization$inviteColleagues$en_US._(_root);
	@override late final _Translations$organization$inviteQr$en_US inviteQr = _Translations$organization$inviteQr$en_US._(_root);
	@override late final _Translations$organization$directory$en_US directory = _Translations$organization$directory$en_US._(_root);
	@override late final _Translations$organization$memberDetail$en_US memberDetail = _Translations$organization$memberDetail$en_US._(_root);
	@override late final _Translations$organization$manage$en_US manage = _Translations$organization$manage$en_US._(_root);
	@override late final _Translations$organization$contactEntry$en_US contactEntry = _Translations$organization$contactEntry$en_US._(_root);
	@override late final _Translations$organization$hub$en_US hub = _Translations$organization$hub$en_US._(_root);
	@override late final _Translations$organization$wsMembers$en_US wsMembers = _Translations$organization$wsMembers$en_US._(_root);
	@override late final _Translations$organization$tools$en_US tools = _Translations$organization$tools$en_US._(_root);
	@override late final _Translations$organization$chart$en_US chart = _Translations$organization$chart$en_US._(_root);
	@override late final _Translations$organization$experienceUi$en_US experienceUi = _Translations$organization$experienceUi$en_US._(_root);
}

// Path: passport
class _Translations$passport$en_US extends Translations$passport$zh_CN {
	_Translations$passport$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get loginHistoryToggle => 'Show login history';
	@override String get hintEmail => 'Please enter email';
	@override String get hintMobile => 'Please enter mobile number';
	@override String get hintPassword => 'Please enter password';
	@override String get hintVerifyCode => 'Please enter verification code';
	@override String get getVerifyCode => 'Get Code';
	@override String get oneKeyLogin => 'One-tap Login';
	@override String get qrCodeExpired => 'QR code has expired. Please scan again.';
	@override String get qrCodeUsed => 'This QR code has already been used';
	@override String get qrConnecting => 'Connecting...';
	@override String get qrLoginAction => 'Confirm Login';
	@override String get qrLoginCancelled => 'Login cancelled';
	@override String get qrLoginCancelledByMe => 'You cancelled this login';
	@override String get qrLoginConfirming => 'Signing in...';
	@override String get qrLoginLoggedIn => 'Logged in';
	@override String get qrLoginSuccess => 'Login successful';
	@override String get qrWebLoginTitle => 'Web Login Confirmation';
	@override String get qrWebLoginDesc => 'Confirm whether to log in to this account on the web';
	@override String get alipayNotSupportedWeb => 'Alipay login is not supported on web';
	@override String get oneKeyNotSupportedWeb => 'One-tap login is not supported on web';
	@override String get oneKeyInitFailed => 'Failed to initialize one-tap login, please try again later';
	@override String get oneKeyNoSimCard => 'The current network is not supported, or the phone has no SIM card';
	@override String get cannotGetScreenSize => 'Unable to get screen size';
	@override String get oneKeyFailedRetry => 'One-tap login failed, check your network and try again';
}

// Path: splash
class _Translations$splash$en_US extends Translations$splash$zh_CN {
	_Translations$splash$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get slogan => 'Connect Freely, Communicate Anywhere';
}

// Path: talkRecord
class _Translations$talkRecord$en_US extends Translations$talkRecord$zh_CN {
	_Translations$talkRecord$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get entryTitle => 'Face-to-face Notes';
	@override String get entrySubtitlePersonal => 'Recordings and transcripts of in-person conversations';
	@override String get entrySubtitleOrg => 'Team notes for meetings and interviews';
	@override String get listTitle => 'Face-to-face Notes';
	@override String get contextSectionTitle => 'Current space';
	@override String get contextPersonal => 'Personal space';
	@override String get contextOrgFallback => 'Current organization';
	@override String get filterAll => 'All';
	@override String get filterOwned => 'Created by me';
	@override String get filterShared => 'Shared with me';
	@override String get searchHint => 'Search notes';
	@override String get durationLabel => 'Duration';
	@override String get untitledRecord => 'Untitled note';
	@override String get visibilityOwnerOnly => 'Only me';
	@override String get visibilityShared => 'Shared';
	@override String get localDraftBadge => 'Local draft';
	@override String get statusRecording => 'Recording';
	@override String get statusUploading => 'Uploading';
	@override String get statusVerifying => 'Verifying upload';
	@override String get statusAssembling => 'Assembling audio';
	@override String get statusUploadFailed => 'Upload failed, retry available';
	@override String get statusTranscribeQueued => 'Transcription queued';
	@override String get statusTranscribeRunning => 'Transcribing';
	@override String get statusTranscribeReady => 'Transcribed';
	@override String get statusTranscribeFailed => 'Transcription failed, audio still playable';
	@override String get statusNoSpeech => 'No transcribable speech detected';
	@override String get statusRecordOnly => 'Audio only';
	@override String get emptyNeverCreatedTitle => 'No face-to-face notes yet';
	@override String get emptyNeverCreatedSubtitle => 'Save recordings and transcripts here after in-person conversations';
	@override String get emptyNoMatchTitle => 'No matching notes';
	@override String get emptyNoMatchSubtitle => 'No results under the current filter or search. Try adjusting them.';
	@override String get createRecord => 'New Note';
	@override String get loadFailedTitle => 'Failed to load notes';
	@override String get loadFailedAction => 'Retry';
	@override String get prepareTitle => 'New Face-to-face Note';
	@override String get fieldTitleLabel => 'Title';
	@override String get fieldTitlePlaceholder => 'Optional, helps you find it later';
	@override String get saveToSectionTitle => 'Save to';
	@override String get saveToChangeAction => 'Change';
	@override String get processingSectionTitle => 'Processing';
	@override String get processingRecordOnly => 'Audio only';
	@override String get processingTranscribe => 'Transcribe';
	@override String get processingSummarize => 'Transcribe and summarize';
	@override String get processingRecordOnlyHint => 'Saves the recording only; you can upgrade to transcription later on the detail page.';
	@override String get processingReasonUnavailable => 'Transcription is not configured on this instance, only the recording will be saved.';
	@override String get processingReasonQuota => 'Transcription quota is unavailable, only the recording will be saved; recording is not affected.';
	@override String get processingReasonLoadFailed => 'Processing capabilities could not be loaded, falling back to audio only.';
	@override String maxDurationHint({required Object minutes}) => 'Up to ${minutes} minutes per note';
	@override String get collabSectionTitle => 'Collaboration';
	@override String get collabSectionSubtitle => 'Optional, applies to organization notes only';
	@override String get collabParticipantsLabel => 'Participants';
	@override String get collabParticipantsEmpty => 'No participants selected';
	@override String collabParticipantsCount({required Object count}) => '${count} selected';
	@override String get collabParticipantsUnavailable => 'Participant directory pending; share the note after creation instead.';
	@override String get noticeCheckbox => 'I have informed on-site participants about this recording and how it will be processed';
	@override String get noticeHint => 'Confirm that participants were informed before recording';
	@override String get startRecording => 'Start Recording';
	@override String get micDeniedTitle => 'Microphone access needed';
	@override String get micDeniedMessage => 'Face-to-face notes need the microphone to record the conversation. Permission was denied; retry or enable it in system settings.';
	@override String get micRetry => 'Retry';
	@override String get micOpenSettings => 'Open Settings';
	@override String get recordingUnavailableTitle => 'Unable to start recording';
	@override String get recordingUnavailableMessage => 'Check for an unfinished recording, microphone permission, and available storage. Your draft and existing audio segments are preserved.';
	@override String get saveLocationTitle => 'Save Location';
	@override String get saveLocationPersonalSection => 'Personal';
	@override String get saveLocationOrgSection => 'Organizations';
	@override String get saveLocationWorkspaceOptional => 'No workspace';
	@override String get saveLocationEmpty => 'No save location available';
	@override String get retentionPolicyLabel => 'Retention';
	@override String get changeConfirmTitle => 'Change save location';
	@override String changeConfirmTarget({required Object name}) => 'Will save to: ${name}';
	@override String get changeConfirmKeepTitle => 'The title and notes you entered will be kept';
	@override String get changeConfirmClearParticipants => 'Participant selections that do not apply to the new location will be cleared';
	@override String get changeConfirmRecheck => 'Processing will be rechecked against the new location\'s capabilities';
	@override String get changeConfirmAction => 'Change';
	@override String get barRecording => 'Recording · saving segments on device';
	@override String get barPaused => 'Paused, not counted as recording time';
	@override String get barInterrupted => 'Recording interrupted · resume manually';
	@override String get barOriginPrefix => 'From';
	@override String get barExpandHint => 'View recording status';
	@override String get barControlsUnavailable => 'Recording controls come from the recording engine; this build shows a placeholder';
	@override String get barOriginPersonal => 'Personal space';
	@override String get barOriginOrgFallback => 'Organization space';
	@override String get roleOwner => 'Owner';
	@override String get roleEditor => 'Editor';
	@override String get roleViewer => 'Viewer';
	@override String get roleEditorHint => 'You can proofread the transcript and speakers and edit shared notes; sharing and deletion are managed by the owner.';
	@override String get tabSummary => 'Summary';
	@override String get tabTranscript => 'Transcript';
	@override String get speakersEntry => 'Speaker review';
	@override String get playbackUnavailable => 'Playback not permitted for you';
	@override String get playbackTicketFailed => 'Playback session unavailable, retry available';
	@override String get playbackPlayLabel => 'Play';
	@override String get playbackPauseLabel => 'Pause';
	@override String playbackProgressLabel({required Object position, required Object duration}) => 'Playback progress ${position} / ${duration}';
	@override String get returnToPlayback => 'Back to playing position';
	@override String get transcriptSearchHint => 'Search transcript keywords';
	@override String transcriptHitCount({required Object count}) => '${count} matches; tap a time point to listen from there';
	@override String get transcriptNoHit => 'No matching segments';
	@override String get transcriptEmpty => 'No transcript segments yet';
	@override String get speakerUnknown => 'Unknown speaker';
	@override String get speakerAnonymousPill => 'Anonymous';
	@override String get speakerManualPill => 'Manually tagged';
	@override String get speakerSelfClaimPill => 'Self-claimed';
	@override String get markPillPrefix => 'Highlight';
	@override String get markDefaultText => 'Manual highlight';
	@override String get segmentHumanEditedPill => 'Human edited';
	@override String segmentRowSemanticLabel({required Object speaker, required Object time}) => 'Speech by ${speaker} at ${time}';
	@override String segmentListenLabel({required Object time}) => 'Listen from ${time}';
	@override String get detailRecordOnlyTitle => 'Audio-only recording';
	@override String get detailRecordOnlyBody => 'Transcription was not requested; no transcript or summary yet. The recording is playable and can be upgraded later.';
	@override String get detailNoSpeechTitle => 'No transcribable speech detected';
	@override String get detailNoSpeechBody => 'The recording is kept. No transcribable speech was found in this recording.';
	@override String get detailTranscribeFailedTitle => 'Transcription failed';
	@override String get detailTranscribeFailedBodyEditor => 'Transcription failed; the recording is still playable. You can retry transcription.';
	@override String get detailTranscribeFailedBodyViewer => 'Transcription failed; the recording is still playable. Please contact the owner to retry.';
	@override String get detailTranscribingTitle => 'Transcribing';
	@override String get detailTranscribingBody => 'The transcript will appear here once ready; no estimated completion time while processing.';
	@override String get detailTranscribeRetry => 'Retry transcription';
	@override String get summarySectionTitle => 'Summary';
	@override String get summaryDraftBadge => 'AI draft · verify before use';
	@override String get summaryStaleBanner => 'The transcript or speaker names were updated; this summary may be outdated';
	@override String get summaryDecisionsTitle => 'Key decisions';
	@override String get summaryActionsTitle => 'Action drafts';
	@override String get summaryAssigneeUnset => 'Assignee unset';
	@override String get summaryJumpToSource => 'View source segment';
	@override String get summaryQueued => 'Summary queued; it will appear once generated.';
	@override String get summaryRunning => 'Summarizing; it will appear once generated.';
	@override String get summaryNotGenerated => 'Transcript ready, but no summary requested yet.';
	@override String get summaryNoSource => 'No transcript yet, so no summary can be generated.';
	@override String get summaryUnavailable => 'The summary service is not configured on this instance.';
	@override String get summaryFailed => 'Summary generation failed; retry later.';
	@override String get notesTitle => 'Shared notes';
	@override String get notesSharedHint => 'Shared with the note; visible to everyone who can view this record.';
	@override String get notesReadonlyHint => 'Shared with the note; read-only for you.';
	@override String get notesEditAction => 'Edit';
	@override String get notesPlaceholder => 'Add conclusions, context, and more';
	@override String get notesEmpty => 'No shared notes yet';
	@override String get notesCancel => 'Cancel';
	@override String get notesSave => 'Save notes';
	@override String get notesSavedHint => 'Notes saved';
	@override String get notesConflictHint => 'Notes were updated by someone else. Refresh and retry; your input is kept.';
	@override String get notesFailedHint => 'Save failed, retry later; your input is kept.';
	@override String get moreActionsTitle => 'More actions';
	@override String get moreActionsCancel => 'Cancel';
	@override String get actionShare => 'Sharing';
	@override String get actionExport => 'Export text';
	@override String get actionDelete => 'Delete note';
	@override String get actionPendingIntegration => 'This action arrives in a later release (sharing/export/delete open after the related modules are integrated); this build only provides the entry.';
	@override String get segmentEditTitle => 'Segment proofreading';
	@override String segmentTimeLabel({required Object time}) => 'Time point ${time}';
	@override String get segmentOriginalLabel => 'Original';
	@override String get segmentEditLabel => 'Proofread text';
	@override String get segmentEditPlaceholder => 'Correct the transcribed text';
	@override String get segmentSave => 'Save';
	@override String get segmentResubmit => 'Resubmit';
	@override String get segmentSaveFailed => 'Save failed, retry later; your input is kept.';
	@override String get segmentConflictTitle => 'Version conflict: the segment was changed by someone else';
	@override String get segmentConflictBody => 'Your input is kept. Compare it with the server\'s latest version and resubmit; saving keeps your input.';
	@override String get segmentAdoptServer => 'Use server version';
	@override String get speakersTitle => 'Speaker review';
	@override String get speakersScopeHint => 'Speaker settings apply to this note only; manual tagging and self-claiming are not identity verification and do not create a voice profile.';
	@override String get speakerSetName => 'Set display name';
	@override String get speakerSetNameTitle => 'Set display name';
	@override String get speakerSetNameConfirm => 'Save';
	@override String get speakerClaimSelf => 'Claim as me';
	@override String get speakerClaimConflict => 'This speaker is already claimed by someone else; ask the owner to correct it manually.';
	@override String get speakerAudition => 'Play sample';
	@override String get speakerMarkColleague => 'Tag colleague';
	@override String get speakerDirectoryUnavailable => 'The participant directory is pending, so colleagues cannot be selected yet; set a display name instead.';
	@override String get speakerSourceHint => 'This name is a manual tag or self-claim, not identity verification.';
	@override String get shareManageTitle => 'Sharing';
	@override String get shareVisibilitySectionTitle => 'Current visibility';
	@override String get shareVisibilityOwnerOnly => 'Only me';
	@override String shareVisibilityShared({required Object count}) => 'Shared with ${count} people';
	@override String get shareRosterSectionTitle => 'Who can view';
	@override String get shareOwnerRowLabel => 'Me · Owner';
	@override String get shareOwnerRowHint => 'The owner can always view and manage sharing';
	@override String get shareGrantRoleViewer => 'View and play';
	@override String get shareGrantRoleEditor => 'Proofread and edit';
	@override String get shareAllowExportPill => 'Can export';
	@override String shareExpiresPill({required Object date}) => 'Valid until ${date}';
	@override String get shareGrantEditAction => 'Edit';
	@override String get shareGrantRevokeAction => 'Revoke';
	@override String get shareAddEntryOrg => 'Add colleague';
	@override String get shareAddEntryPersonal => 'Add contact';
	@override String get shareAddHintOrg => 'Grant to colleagues in this organization who meet the workspace policy';
	@override String get shareAddHintPersonal => 'Grant to existing contacts';
	@override String get shareEmptyTitle => 'Nobody has access yet';
	@override String get shareEmptyBody => 'This note is visible only to you by default; grant access explicitly so others can view and play it.';
	@override String get shareMyPermissionTitle => 'My access';
	@override String get shareMyPermissionNone => 'You have no grant for this note; sharing is managed by the owner.';
	@override String get shareMyPermissionReadonly => 'You can view and play this note; sharing is managed by the owner.';
	@override String shareVisibilityOfRecord({required Object visibility}) => 'Current visibility: ${visibility}';
	@override String get shareEditorCannotManageAcl => 'Editors cannot manage sharing or delete the note; contact the owner for changes.';
	@override String get shareSaveFeedback => 'Permissions saved';
	@override String get shareConflictHint => 'Permissions were updated by someone else. Refresh and retry.';
	@override String get shareSendCard => 'Send card';
	@override String get shareCardSending => 'Working…';
	@override String get shareSendCardHint => 'Generate a note card and send it to a colleague; they still need access to view it.';
	@override String get shareSendNeedsGrant => 'Add a grant before sending a share card.';
	@override String get shareCardSent => 'Card sent (sample)';
	@override String get shareCardSendFailed => 'Send failed, retry available';
	@override String get shareCardSenderUnavailable => 'Conversation selector unavailable. Go back and try again.';
	@override String shareRevokeConfirmTitle({required Object name}) => 'Revoke access for ${name}?';
	@override String get shareRevokeConfirmBody => 'They will no longer be able to access this note. Copies already exported or saved cannot be taken back.';
	@override String get shareRevokeConfirmAction => 'Revoke';
	@override String get shareRevokeFailedTitle => 'Could not revoke';
	@override String get shareRevokeFailedBody => 'Revoke failed, retry later.';
	@override String get grantEditTitle => 'Edit access';
	@override String get grantEditTitleNew => 'Grant access';
	@override String get grantEditCandidateSection => 'Choose who to grant';
	@override String get grantEditCandidateSearchHint => 'Search name or account';
	@override String get grantEditCandidatesUnavailable => 'The candidate directory is unavailable, retry later.';
	@override String get grantEditCandidateEmpty => 'No candidates to grant';
	@override String get grantEditGranteeLabel => 'Grantee';
	@override String get grantEditRoleSectionTitle => 'Role';
	@override String get grantEditRoleViewerHint => 'Can view the note and play the audio; cannot edit content.';
	@override String get grantEditRoleEditorHint => 'Can proofread transcript and speakers and edit shared notes; cannot manage sharing or delete.';
	@override String get grantEditExportSectionTitle => 'Allow export';
	@override String get grantEditExportBlockedOrg => 'Export is disabled by organization policy and cannot be enabled in grants.';
	@override String get grantEditExportBlockedUnknown => 'Current export policy could not be confirmed, so export cannot be enabled.';
	@override String get grantEditExpiresSectionTitle => 'Expires';
	@override String grantEditExpiresOn({required Object date}) => 'Expires on ${date}';
	@override String get grantEditExpiresHint => 'Optional; access ends automatically at expiry.';
	@override String get grantEditSave => 'Save permissions';
	@override String get grantEditSaving => 'Working…';
	@override String get grantEditConflict => 'Permissions were updated by someone else. Go back to refresh the list and retry; your choices are kept.';
	@override String get grantEditSaveFailed => 'Save failed, retry later; your choices are kept.';
	@override String get invalidTitle => 'Temporarily unavailable';
	@override String get invalidBody => 'This content cannot be viewed right now. It may not exist, or you may not have permission.';
	@override String get invalidBack => 'Back';
	@override String get resultBack => 'Back';
	@override String get exportTitle => 'Export text';
	@override String get exportFormatSectionTitle => 'Export format';
	@override String get exportFormatTxt => 'Plain text .txt';
	@override String get exportFormatMd => 'Markdown .md';
	@override String get exportFormatHint => 'Export contains text only; no audio or unauthorized participant info.';
	@override String get exportCapabilitySectionTitle => 'Export availability';
	@override String get exportBlockedNoGrant => 'Your current role has no export permission; export requires an owner grant or policy allowance.';
	@override String get exportBlockedOrgPolicy => 'Export is disabled by organization policy.';
	@override String get exportBlockedInstancePolicy => 'Export is not enabled on this instance.';
	@override String get exportBlockedUnknown => 'Current export policy could not be confirmed; export is unavailable.';
	@override String get exportIndependentCopyTitle => 'Independent copy notice';
	@override String get exportIndependentCopyBody => 'Exporting creates an independent copy; it cannot be taken back by deleting the note or revoking access.';
	@override String get exportIndependentCopyAck => 'I understand the exported copy cannot be taken back';
	@override String get exportGenerate => 'Generate export';
	@override String get exportGenerating => 'Generating…';
	@override String get exportQueuedTitle => 'Export queued';
	@override String get exportQueuedBody => 'Request submitted; being queued does not mean the file is ready. Refresh later.';
	@override String get exportRefreshState => 'Refresh status';
	@override String get exportReadyTitle => 'Export ready';
	@override String get exportReadyBody => 'The file is ready to download; the link is short-lived and must be regenerated after expiry.';
	@override String exportExpiresAt({required Object date}) => 'Valid until ${date}';
	@override String exportRemaining({required Object minutes}) => 'About ${minutes} min left';
	@override String get exportDownload => 'Save export';
	@override String get exportDownloading => 'Downloading and preparing to save…';
	@override String get exportDownloadReady => 'File saved. This independent copy remains after access is revoked.';
	@override String get exportDownloadFailed => 'Could not download or save; try again';
	@override String get exportExpiredTitle => 'Export expired';
	@override String get exportExpiredBody => 'The download link has expired. Regenerate the export.';
	@override String get exportRegenerate => 'Regenerate';
	@override String get exportFailedBody => 'Export generation failed, retry available.';
	@override String get exportConflictHint => 'The note was updated by someone else. Refresh and retry.';
	@override String get exportFixtureHint => 'Component stage: the download link is a fixture sample; no real file is produced.';
	@override String get transferTitle => 'Transfer ownership';
	@override String get transferScopeHint => 'Transferring changes only the managing owner; the note\'s organization and workspace stay unchanged.';
	@override String get transferCreatedByHint => 'The creator record stays unchanged; this action is independent of sharing permissions.';
	@override String get transferCandidateSectionTitle => 'Choose the new owner';
	@override String get transferCandidateEmpty => 'No eligible colleague candidates';
	@override String get transferCandidateHint => 'Candidates are colleagues in this organization who meet the workspace policy; eligibility is decided by the server.';
	@override String get transferKeepSectionTitle => 'Original owner access';
	@override String get transferKeepViewer => 'Keep my view access after transfer';
	@override String get transferKeepDefaultHint => 'Off by default: after transfer you will no longer access this note.';
	@override String get transferKeepOnHint => 'If kept, you can still view and play, but sharing and deletion belong to the new owner.';
	@override String get transferSubmit => 'Transfer ownership';
	@override String get transferSubmitting => 'Transferring…';
	@override String get transferConfirmTitle => 'Transfer ownership?';
	@override String transferConfirmTarget({required Object name}) => 'Management responsibility will be transferred to: ${name}';
	@override String get transferConfirmKeepOff => 'After transfer you keep no view access and can no longer manage this note.';
	@override String get transferConfirmKeepOn => 'After transfer you keep view access, while management belongs to the new owner.';
	@override String get transferConfirmAction => 'Confirm transfer';
	@override String get transferSuccessTitle => 'Ownership transferred';
	@override String transferSuccessOwner({required Object name}) => 'New owner: ${name}';
	@override String get transferSuccessKeptAccess => 'You still have view access; sharing is managed by the new owner.';
	@override String get transferSuccessScopeUnchanged => 'The note\'s organization and workspace are unchanged.';
	@override String get transferFailedBody => 'Transfer failed, retry later.';
	@override String get transferConflictHint => 'The note was updated by someone else. Refresh and retry.';
	@override String get transferPersonalUnsupported => 'Personal notes do not support ownership transfer yet.';
	@override String get transferOnlyOwner => 'Only the current managing owner can transfer ownership.';
	@override String get transferBackToDetail => 'Back to note';
	@override String get deleteTitle => 'Delete note';
	@override String get deleteConfirmTitle => 'Delete this note?';
	@override String get deleteConfirmDialogContent => 'Content will no longer be shown; copies already exported or saved cannot be taken back.';
	@override String get deleteConfirmBodyPoint1 => 'Content and summary will no longer be shown after deletion.';
	@override String get deleteConfirmBodyPoint2 => 'Deletion revokes everyone\'s access first; copies already exported or saved cannot be taken back.';
	@override String get deleteConfirmBodyPoint3 => 'Attachments are cleaned up per retention rules and references; submitting cleanup does not mean bytes are deleted immediately.';
	@override String get deleteConfirmAction => 'Delete';
	@override String get deleteDeleting => 'Deleting…';
	@override String get deleteOnlyOwner => 'Only the owner can delete this note.';
	@override String get deleteFailedBody => 'Delete failed, retry later.';
	@override String get deleteConflictHint => 'The note was updated by someone else. Refresh and retry.';
	@override String get deleteStatusTitle => 'Note deleted';
	@override String get deleteStatusNoContentHint => 'Note content is no longer shown.';
	@override String get deleteCleanupSectionTitle => 'Attachment cleanup status';
	@override String get cleanupPendingTitle => 'Cleanup in progress';
	@override String get cleanupPendingBody => 'Cleanup is queued; a queued job does not mean attachment bytes are deleted.';
	@override String get cleanupBlockedRetentionTitle => 'Retention period not reached';
	@override String get cleanupBlockedRetentionBody => 'The note is deleted and attachments are protected by retention rules; cleanup continues after retention ends.';
	@override String get cleanupBlockedHoldTitle => 'Protected by hold';
	@override String get cleanupBlockedHoldBody => 'The note is deleted and attachments are protected by a legal hold; cleanup continues after the hold is released.';
	@override String get cleanupRetainedTitle => 'Attachments still referenced';
	@override String get cleanupRetainedBody => 'Some attachments are still legally referenced by other business and are not physically deleted yet.';
	@override String get cleanupFailedTitle => 'Cleanup failed';
	@override String get cleanupFailedBody => 'Attachment cleanup has not completed. Refresh the status; retry is available when eligible.';
	@override String get cleanupCompleteTitle => 'Cleanup complete';
	@override String get cleanupCompleteBody => 'The note and its attachments have been cleaned up.';
	@override String get cleanupNoneTitle => 'Cleanup not submitted';
	@override String get cleanupNoneBody => 'The note has not entered the cleanup flow.';
	@override String get cleanupUnknownTitle => 'Cleanup status unknown';
	@override String get cleanupUnknownBody => 'Cleanup status is unavailable; refresh to retry.';
	@override String get cleanupRetryAction => 'Retry cleanup';
	@override String get cleanupRetrying => 'Retrying…';
	@override String get cleanupRetryFailedBody => 'Cleanup retry failed; try again later.';
	@override String get deleteRefreshStatus => 'Refresh cleanup status';
	@override String get deleteBackToList => 'Back to list';
	@override String get deleteStatusFixtureHint => 'Component stage: cleanup status comes from a fixture sample; real progress pending integration.';
	@override String get microphoneStopUnconfirmed => 'Microphone stop is not confirmed. Retry stopping; if it still fails, close the app and check the system microphone indicator.';
	@override String get cleanupWriteOutcomeUnknown => 'The attachment write outcome is not confirmed. Cleanup is incomplete and remains protected pending operator verification. Refresh to check progress.';
	@override String get exportDownloadCancelled => 'Save cancelled. You can save again.';
	@override String get shareCardSendPending => 'Queued; server confirmation is pending. Check the conversation. Retrying will not create a duplicate.';
	@override String get shareCardSendCancelled => 'Sending cancelled; no new card was sent.';
	@override String get participantsInfoHint => 'Participants describe attendance only. They do not share this record or verify speakers.';
	@override String get participantsRemove => 'Remove participant';
	@override String get participantsGuestLabel => 'Guest name or label';
	@override String get participantsAddGuest => 'Add guest';
	@override String get participantsInvalid => 'Select up to 100 people. Guest labels must be unique and 1–120 characters. Eligibility may have changed; check the list.';
	@override String get participantsNoResults => 'No matching contacts or colleagues. Try searching.';
	@override String get participantsConflict => 'The list changed and has been refreshed. Review it before editing again.';
	@override String get participantsSaveFailed => 'Could not confirm the save. Your selection is retained; retry or refresh.';
	@override String get cleanupProcessorUnconfirmed => 'Processing is stopping or being checked. Temporary audio copies have not yet been confirmed as removed. Refresh to check progress.';
	@override String get uploadNoticeTitle => 'Confirm before uploading';
	@override String get uploadNoticeHint => 'Review the current recording notice. This confirms uploading now; it does not rewrite the original recording acknowledgement or change its space.';
	@override String get uploadRecording => 'Upload recording';
	@override String get retryRecordingUpload => 'Retry upload';
	@override String get notificationRequiredTitle => 'Enable recording notifications';
	@override String get notificationRequiredMessage => 'Allow app notifications and enable the recording notification channel in system settings. Return here and retry after enabling them. Recording has not started.';
	@override String get openNotificationSettings => 'Open notification settings';
	@override String get processingRecoveryTitle => 'Confirm recording processing';
	@override String get processingRecoveryHint => 'The processing notice or processor configuration changed. Confirm to upload and process using the current versions below. The original recording acknowledgement is preserved.';
	@override String get processingRecoveryUnavailable => 'Processing is currently unavailable. Keep the recording on this device and retry later.';
	@override String get keepRecordingLocal => 'Keep on this device';
	@override String get confirmProcessingUpload => 'Agree and upload';
	@override String get cleanupRetryRefreshFailed => 'Could not read the latest status. Refresh to reconcile.';
	@override String get cleanupRetryAccepted => 'Retry accepted. Reading the latest cleanup status; queued does not mean attachments are deleted.';
	@override String get cleanupRetryUnknown => 'The submission outcome is unknown. Refresh first; submitting again reuses the same request.';
	@override String get cleanupRetryPartial => 'Only exhausted, eligible attachments will be retried. Protected attachments remain retained.';
	@override String get cleanupRetryProtected => 'Attachments are protected by a hold, retention or another valid reference and cannot be forcibly cleaned up.';
	@override String get cleanupRetryWaiting => 'Cleanup is not eligible for retry yet. Refresh after upload capabilities or other references expire.';
	@override String get cleanupRetryUnavailable => 'Cleanup retry permission could not be confirmed. Refresh the status.';
	@override String get cleanupRetryReconcile => 'Reconcile the same retry request';
	@override String get uploadProgressRegister => 'Preparing upload';
	@override String get uploadProgressUpload => 'Uploading audio';
	@override String get uploadProgressConfirm => 'Confirming audio';
	@override String get uploadProgressSubmitting => 'Submitting recording';
	@override String get uploadProgressCompleted => 'Submitted; audio processing pending';
	@override String get uploadProgressFailed => 'Upload incomplete; retry available';
	@override String uploadProgressParts({required Object confirmed, required Object total}) => 'Confirmed ${confirmed}/${total} parts';
	@override String get aiServicesTitle => 'AI services';
	@override String get aiServicesSubtitle => 'Use your own API accounts. Providers charge for usage.';
	@override String get aiMinimaxTitle => 'MiniMax';
	@override String get aiZhipuTitle => 'Zhipu GLM-5.3-Flash';
	@override String get aiMinimaxPurpose => 'Audio transcription and temporary speaker labels';
	@override String get aiZhipuPurpose => 'Draft summaries, decisions and action items';
	@override String get aiConfigured => 'Configured on this device';
	@override String get aiNotConfigured => 'Not configured';
	@override String get aiLoading => 'Reading device configuration…';
	@override String get aiDeviceOnlyNotice => 'Keys are encrypted for this account on this device only. They are not uploaded to IMBoy or included in cloud backup or device migration. Enter them again on a new device.';
	@override String get aiEnterprisePolicyNotice => 'Saving a key does not authorize external processing. Organization recordings still require organization policy approval and consent for each processing request.';
	@override String get aiMaxNotice => 'Uses the separately billed Zhipu general API. An annual Coding Plan Max subscription does not automatically cover this usage. Transcripts will be sent to Zhipu.';
	@override String get aiAudioExternalNotice => 'Transcription sends audio to MiniMax and may incur charges. Each audio request must be at most 500 seconds and 50 MB; the processing flow checks and splits audio.';
	@override String get aiValidationNotice => 'Saving does not validate the key or send audio or text. Real validation may incur charges and requires separate confirmation.';
	@override String get aiAccountChanged => 'Your account or deployment changed. Return and reopen this page. Its input has been cleared.';
	@override String get aiCredentialChanged => 'Device configuration changed or is incomplete. Enter and save the key again, or return and retry.';
	@override String get aiInvalidKey => 'Enter 16–4096 non-whitespace ASCII characters, without line breaks or control characters.';
	@override String get aiStorageFailed => 'Device secure storage could not be read or written. Configuration is unconfirmed. Retry; plaintext storage will not be used.';
	@override String get aiUnsupportedPlatform => 'Device secure storage has not been verified for this platform. Saving keys is unavailable.';
	@override String get aiKeyPlaceholder => 'Enter API key';
	@override String get aiReplacePlaceholder => 'Enter a new API key; the stored key is never prefilled';
	@override String get aiSaveAction => 'Save on this device';
	@override String get aiReplaceAction => 'Replace device key';
	@override String get aiDeleteAction => 'Delete device key';
	@override String get aiSaving => 'Saving…';
	@override String get aiSaved => 'Saved on this device. The key has not been validated.';
	@override String get aiDeleted => 'Device configuration deleted. Recordings and existing results are retained.';
	@override String get aiReplaceTitle => 'Replace this device key?';
	@override String get aiReplaceNotice => 'Replaces only this account’s configuration for this service on this device. Other accounts and saved recordings are unaffected.';
	@override String get aiDeleteTitle => 'Delete this device key?';
	@override String get aiDeleteNotice => 'Stops new requests to this service. Existing recordings and results are retained. Requests already sent to the provider cannot be recalled.';
	@override String get aiCancel => 'Cancel';
	@override String get aiProcessingConsent => 'The App submits and queries in the foreground only. An accepted provider task may continue processing and incur charges after you leave. Each step rechecks permission and consent. A known provider task ID resumes queries only; an unknown outcome without an ID stops without automatic resubmission. Local prompts cannot guarantee an account spending cap.';
	@override String get aiProcessTranscribe => 'Transcribe / continue on this device';
	@override String get aiProcessSummarize => 'Draft summary / continue on this device';
	@override String get aiProcessingRunning => 'Processing on this device. Keep this page open.';
	@override String get aiProcessingComplete => 'Results submitted. Review the transcript and summary draft.';
	@override String get aiProcessingKeyInvalid => 'Provider rejected the key. Check Settings → AI services on this device. Stopped without automatic resend.';
	@override String get aiProcessingBalance => 'Provider balance is insufficient. Progress saved; stopped without automatic resend.';
	@override String get aiProcessingUnknown => 'Provider outcome is unknown and may already be charged. Sending stopped. Review the charge and original execution before any resend.';
	@override String get aiProcessingStopped => 'Processing stopped; recording retained. Check the device key, permissions, configuration and input. Unconfirmed provider requests are not called again automatically.';
	@override String get aiDoubaoTitle => 'Doubao Speech 2.0';
	@override String get aiDoubaoPurpose => 'Audio transcription and temporary speaker labels';
	@override String get aiDoubaoExternalNotice => 'Transcription sends audio to Volcengine Doubao Speech and may incur provider charges. Configure a device API Key; MiniMax keys are never reused.';
	@override String get aiDoubaoPendingNotice => 'Doubao transcription is not connected yet. You can save device settings only. Saving does not verify connectivity or enable transcription.';
	@override String get aiProviderPending => 'The provider is still processing. Progress is saved. Continue later to query; audio will not be submitted again.';
	@override String get aiProviderCancel => 'Stop transcription';
	@override String get aiProviderCancelNotice => 'This revokes IMBoy source and operation access. It cannot guarantee the provider stops processing or refunds charges.';
	@override String get aiProviderResubmit => 'Submit audio again';
	@override String get aiProviderResubmitNotice => 'This creates a new transcription and may cause a duplicate charge. The original request remains. Submit again and consent to this processing?';
	@override String get aiProviderCancelled => 'Transcription stopped. Existing audio is retained.';
	@override String get aiProviderResumePreparation => 'Continue transcription preparation';
	@override String get aiProviderResumeNotice => 'The original task has not been submitted to the provider. Prepare the audio source again and continue with current permissions and consent.';
	@override String get aiAsrProvider => 'Transcription service';
	@override String get aiAsrOptionalNotice => 'AI transcription is optional. A configured MiniMax account is currently supported. Recording alone needs no AI key.';
	@override String get aiUnknownRecoveryTitle => 'Review unknown execution and request again';
	@override String get aiUnknownRecoveryNotice => 'The results and charges of the requests below cannot be verified and may already have been charged. Confirming creates a new execution for the same job and requests only unconfirmed chunks again. Duplicate charges are possible. Previous unknown facts and results are retained. Cancel sends no recovery request.';
	@override String get aiUnknownRecoveryRun => 'Previous execution';
	@override String get aiUnknownRecoveryIntents => 'Chunk sequence / unknown request ID';
	@override String get aiUnknownRecoveryConfirm => 'Reviewed; accept possible duplicate charges';
}

// Path: welcome
class _Translations$welcome$en_US extends Translations$welcome$zh_CN {
	_Translations$welcome$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get step1Title => 'Simple Connection';
	@override String get step1Desc => 'Experience the joy of seamless communication. Anytime, anywhere.';
	@override String get step2Title => 'Secure & Private';
	@override String get step2Desc => 'End-to-end encryption Keeps your personal moments strictly yours.';
	@override String get step3Title => 'Ready to Explore?';
	@override String get step3Desc => 'Join a vibrant community. Let the conversation begin!';
	@override String get next => 'Next';
	@override String get getStarted => 'Get Started';
	@override String get skip => 'Skip';
}

// Path: workspace
class _Translations$workspace$en_US extends Translations$workspace$zh_CN {
	_Translations$workspace$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get navOverview => 'Overview';
	@override String get navProjects => 'Projects';
	@override String get navChannels => 'Channels';
	@override String get navGroups => 'Groups';
	@override String get pickerTitle => 'My Workspaces';
	@override String get switchWorkspace => 'Switch workspace';
	@override String get pickerEmptyTitle => 'No workspace yet';
	@override String get pickerEmptySubtitle => 'Create one and get started in 3 minutes (Announcements channel and General group included)';
	@override String get archivedBadge => 'Archived';
	@override String get emptyNoWorkspace => 'Select or create a workspace first';
	@override String get experienceModePersonal => 'Personal';
	@override String get switchToPersonal => 'Switch to personal';
	@override String get createTitle => 'Create Workspace';
	@override String get createDesc => 'One shot creates: the workspace, you as Owner (Workspace Member), an Announcements channel and a General group. All or nothing.';
	@override String get createNameLabel => 'Workspace name';
	@override String get createNameHint => 'e.g. Website Redesign Team';
	@override String get createNameRequired => 'Workspace name is required';
	@override String get createSubmit => 'Create';
	@override String get createEntry => 'Create Workspace';
	@override String get createSuccess => 'Workspace created';
	@override String get createIdempotentHit => 'Existing workspace with the same name, entering it';
	@override String get createTemplateTitle => 'Will be initialized';
	@override String get createTemplateChannel => 'Announcements channel (you become publisher & subscriber)';
	@override String get createTemplateGroup => 'General group (you become a Group Member)';
	@override String get createTemplateOwner => 'You become the workspace Owner (Workspace Member)';
	@override String get overviewTitle => 'Overview';
	@override String get overviewResources => 'Resources';
	@override String get overviewPinnedContent => 'Pinned channel posts';
	@override String get overviewPinnedEmpty => 'No pinned channel posts yet; Group Notices are not aggregated here (they belong to each group)';
	@override String get overviewRecentFiles => 'Recent files';
	@override String get overviewRecentFilesEmpty => 'Recently uploaded files will appear here; attachments are also available inside each channel';
	@override String get membersTitle => 'Workspace Members';
	@override String membersCountLabel({required Object count}) => '${count} members';
	@override String get membersEmpty => 'No workspace members yet';
	@override String get membersEmptySubtitle => 'Invite registered users as Workspace Members (Owner / Member / Guest)';
	@override String get membersViewAll => 'View all';
	@override String get projectsEmptyTitle => 'No projects yet';
	@override String get projectsEmptySubtitle => 'Projects track clear deliverables; a community workspace with only channels and groups is perfectly fine';
	@override String get channelsEmptyTitle => 'No workspace channels yet';
	@override String get channelsEmptySubtitle => 'Channels publish ongoing content (announcements / docs); for discussion go to Groups';
	@override String channelTileSubtitle({required Object count}) => '${count} subscribers';
	@override String get channelDetailTitle => 'Channel';
	@override String get groupsEmptyTitle => 'You haven\'t joined any workspace groups yet';
	@override String get groupsEmptySubtitle => 'Groups are real-time discussion spaces in the workspace (the only chat entry)';
	@override String groupTileSubtitle({required Object count}) => '${count} group members';
	@override String get inviteTitle => 'Invite Workspace Member';
	@override String get inviteDesc => 'Only registered users can be invited; joining a workspace does not auto-join groups or subscribe channels. You can also add them to General and send an Announcements channel invitation.';
	@override String get inviteSearchHint => 'Search by username / user ID';
	@override String get inviteEntry => 'Invite Workspace Member';
	@override String get inviteJoinGroupOption => 'Also join the General group (become a Group Member)';
	@override String get inviteSubscribeChannelOption => 'Also send an Announcements channel invitation';
	@override String get inviteOptionUnavailable => 'Target resource not found; this option is unavailable';
	@override String get inviteSubmit => 'Send invite';
	@override String get inviteResultsTitle => 'Results (three independent)';
	@override String get inviteResultWorkspace => 'Join workspace (becomes Workspace Member)';
	@override String get inviteResultGroup => 'Join General group (becomes Group Member)';
	@override String get inviteResultChannel => 'Send Announcements channel invitation (subscription starts after acceptance)';
	@override String get resultIdle => 'Not run';
	@override String get resultRunning => 'Running';
	@override String get resultSuccess => 'Success';
	@override String get resultFailed => 'Failed';
	@override String get joinEntry => 'Join Workspace';
	@override String get joinByTeamCode => 'Join a workspace by team code';
	@override String get joinTitle => 'Join Workspace';
	@override String get joinDesc => 'Enter a team code to join the workspace';
	@override String get joinCodeLabel => 'Team code';
	@override String get joinCodeHint => '8 characters, uppercase letters or digits';
	@override String get joinSubmit => 'Join';
	@override String joinSuccess({required Object name}) => 'Joined "${name}"';
	@override String get joinAlreadyMember => 'You are already in this workspace';
	@override String get joinInvalidCode => 'Team code is invalid or revoked';
	@override String get joinExpiredCode => 'Team code has expired';
	@override String get inviteCodeSectionTitle => 'Team Code Invite';
	@override String get inviteCodeGenerate => 'Generate team code';
	@override String get inviteCodeCopy => 'Copy';
	@override String get inviteCodeRevoke => 'Revoke';
	@override String inviteCodeExpiresAt({required Object expiresAt}) => 'Valid until ${expiresAt}';
	@override String get roleOwner => 'Owner';
	@override String get roleMember => 'Member';
	@override String get roleGuest => 'Guest';
	@override String removeMemberTitle({required Object name}) => 'Remove workspace member ${name}';
	@override String get removeMemberDesc => 'Removing ends their workspace access; unfinished tasks or owned projects will make the server return a conflict list and cancel the removal';
	@override String get removeMemberConfirm => 'Remove';
	@override String changeRoleTitle({required Object name}) => 'Change workspace role of ${name}';
	@override String transferTitle({required Object name}) => 'Transfer primary Owner to ${name}';
	@override String get transferDesc => 'After the transfer you become a regular Workspace Member; they gain full governance';
	@override String get transferConfirm => 'Transfer';
	@override String get governanceTitle => 'Workspace governance';
	@override String get brandingEntry => 'Branding (name / logo / primary color)';
	@override String get archiveEntry => 'Archive workspace';
	@override String get restoreEntry => 'Restore workspace';
	@override String get archiveTitle => 'Archive workspace';
	@override String get archiveDesc => 'Archiving makes it read-only for everyone (writes rejected by the server); restore anytime';
	@override String get archiveConfirm => 'Archive';
	@override String get restoreTitle => 'Restore workspace';
	@override String get restoreDesc => 'Restoring re-enables read and write';
	@override String get restoreConfirm => 'Restore';
	@override String get archivedBanner => 'Workspace archived: content is viewable, writes are disabled; the Owner can restore it on the Members page';
	@override String get brandingTitle => 'Workspace branding';
	@override String get brandingNameLabel => 'Brand name';
	@override String get brandingLogoLabel => 'Logo URL';
	@override String get brandingLogoHint => 'https://… (workspace logo image URL)';
	@override String get brandingColorLabel => 'Primary color';
	@override String get brandingColorHint => '#2474E5';
	@override String get brandingColorHelper => 'Only #RRGGBB / #AARRGGBB; invalid values fall back to the default theme color';
	@override String get brandingColorInvalid => 'Invalid color format; only #RRGGBB / #AARRGGBB is supported';
	@override String get brandingSaved => 'Branding saved';
	@override String get brandingPreview => 'Primary color preview';
	@override String get brandingPreviewApplied => 'This primary color applies inside the workspace';
	@override String get brandingPreviewFallback => 'Not set or invalid; using the default theme color';
	@override String get projectCreateEntry => 'New project';
	@override String get projectCreateTitle => 'Create Project';
	@override String get projectNameLabel => 'Project name';
	@override String get projectNameHint => 'e.g. Website revamp';
	@override String get projectNameRequired => 'Project name is required';
	@override String get projectDescLabel => 'Description (optional)';
	@override String get projectDescHint => 'What does this project deliver?';
	@override String get projectSubmit => 'Create';
	@override String get projectCreateSuccess => 'Project created';
	@override String get projectDetailTitle => 'Project Detail';
	@override String get projectOwnerLabel => 'Owner';
	@override String get projectStatusLabel => 'Status';
	@override String get projectStatusActive => 'Active';
	@override String get projectStatusDone => 'Done';
	@override String get projectMarkDone => 'Mark as done';
	@override String get projectReopen => 'Reopen project';
	@override String get projectStatusChanged => 'Project status updated';
	@override String get projectTasksSection => 'Tasks';
	@override String get taskNewEntry => 'New task';
	@override String get taskFormCreateTitle => 'New Task';
	@override String get taskFormEditTitle => 'Edit Task';
	@override String get taskTitleLabel => 'Task title';
	@override String get taskTitleRequired => 'Task title is required';
	@override String get taskAssigneeLabel => 'Assignee (Workspace Member)';
	@override String get taskAssigneeNone => 'Unassigned';
	@override String get taskAssigneeRefresh => 'Refresh assignee candidates';
	@override String get taskSubmitCreate => 'Create task';
	@override String get taskSubmitSave => 'Save';
	@override String get taskCreatedToast => 'Task created';
	@override String get taskExistingToast => 'A task with the same title already exists; reusing it';
	@override String get taskUpdatedToast => 'Task saved';
	@override String get taskFilterAll => 'All';
	@override String get taskStatusTodo => 'To do';
	@override String get taskStatusDoing => 'Doing';
	@override String get taskStatusReview => 'Review';
	@override String get taskStatusDone => 'Done';
	@override String taskAdvanceTo({required Object status}) => 'Advance to "${status}"';
	@override String taskFallbackMenuTitle({required Object title}) => 'Move ${title} back to…';
	@override String taskStatusMovedToast({required Object status}) => 'Moved to "${status}"';
	@override String get taskEmptyTitle => 'No tasks yet';
	@override String get taskEmptySubtitle => 'Track execution in four states: To do → Doing → Review → Done';
	@override String get projectsLoadMore => 'Load more';
	@override String get projectW2SectionTitle => 'Project Collaboration';
	@override String get projectMembersEntry => 'People';
	@override String get projectMilestonesEntry => 'Milestones';
	@override String get projectChannelsEntry => 'Channels';
	@override String get projectInsightsEntry => 'Aggregations';
	@override String get projectNoPermission => 'No permission: only project members, the project owner, or workspace owners can view this';
	@override String get projectGuestReadonly => 'Guests have read-only access to projects';
	@override String get projectLoadMore => 'Load more';
	@override String get projectMembersTitle => 'Project Members';
	@override String get projectMemberEmptyTitle => 'No project members yet';
	@override String get projectMemberEmptySubtitle => 'The project owner can invite registered users to this project';
	@override String get projectMemberInviteTitle => 'Invite Project Member';
	@override String get projectMemberInviteFieldHint => 'Registered user ID to invite';
	@override String get projectMemberInviteInvalidUid => 'Enter a valid user ID';
	@override String get projectMemberInviteSubmit => 'Invite';
	@override String get projectMemberInviteSuccess => 'Added to project members';
	@override String get projectMemberInviteExisting => 'Already a project member';
	@override String projectMemberRemoveConfirmTitle({required Object name}) => 'Remove project member ${name}';
	@override String get projectMemberRemoveConfirmDesc => 'After removal the user loses access to this project (they can be invited again)';
	@override String get projectMemberRemoveSubmit => 'Remove';
	@override String get projectMemberRemovedToast => 'Removed';
	@override String get projectMemberAlreadyRemovedToast => 'Already removed from project members';
	@override String projectMemberTransferTitle({required Object name}) => 'Transfer project ownership to ${name}';
	@override String get projectMemberTransferDesc => 'The target gains full management rights over this project';
	@override String get projectMemberTransferConfirm => 'Confirm Transfer';
	@override String get projectMemberTransferDoneToast => 'Project ownership transferred';
	@override String get projectMilestonesTitle => 'Milestones';
	@override String get projectMilestoneEmptyTitle => 'No milestones yet';
	@override String get projectMilestoneEmptySubtitle => 'Mark key checkpoints (planned → reached, one-way)';
	@override String get projectMilestoneCreateTitle => 'New Milestone';
	@override String get projectMilestoneNameLabel => 'Name';
	@override String get projectMilestoneNameRequired => 'Milestone name is required';
	@override String get projectMilestoneDueDateLabel => 'Due date (YYYY-MM-DD, optional)';
	@override String get projectMilestoneDueDateInvalid => 'Date must be YYYY-MM-DD';
	@override String get projectMilestoneCreateSubmit => 'Create';
	@override String get projectMilestoneCreatedToast => 'Milestone created';
	@override String get projectMilestoneFilterAll => 'All';
	@override String get projectMilestoneFilterPlanned => 'Planned';
	@override String get projectMilestoneFilterReached => 'Reached';
	@override String get projectMilestoneReach => 'Mark reached';
	@override String get projectMilestoneReachedToast => 'Milestone reached';
	@override String get projectMilestoneAlreadyReachedToast => 'Milestone already reached';
	@override String get projectMilestoneReachedHint => 'Reached (cannot be rolled back)';
	@override String get projectMilestoneDueLabel => 'Due';
	@override String get projectChannelsTitle => 'Project Channels';
	@override String get projectChannelEmptyTitle => 'No linked channels yet';
	@override String get projectChannelEmptySubtitle => 'Link workspace channels to aggregate their pinned content and latest posts';
	@override String get projectChannelLinkTitle => 'Choose a channel to link';
	@override String get projectChannelNoCandidate => 'No candidate channels available';
	@override String get projectChannelLinkedToast => 'Channel linked';
	@override String get projectChannelLinkExistingToast => 'Channel already linked';
	@override String projectChannelUnlinkTitle({required Object name}) => 'Unlink ${name}';
	@override String get projectChannelUnlinkDesc => 'The channel\'s content will no longer be aggregated into this project';
	@override String get projectChannelUnlinkSubmit => 'Unlink';
	@override String get projectChannelUnlinkedToast => 'Unlinked';
	@override String get projectInsightsTabPinned => 'Pinned';
	@override String get projectInsightsTabResources => 'Resources';
	@override String get projectInsightsTabActivity => 'Activity';
	@override String get projectInsightsTabPosts => 'Posts';
	@override String get projectInsightsPinnedEmpty => 'No pinned content in linked channels';
	@override String get projectInsightsResourcesEmpty => 'No resource links for this project';
	@override String get projectInsightsActivityEmpty => 'No activity yet';
	@override String get projectInsightsPostsEmpty => 'No posts in linked channels';
	@override String projectInsightsPostAuthor({required Object name}) => 'Posted by ${name}';
	@override String get advancedFeatures => 'Advanced features';
	@override String get assistantEntry => 'AI assistant';
	@override String get comingSoon => 'Coming soon';
	@override String get createOrJoinEnterprise => 'Create or join an organization';
	@override String get featureComingSoon => 'Feature in development';
	@override String get filterDm => 'Direct messages';
	@override String get filterEdit => 'Edit';
	@override String get filterEmptyTitle => 'No matching conversations';
	@override String get filterExternalChat => 'External chats';
	@override String get filterFlagged => 'Flagged';
	@override String get filterInternalChat => 'Internal chats';
	@override String get filterMentions => 'Mentions';
	@override String get filterUnread => 'Unread';
	@override String get filterUnreadEmptyTitle => 'No unread conversations';
	@override String get myCard => 'My card';
	@override String get orgUnverified => 'Unverified';
	@override String get recordFaceChat => 'Log face-to-face chat';
	@override String get smartSummary => 'Smart summary';
	@override String get tabSchedule => 'Schedule';
	@override String get tabTodo => 'To-do';
	@override String get takeABreak => 'Take a break';
	@override String get todoEmptyTitle => 'No to-dos';
	@override String get contentProtectedPending => 'Content temporarily hidden, waiting for re-authorization';
	@override String get contentProtectedRetry => 'Verify again';
	@override String get contentRevoked => 'You no longer have access to this workspace content';
}

// Path: account.alipaySim
class _Translations$account$alipaySim$en_US extends Translations$account$alipaySim$zh_CN {
	_Translations$account$alipaySim$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get selectMethod => 'Select Payment Method';
	@override String get confirmPay => 'Confirm Payment';
	@override String get enterPassword => 'Enter Payment Password';
	@override String get alipaySuccess => 'Payment Successful';
	@override String get huabei => 'Huabei Installments';
	@override String get energy => 'Succeeded to obtain 5g Green Energy';
	@override String get storeName => 'InfoTech Flagship Store';
	@override String get paymentAmount => 'Amount: ';
	@override String get balanceSource => 'Account Balance';
}

// Path: chat.inbox
class _Translations$chat$inbox$en_US extends Translations$chat$inbox$zh_CN {
	_Translations$chat$inbox$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get filterDirect => 'Direct';
	@override String get searchHint => 'Search names or latest messages';
	@override String get searchHistory => 'Search message history';
	@override String get unreadEmpty => 'No unread or pending messages';
	@override String get emptyFilter => 'No conversations in this category';
	@override String get clearFilters => 'View all messages';
	@override String get channelLoadFailed => 'Channel messages could not be loaded';
	@override String get notificationSettings => 'Notification settings';
	@override String get channelOnly => 'Show only in Channels';
	@override String get channelOnlyDescription => 'Keep your subscription and notifications. Restore to Messages from the Channels page.';
	@override String get restoreToInbox => 'Show in Messages';
	@override String get actionFailed => 'Action failed. Please try again.';
	@override String get undo => 'Undo';
	@override String get openChannels => 'Open Channels';
	@override String get channelEmptyDescription => 'Update subscriptions or restore hidden channels from the Channels page.';
}

// Path: customerService.governance
class _Translations$customerService$governance$en_US extends Translations$customerService$governance$zh_CN {
	_Translations$customerService$governance$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Support governance';
	@override String get scopeNote => 'Governance surface (owner/admin); the server\'s 403 is the final authorization verdict.';
	@override String get limitCardTitle => 'Seat quota';
	@override String get limitUnlimited => 'Unlimited';
	@override String limitValueLabel({required Object used, required Object limit}) => '${used}/${limit} seats';
	@override String get limitAtCapacity => 'At capacity';
	@override String get limitAdjustAction => 'Adjust quota';
	@override String get limitAdjustTitle => 'Adjust seat quota';
	@override String get limitInputLabel => 'Seat limit (positive integer, empty = unlimited)';
	@override String get limitClearAction => 'Clear limit (unlimited)';
	@override String get limitInvalidInput => 'Enter a positive integer';
	@override String get limitSaved => 'Quota updated';
	@override String get seatsSectionTitle => 'Seats';
	@override String get seatsEmpty => 'No seats yet';
	@override String get seatEnabledBadge => 'Enabled';
	@override String get seatSuspendedBadge => 'Suspended';
	@override String seatIdentityLabel({required Object identity}) => 'Seat ${identity}';
	@override String seatCapacityLabel({required Object active, required Object max}) => '${active}/${max} sessions';
	@override String get seatLoadMore => 'Load more';
	@override String get suspendAction => 'Suspend seat';
	@override String get resumeAction => 'Resume seat';
	@override String get suspendConfirmTitle => 'Suspend this seat?';
	@override String get suspendConfirmBody => 'Suspended seats cannot claim new sessions; in-progress sessions stay untouched and you can resume anytime.';
	@override String get actionDone => 'Action applied';
	@override String get actionFailed => 'Action failed. Please try again later';
	@override String get errorForbidden => 'Governance denied: support governance is limited to organization owner/admin';
	@override String get errorNoDefaultWorkspace => 'No default workspace is set for this organization; governance scope is undetermined';
	@override String get errorLoadFailed => 'Failed to load';
	@override String errorWithCode({required Object msg, required Object code}) => '${msg} (${code})';
	@override String seatLimitExceededHint({required Object used, required Object limit}) => 'Seat quota exceeded: ${used}/${limit} in use, cannot add seats (seat_limit_exceeded)';
	@override String get retry => 'Retry';
}

// Path: organization.common
class _Translations$organization$common$en_US extends Translations$organization$common$zh_CN {
	_Translations$organization$common$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get moreActions => 'More actions';
	@override String get rename => 'Rename';
	@override String get close => 'Close';
	@override String get reload => 'Reload';
	@override String get createFailed => 'Creation failed';
	@override String get addFailed => 'Failed to add';
	@override String get confirmArchive => 'Confirm archive';
	@override String get forbidden403 => 'You are not allowed to perform this action (403)';
	@override String get noMembers => 'No members yet';
	@override String get targetUidHint => 'The other user\'s UID (numeric)';
	@override String get uidMustBePositive => 'User UID must be a positive integer';
	@override String get loading => 'Loading…';
	@override String get loadMore => 'Load more';
	@override String get orgStatusPending => 'Under review';
	@override String get orgStatusRejected => 'Not approved';
}

// Path: organization.home
class _Translations$organization$home$en_US extends Translations$organization$home$zh_CN {
	_Translations$organization$home$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get createOrg => 'Create organization';
	@override String get orgNameLabel => 'Organization name (1-200 characters)';
	@override String createFailedWith({required Object msg, required Object code}) => 'Creation failed: ${msg} (${code})';
	@override String get createSubmittedPendingReview => 'Submitted. Pending operations review; the enterprise becomes usable once approved';
	@override String get tabOrg => 'Organizations';
	@override String get myInvitations => 'My invitations';
	@override String get emptyHint => 'You haven\'t joined any organization yet\nPull down to refresh, or tap the top-right button to create one';
}

// Path: organization.detail
class _Translations$organization$detail$en_US extends Translations$organization$detail$zh_CN {
	_Translations$organization$detail$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get leaveOrg => 'Leave organization';
	@override String get leaveOrgBody => 'Leaving revokes access to this organization’s directory, groups, channels and files. Organization files are retained. An invitation is required to rejoin.';
	@override String get leaveFailed => 'Unable to leave';
	@override String get leaveOwnerHint => 'Transfer organization ownership before leaving';
	@override String get leaveCleanupFailed => 'You have left, but local preferences could not be cleared. Restart and verify your selected space';
	@override String get title => 'Organization details';
	@override String get notFound => 'Organization not found';
	@override String get archiveOrg => 'Archive organization';
	@override String get archiveConfirmBody => 'Once archived, the organization becomes read-only; all write operations fail closed, and only restore can unlock it. Members and data will not be deleted.';
	@override String get restoreOrg => 'Restore organization';
	@override String get restoreConfirmBody => 'Once restored, the organization returns to the active state and write access is reopened.';
	@override String get confirmRestore => 'Confirm restore';
	@override String get restoreFailed => 'Restore failed';
	@override String get archiveFailed => 'Archive failed';
	@override String get renameOrgTitle => 'Rename organization';
	@override String get renameOrgLabel => 'Organization name (1-200 characters)';
	@override String get renameAction => 'Rename';
	@override String get renameFailed => 'Rename failed';
	@override String get deletionPreflight => 'Account deletion preflight';
	@override String get deletionPreflightDesc => 'See which dependency domains are blocking this account\'s deletion';
	@override String observedAt({required Object ts}) => 'Observed at: ${ts}';
	@override String factDomains({required Object domains}) => 'Covered dependency domains: ${domains}';
	@override String get noBlockers => 'No blockers';
	@override String get blockers => 'Blockers:';
	@override String get factUnavailable => 'Dependency domain facts unavailable; deletion preflight rejected (fail-closed)';
	@override String preflightFailed({required Object msg, required Object code}) => 'Preflight failed: ${msg} (${code})';
	@override String myRoleAndStatus({required Object role, required Object status}) => 'My role: ${role} · Status: ${status}';
	@override String get archivedBadge => 'Organization archived (read-only)';
	@override String get archivedHint => 'All write operations are rejected while archived; only restore is available';
	@override String defaultWsSet({required Object id}) => 'Default Workspace: ${id}';
	@override String get defaultWsUnset => 'Default Workspace: not set';
	@override String get defaultWsNote => 'A pointer fact only; does not represent any workspace membership';
	@override String get memberList => 'Members';
	@override String get memberListRestricted => 'Members (visible to owner/admin only)';
	@override String get invitationManage => 'Invitation management';
	@override String get invitationManageRestricted => 'Invitation management (owner/admin only)';
	@override String get deptEntry => 'Departments';
	@override String get deptEntryRestricted => 'Departments (management restricted to authorized roles)';
	@override String get more => 'More';
	@override String get archiveEntrySubtitle => 'Becomes read-only; can be restored anytime';
	@override String get restoreEntrySubtitle => 'Back to active';
}

// Path: organization.members
class _Translations$organization$members$en_US extends Translations$organization$members$zh_CN {
	_Translations$organization$members$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Members';
	@override String loadMoreFailed({required Object err}) => 'Failed to load more: ${err}';
	@override String get changeRole => 'Change role';
	@override String changeRoleBody({required Object name, required Object from, required Object to}) => 'The role of “${name}” will be changed from ${from} to ${to}.';
	@override String get confirmChange => 'Confirm change';
	@override String get changeRoleFailed => 'Role change failed';
	@override String get removeMember => 'Remove member';
	@override String removeMemberBody({required Object name}) => '“${name}” will be removed from this organization. Their account will not be deleted.';
	@override String get confirmRemove => 'Confirm removal';
	@override String get removeFailed => 'Removal failed';
	@override String get transferOwner => 'Transfer ownership';
	@override String transferOwnerBody({required Object name}) => 'An organization has exactly one owner (C04): confirm making “${name}” the owner.\nYou will be demoted to regular admin/member. This directly affects control of the organization.';
	@override String get confirmTransfer => 'Confirm transfer';
	@override String get transferFailed => 'Transfer failed';
	@override String get demoteToMember => 'Demote to member';
	@override String get promoteToAdmin => 'Promote to admin';
	@override String transferOwnerTo({required Object name}) => 'Transfer ownership to “${name}”';
	@override String get ownerCannotChangeHere => 'The owner cannot be changed here; use “Transfer ownership”';
	@override String get viewDetail => 'View profile';
	@override String get suspendMember => 'Suspend member';
	@override String suspendBody({required Object name}) => 'Suspend ${name}\'s access to this organization (effective immediately; personal account and other organizations unaffected). Can be restored at any time.';
	@override String get confirmSuspend => 'Confirm suspension';
	@override String get suspendFailed => 'Suspension failed';
	@override String get restoreMember => 'Restore member';
	@override String restoreBody({required Object name}) => 'Restore ${name}\'s access to this organization.';
	@override String get confirmRestoreMember => 'Confirm restore';
	@override String get restoreFailed => 'Restore failed';
	@override String get offboardMember => 'Offboard (final)';
	@override String offboardBody({required Object name}) => '${name} will be offboarded from this organization: removed is final and irreversible; rejoining requires a new invitation.';
	@override String get confirmOffboard => 'Confirm offboarding';
	@override String get offboardFailed => 'Offboarding failed';
	@override String get empty => 'No members yet';
}

// Path: organization.invitations
class _Translations$organization$invitations$en_US extends Translations$organization$invitations$zh_CN {
	_Translations$organization$invitations$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get inviteMember => 'Invite member';
	@override String get invitationCreated => 'Invitation created';
	@override String get tokenOnceNotice => 'The claim token is shown only once. Copy it now and share it with the recipient out-of-band:';
	@override String get tokenCopied => 'Token copied';
	@override String get copyToken => 'Copy token';
	@override String inviteFailed({required Object msg, required Object code}) => 'Invitation failed: ${msg} (${code})';
	@override String get acceptTitle => 'Accept invitation';
	@override String acceptBody({required Object orgId}) => 'You will join organization ${orgId}.\nThe invitation is one-time only; membership is subject to the server.';
	@override String get confirmAccept => 'Accept';
	@override String get acceptFailed => 'Failed to accept';
	@override String get rejectTitle => 'Reject invitation';
	@override String get rejectBody => 'Once rejected, the invitation enters a terminal state and can no longer be accepted.';
	@override String get confirmReject => 'Confirm rejection';
	@override String get rejectFailed => 'Failed to reject';
	@override String get revokeTitle => 'Revoke invitation';
	@override String get revokeBody => 'Once revoked, the invitation enters a terminal state and the target user can no longer accept it with the token.';
	@override String get confirmRevoke => 'Confirm revocation';
	@override String get revokeFailed => 'Failed to revoke';
	@override String get myInvitations => 'My invitations';
	@override String get manageInvitations => 'Invitation management';
	@override String get createInvitation => 'Create invitation';
	@override String get empty => 'No invitations';
	@override String get emptyRecord => 'No invitation records';
	@override String orgLine({required Object orgId}) => 'Organization ${orgId}';
	@override String invitationLine({required Object invitationId}) => 'Invitation ${invitationId}';
	@override String targetLine({required Object targetUserId, required Object subtitle}) => 'Target ${targetUserId} · ${subtitle}';
	@override String get acceptNotice => 'Tap an invitation to accept it directly — no token needed;\nafter acceptance, membership is subject to the server.';
	@override String get revokeAction => 'Revoke';
	@override String get acceptAction => 'Accept invitation';
	@override String get rejectAction => 'Reject';
}

// Path: organization.departments
class _Translations$organization$departments$en_US extends Translations$organization$departments$zh_CN {
	_Translations$organization$departments$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Department management';
	@override String statusLine({required Object status}) => 'Status: ${status}';
	@override String memberUidLine({required Object userId}) => 'Member ${userId}';
	@override String get viewForbiddenDetail => 'Not allowed to view this department (active members of this organization only)';
	@override String get viewForbidden => 'No access (active members of this organization only)';
	@override String loadFailedWith({required Object msg, required Object code}) => 'Failed to load department: ${msg} (${code})';
	@override String loadFailed({required Object err}) => 'Failed to load department: ${err}';
	@override String get createSubHere => 'Create sub-department here';
	@override String get movePickParent => 'Move (choose new parent)';
	@override String get addMemberByUid => 'Add member (by UID)';
	@override String get archiveDept => 'Archive department';
	@override String get createRootDept => 'Create root department';
	@override String get deptNameLabel => 'Department name';
	@override String createUnder({required Object parent}) => 'Create under “${parent}”';
	@override String get renameDept => 'Rename department';
	@override String get newNameLabel => 'New name';
	@override String get renameFailed => 'Rename failed';
	@override String get moveDept => 'Move department';
	@override String get rootLevel => 'Organization root';
	@override String get moveFailed => 'Move failed';
	@override String get addDeptMember => 'Add department member';
	@override String archiveConfirmBody({required Object name}) => 'Once “${name}” is archived, the department becomes read-only (memberships are kept).';
	@override String get archiveFailed => 'Archive failed';
	@override String get emptyWithHint => 'No departments yet — tap the top-right button to create one';
	@override String get empty => 'No departments';
	@override String get emptySubtitle => 'Multi-membership model: one member may belong to multiple departments; department members must first be members of this organization.';
	@override String get casConflictHint => 'The department was modified concurrently; the latest tree has been refreshed, please retry.';
	@override String expandNode({required Object name}) => 'Expand "${name}"';
	@override String collapseNode({required Object name}) => 'Collapse "${name}"';
	@override String removeMemberUid({required Object userId}) => 'Remove member ${userId}';
	@override String removeMemberConfirm({required Object userId, required Object name}) => 'Member ${userId} will be removed from "${name}". Their organization membership and roles in other departments are unaffected (multi-membership model).';
	@override String get removeMemberFailed => 'Failed to remove department member';
	@override String get confirmRemoveMember => 'Confirm removal';
	@override String setDeptAdmin({required Object userId}) => 'Set ${userId} as department admin';
	@override String unsetDeptAdmin({required Object userId}) => 'Revoke department admin from ${userId}';
	@override String get setAdminFailed => 'Failed to set department admin';
	@override String get memberGovernActions => 'Member governance actions';
}

// Path: organization.picker
class _Translations$organization$picker$en_US extends Translations$organization$picker$zh_CN {
	_Translations$organization$picker$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Switch enterprise';
	@override String get switchEnterprise => 'Switch enterprise';
	@override String get switchFailed => 'Switch failed';
	@override String get switchFailedRecovered => 'Switch failed; previous selection restored';
	@override String get noneSelected => 'No enterprise selected';
	@override String get emptyHint => 'You have not joined any enterprise yet.\nTap "Join enterprise" below and enter the invite code';
	@override String get joinEnterprise => 'Join enterprise';
	@override String get joinOrgIdLabel => 'Enterprise ID';
	@override String get joinOrgIdHint => 'Provided by an enterprise admin (numeric ID)';
	@override String get joinOrgIdInvalid => 'Enter a valid enterprise ID (numeric)';
	@override String get joinCodeLabel => 'Enterprise invite code';
	@override String get joinSubmit => 'Join';
	@override String get joinInvalidCode => 'The enterprise invite code is invalid or revoked';
	@override String get joinExpiredCode => 'The enterprise invite code has expired';
	@override String joinFailed({required Object msg}) => 'Join failed: ${msg}';
	@override String get joinScanQr => 'Scan QR code';
	@override String get joinCodeOnlyHint => 'Enter the 8-character invite code';
	@override String get joinConfirmTitle => 'Confirm joining';
	@override String joinConfirmWith({required Object name}) => 'You are about to join "${name}"';
	@override String joinConfirmWithRole({required Object name, required Object role}) => 'Join "${name}" as ${role}?';
	@override String get joinRoleMember => 'Regular member';
	@override String get joinRoleAdmin => 'Admin';
	@override String get joinConfirmSubmit => 'Confirm';
	@override String get joinBack => 'Back';
	@override String get joinQrHint => 'Aim at the enterprise invite QR code to join';
	@override String get joinQrInvalid => 'Not a valid enterprise invite QR code';
}

// Path: organization.inviteColleagues
class _Translations$organization$inviteColleagues$en_US extends Translations$organization$inviteColleagues$zh_CN {
	_Translations$organization$inviteColleagues$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Invite colleagues';
	@override String get tabInvite => 'Invite';
	@override String get tabPossible => 'Possible colleagues';
	@override String get wechatInvite => 'Invite via WeChat';
	@override String get wechatInviteHint => 'Send the invite code to WeChat friends; they join via imboy';
	@override String get faceToFace => 'Invite face to face';
	@override String get faceToFaceHint => 'Colleagues scan the QR code or enter the invite code';
	@override String get fromWechatGroup => 'Add from WeChat groups';
	@override String get fromWechatGroupHint => 'Share the invite code to a WeChat group for colleagues to join';
	@override String shareText({required Object orgName, required Object code, required Object inviteUrl}) => '${orgName} invites you to join imboy\nInvite code: ${code} (valid for 7 days)\nJoin via link: ${inviteUrl}\nOpen the imboy app and enter the code under Directory > Join organization';
	@override String get shareToWechat => 'Share invite to WeChat';
	@override String get copyInviteCode => 'Copy invite code';
	@override String get codeValidityHint => 'The invite code is valid for 7 days; regenerating invalidates the old code immediately';
	@override String get possibleLoadFailed => 'Failed to load possible colleagues, please retry';
	@override String get revokeFailed => 'Failed to revoke, please retry later';
	@override String get guideCodeMissing => 'No active invite code yet; ask an enterprise admin to generate one first';
	@override String get possibleEmptyCta => 'Invite colleagues';
	@override String get codeLoadFailed => 'Failed to load the invite code, please retry';
	@override String get codeMissingHint => 'No active invite code yet; generate one to share';
	@override String get generateCode => 'Generate code';
	@override String get generateForbidden => 'Only enterprise admins can generate the invite code';
	@override String get possibleEmpty => 'No pending colleagues';
	@override String get possibleEmptyHint => 'Invite your colleagues to join';
	@override String invitedBy({required Object name}) => 'Invited by ${name}';
	@override String invitedAt({required Object time}) => 'Invited at ${time}';
	@override String get revoke => 'Revoke';
	@override String get revokeTitle => 'Revoke invitation';
	@override String revokeBody({required Object name}) => 'Revoke the invitation for "${name}"?';
	@override String get revoked => 'Invitation revoked';
	@override String get groupStep1 => 'Share the invite code to your WeChat group';
	@override String get groupStep2 => 'Colleagues copy the code and open the imboy app';
	@override String get groupStep3 => 'Enter the code under Directory > Join organization';
	@override String codeLabelWith({required Object code}) => 'Invite code: ${code}';
}

// Path: organization.inviteQr
class _Translations$organization$inviteQr$en_US extends Translations$organization$inviteQr$zh_CN {
	_Translations$organization$inviteQr$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get orgQrcode => 'Enterprise QR code';
	@override String get title => 'Invite members';
	@override String get entryHint => 'Show the QR code or share the invite code; others join by scanning or typing';
	@override String get scanHint => 'Others scan this code with the imboy scanner to join this enterprise';
	@override String get codeLabel => 'Enterprise invite code';
	@override String expiresWith({required Object date}) => 'Valid until ${date}';
	@override String get generate => 'Generate invite code';
	@override String get generateFirst => 'No active invite code yet. A generated code is valid for 7 days; others can join by scanning or entering it.';
	@override String get regenerate => 'Regenerate';
	@override String get regenerateTitle => 'Regenerate invite code?';
	@override String get regenerateBody => 'The current code will be revoked immediately; QR codes and codes already shared will stop working.';
	@override String get generateFailed => 'Failed to generate the invite code, try again later';
	@override String get loadFailed => 'Failed to load the invite code';
	@override String get notAdmin => 'Only the enterprise Owner/Admin can manage invite codes';
	@override String get copyCode => 'Copy code';
	@override String get copied => 'Invite code copied';
	@override String get inviteDisabledPending => 'The enterprise is pending review; members can be invited once approved';
}

// Path: organization.directory
class _Translations$organization$directory$en_US extends Translations$organization$directory$zh_CN {
	_Translations$organization$directory$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get currentMembersSection => 'Direct members';
	@override String get structureSection => 'Organization structure';
	@override String get title => 'Directory';
	@override String get deptSection => 'Departments';
	@override String get allMembersSection => 'All members';
	@override String get membersRestricted => 'The full member list is visible to enterprise admins only; expand a department to see its members.';
	@override String get imProfileEntry => 'View IM profile';
	@override String get myDepartmentsSection => 'My departments';
	@override String get membersSection => 'Members';
	@override String memberCountWith({required Object count}) => '${count} members';
	@override String get searchHint => 'Search departments or members';
	@override String get emptyDepartments => 'No sub-departments';
	@override String get emptyMembers => 'No members';
	@override String get emptySearch => 'No matches';
	@override String get switchVerifyFailed => 'Target organization unavailable or you are no longer a member';
	@override String get switchShellFailed => 'Failed to load workspaces of the new organization';
	@override String get inviteColleaguesRow => 'Invite colleagues...';
	@override String memberTotal({required Object count}) => '${count} members in total';
}

// Path: organization.memberDetail
class _Translations$organization$memberDetail$en_US extends Translations$organization$memberDetail$zh_CN {
	_Translations$organization$memberDetail$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get roleLabel => 'Enterprise role';
	@override String get roleRestricted => 'Visible to enterprise admins only';
	@override String get accountLabel => 'Login account';
	@override String get joinedLabel => 'Joined';
	@override String get workspacesTitle => 'Authorized workspaces';
	@override String get workspacesEmpty => 'This member has no workspace in this enterprise yet';
	@override String get workspacesFailed => 'Failed to load authorized workspaces';
}

// Path: organization.manage
class _Translations$organization$manage$en_US extends Translations$organization$manage$zh_CN {
	_Translations$organization$manage$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get renameWorkspace => 'Rename workspace';
	@override String renameWorkspaceTitle({required Object name}) => 'Rename "${name}"';
	@override String get wsMembersEntry => 'Manage members';
	@override String get renameGroup => 'Rename';
	@override String renameGroupTitle({required Object name}) => 'Rename "${name}"';
	@override String get groupGovernance => 'Members & roles';
	@override String get renameChannel => 'Rename';
	@override String get channelAdmins => 'Admins';
	@override String get channelSubscribersEntry => 'Subscribers';
	@override String get entry => 'Enterprise management';
	@override String get entryRestricted => 'Enterprise management (admins only)';
	@override String get title => 'Enterprise management';
	@override String get orgNotFound => 'Enterprise not found, or you cannot view it';
	@override String roleLine({required Object role}) => 'My role: ${role}';
	@override String get readOnlyHint => 'Read-only facts; management actions require owner/admin';
	@override String get workspaceOwnerHint => 'Only workspaces you own are shown; organization-level actions (create workspace, set default) require the organization owner or an admin.';
	@override String get forbiddenTitle => 'No management permission';
	@override String get forbiddenBody => 'Enterprise management is limited to the owner and admins. Ask an admin to adjust your role if you need access.';
	@override String get workspaceSection => 'Workspaces';
	@override String get createWorkspace => 'New workspace';
	@override String get workspaceNameHint => 'Workspace name';
	@override String get workspaceEmpty => 'No workspaces yet';
	@override String get workspaceEmptyHint => 'You have not joined a workspace in this enterprise yet. Create one from the top-right action.';
	@override String get workspaceScopeNote => 'Only workspaces you have joined are listed; other workspaces in this enterprise do not appear.';
	@override String get defaultBadge => 'Default workspace';
	@override String get notDefaultBadge => 'Not default';
	@override String get archivedBadge => 'Archived';
	@override String get ownerBadge => 'I am the owner';
	@override String get memberBadge => 'I am a member';
	@override String get setDefault => 'Set as default workspace';
	@override String get archiveWorkspace => 'Archive workspace';
	@override String archiveWorkspaceTitle({required Object name}) => 'Archive 「${name}」?';
	@override String get archiveWorkspaceBody => 'An archived workspace becomes read-only and its groups and channels stop accepting writes. If it is the enterprise default workspace, set a replacement first. Archiving can be undone.';
	@override String get restoreWorkspace => 'Restore workspace';
	@override String get resourceSection => 'Groups and channels';
	@override String get resourceNeedsWorkspace => 'A workspace is required before managing groups and channels.';
	@override String resourceLoadFailed({required Object err}) => 'Load failed: ${err}';
	@override String get retry => 'Retry';
	@override String get groupSection => 'Enterprise groups';
	@override String get createGroup => 'New group';
	@override String get creationRecoveryUnavailable => 'Creation result unknown, retry later';
	@override String groupCreatedRenamePending({required Object gid}) => 'Group created (ID: ${gid}); name was not saved';
	@override String get groupNameHint => 'Group name';
	@override String get groupEmpty => 'No enterprise groups yet';
	@override String groupMembers({required Object count}) => '${count} members';
	@override String get dissolveGroup => 'Dissolve group';
	@override String dissolveGroupTitle({required Object name}) => 'Dissolve 「${name}」?';
	@override String get dissolveGroupBody => 'Dissolving cannot be undone. Membership ends, but message history and audit records are kept.';
	@override String get channelSection => 'Enterprise channels';
	@override String get createChannel => 'New channel';
	@override String get channelNameHint => 'Channel name';
	@override String get channelPolicyNote => 'Enterprise channels are always free and non-public: they never appear in public discovery, and members subscribe through the workspace.';
	@override String get channelEmpty => 'No enterprise channels yet';
	@override String channelSubscribers({required Object count}) => '${count} subscribers';
	@override String get createChannelFailed => 'Failed to create the channel';
	@override String get archiveChannel => 'Archive channel';
	@override String archiveChannelTitle({required Object name}) => 'Archive 「${name}」?';
	@override String get archiveChannelBody => 'An archived channel leaves all public surfaces and members no longer see it. Archiving can be undone.';
	@override String get restoreChannel => 'Restore';
	@override String get archivedChannelSection => 'Archived channels';
}

// Path: organization.contactEntry
class _Translations$organization$contactEntry$en_US extends Translations$organization$contactEntry$zh_CN {
	_Translations$organization$contactEntry$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get browserEntry => 'Open directory';
	@override String get loadFailed => 'Failed to load organization info';
}

// Path: organization.hub
class _Translations$organization$hub$en_US extends Translations$organization$hub$zh_CN {
	_Translations$organization$hub$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get sectionResources => 'Organization resources';
	@override String get sectionAdmin => 'Admin area';
	@override String get zoneMembers => 'Members';
	@override String get zoneMembersDesc => 'Directory · browse by department';
	@override String get zoneDepartments => 'Departments';
	@override String get zoneDepartmentsDesc => 'Department directory and hierarchy';
	@override String get zoneGroups => 'Groups';
	@override String get zoneGroupsDesc => 'Org groups · via admin console';
	@override String get zoneChannels => 'Channels';
	@override String get zoneChannelsDesc => 'Org channels · via admin console';
	@override String get zoneTools => 'Tools';
	@override String get zoneToolsDesc => 'Workspaces · projects and collaboration';
	@override String get zoneOrgTools => 'Enterprise tools';
	@override String get zoneOrgToolsDesc => 'Workspaces, projects and tasks authorized in this enterprise';
	@override String get adminMembers => 'Member governance';
	@override String get adminMembersDesc => 'Roles · remove members';
	@override String get adminInvitations => 'Invitation management';
	@override String get adminInvitationsDesc => 'Create and revoke invitations';
	@override String get adminManage => 'Organization admin';
	@override String get adminManageDesc => 'Workspaces · groups · channels';
	@override String get adminCsGovernance => 'Support governance';
	@override String get adminCsGovernanceDesc => 'Seat quota · seat suspend/resume';
}

// Path: organization.wsMembers
class _Translations$organization$wsMembers$en_US extends Translations$organization$wsMembers$zh_CN {
	_Translations$organization$wsMembers$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String title({required Object ws}) => 'Workspace members · ${ws}';
	@override String get invite => 'Invite members';
	@override String get inviteHint => 'Pick contacts via the existing wizard (workspace owner only)';
	@override String get readOnlyHint => 'Read-only view; write actions are limited to the workspace owner.';
	@override String memberCount({required Object count}) => 'Members ${count}';
	@override String get notFound => 'Workspace not found or not visible to you';
	@override String get roleOwner => 'Owner';
	@override String get roleMember => 'Member';
	@override String get roleGuest => 'Guest';
	@override String get changeRole => 'Change role';
	@override String get setRoleMember => 'Set as member';
	@override String get setRoleGuest => 'Set as guest';
	@override String get transferOwner => 'Transfer owner';
	@override String transferOwnerTitle({required Object name}) => 'Transfer owner of "${name}"?';
	@override String get transferOwnerBody => 'After the transfer you are no longer the workspace owner; governance rights move to the new owner, who can transfer back.';
	@override String get removeMember => 'Remove member';
	@override String removeTitle({required Object name}) => 'Remove "${name}"?';
	@override String get removeBody => 'The member leaves this workspace; if they still own projects or have open tasks, the server rejects and lists the conflicts.';
	@override String get archivedReadOnly => 'Workspace archived: governance writes are disabled by the server.';
}

// Path: organization.tools
class _Translations$organization$tools$en_US extends Translations$organization$tools$zh_CN {
	_Translations$organization$tools$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enterprise tools';
	@override String titleWithOrg({required Object name}) => '${name} · Enterprise tools';
	@override String get scopeNote => 'Only workspaces you joined in this enterprise and their projects are listed; tasks and milestones live in the project detail page.';
	@override String get archivedNote => 'Enterprise archived: the tools area is read-only.';
	@override String get workspaceEmpty => 'No joined workspaces';
	@override String get workspaceEmptyHint => 'Workspaces in this enterprise that you have not joined do not appear here.';
	@override String projectCount({required Object count}) => 'Projects ${count}';
	@override String get projectsEmpty => 'No projects yet';
	@override String projectsError({required Object err}) => 'Failed to load projects: ${err}';
	@override String get moreInWorkspaceShell => 'Browse all workspaces';
	@override String get moreInWorkspaceShellHint => 'Open the global workspace switcher (cross-enterprise).';
}

// Path: organization.chart
class _Translations$organization$chart$en_US extends Translations$organization$chart$zh_CN {
	_Translations$organization$chart$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get zoomIn => 'Zoom in';
	@override String get zoomOut => 'Zoom out';
	@override String get fit => 'Fit to window';
	@override String get expand => 'Expand departments';
	@override String get collapse => 'Collapse departments';
	@override String get gestureHint => 'Drag to pan · Pinch to zoom';
	@override String directMembers({required Object count}) => '${count} direct members';
}

// Path: organization.experienceUi
class _Translations$organization$experienceUi$en_US extends Translations$organization$experienceUi$zh_CN {
	_Translations$organization$experienceUi$en_US._(TranslationsEnUs root) : this._root = root, super.internal(root);

	final TranslationsEnUs _root; // ignore: unused_field

	// Translations
	@override String get switchSpace => 'Switch space';
	@override String get personalSpace => 'Personal space';
	@override String get enterpriseSpaces => 'Enterprise spaces';
	@override String get currentSpace => 'Current space';
	@override String get enterpriseInfo => 'Enterprise info';
	@override String get collaborationSpace => 'Collaboration spaces';
	@override String get groupContent => 'Group content';
	@override String get groupCollaboration => 'Group collaboration';
	@override String get defaultWorkspace => 'Default workspace';
	@override String get defaultAvailable => 'Configured';
	@override String get defaultUnknown => 'Temporarily unavailable';
	@override String get defaultHint => 'Join the workspace to access it. The default setting does not grant access.';
	@override String get accountCheck => 'Account deletion checks';
	@override String workspaceContext({required Object name}) => 'Workspace: ${name}';
	@override String get noIntro => 'No description';
	@override String get talkRecordPersonalPendingTitle => 'Personal conversation records need attention';
	@override String get talkRecordPersonalPendingBody => 'Resolve your personal conversation records, then check deletion requirements again.';
	@override String get talkRecordCleanupPendingTitle => 'Recording files are still being cleaned up';
	@override String get talkRecordCleanupPendingBody => 'The record is deleted but file cleanup is incomplete. View current progress. Retention and processing safeguards cannot be bypassed.';
	@override String get talkRecordOrganizationOwnerPendingTitle => 'Enterprise record responsibility needs transfer';
	@override String get talkRecordOrganizationOwnerPendingBody => 'Transfer management responsibility first. A transfer does not automatically remove historical identity references.';
	@override String get talkRecordRetainedIdentityPendingTitle => 'Historical identity references need review';
	@override String get talkRecordRetainedIdentityPendingBody => 'Historical records still reference this identity, so account deletion cannot complete yet. A transfer may not resolve these references.';
	@override String get openPersonalTalkRecords => 'View personal conversation records';
	@override String get viewTalkRecordCleanup => 'View cleanup progress';
	@override String get cleanupRecordLabel => 'Record';
	@override String get cleanupResourcesTruncated => 'Only the first 20 are shown. Refresh after resolving them to check for more.';
	@override String get unknownBlockerTitle => 'More items need attention';
}

/// The flat map containing all translations for locale <en-US>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEnUs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.account' => 'Account',
			'account.accountSecurity' => 'Account security',
			'account.avatar' => 'Avatar',
			'account.accountSecurityEnhance' => 'Enhance account security',
			'account.bindMobile' => 'Bind phone number',
			'account.bindMobileFor' => 'For login, password recovery, and receiving important notifications',
			'account.linkEmail' => 'Link email',
			'account.linkEmailFor' => 'For login, identity verification, and receiving bills',
			'account.codeSentToEmail' => 'Verification code sent to email',
			'account.codeSentToMobile' => 'Verification code sent to mobile',
			'account.currentDevice' => 'Current device',
			'account.deviceAvailableSpace' => 'Device available space',
			'account.deviceList' => 'Device list',
			'account.deviceName' => 'Device name',
			'account.deviceType' => 'Device type',
			'account.deviceUsedSpace' => 'Device used space',
			'account.siteQuotaRemaining' => 'Remaining quota',
			'account.email' => 'Email',
			'account.forgotPassword' => 'Forgot password?',
			'account.gender' => 'Gender',
			'account.groupQrcode' => 'Group QR code',
			'account.hintLoginAccount' => 'Account/Email',
			'account.logOut' => 'Log out',
			'account.areYouSureLogOut' => 'Are you sure you want to log out?',
			'account.login' => 'Login',
			'account.loginDeviceManagement' => 'Login device management',
			'account.loginEmail' => 'Login email',
			'account.logoutAccount' => 'Delete account',
			'account.logoutPendingBanner' => ({required Object date}) => 'Deletion request submitted, expected by ${date}',
			'account.logoutPendingHeader' => 'DELETION REQUEST STATUS',
			'account.logoutCancelRequest' => 'Cancel deletion request',
			'account.logoutCancelledNote' => 'Deletion request cancelled',
			'account.logoutRetainedHeader' => 'DATA RETENTION',
			'account.logoutRetainedNote' => 'After deletion, audit logs and financial records are retained as required by law and anonymised; owned groups, workspaces and channels are transferred to a successor member first',
			'account.mobile' => 'Mobile',
			'account.mobileQuickLogin' => 'Quick login',
			'account.myAccount' => 'My account',
			'account.myQrcode' => 'My QR code',
			'account.newPassword' => 'New password',
			'account.newlyRegisteredPeople' => 'Newly registered',
			'account.nickname' => 'Nickname',
			'account.nicknameHint' => 'Please enter nickname',
			'account.password' => 'Password',
			'account.recoverPassword' => 'Reset password',
			'account.birthday' => 'Birthday',
			'account.region' => 'Region',
			'account.retypePassword' => 'Re-enter password',
			'account.scanQrCode' => 'Scan QR code',
			'account.setNickname' => 'Set nickname',
			'account.signature' => 'Signature',
			'account.signup' => 'Sign Up',
			'account.sourceQrcode' => 'Added by scanning',
			'account.changeEmail' => 'Change email',
			'account.bindEmail' => 'Bind email',
			'account.currentEmail' => 'Current email',
			'account.setPassword' => 'Set password',
			'account.setLoginPassword' => 'Set login password',
			'account.enhanceAccountSecurity' => 'Enhance account security',
			'account.passwordLengthRequirement' => 'Password length is 4-32 characters',
			'account.passwordMinLength' => ({required Object min}) => 'Password must be at least ${min} characters',
			'account.pleaseEnterPassword' => 'Please enter password',
			'account.changeMobile' => 'Change mobile number',
			'account.currentMobile' => 'Current mobile number',
			'account.newMobile' => 'New mobile number',
			'account.enterMobileHint' => 'Please enter mobile number',
			'account.privacyLogoutAccount' => 'Delete account',
			'account.wallet' => 'Wallet',
			'account.changeLoginPassword' => 'Change login password',
			'account.otherDevice' => 'Other Device',
			'account.loginPassword' => 'Login Password',
			'account.loginPasswordDesc' => 'Used to login IMBoy account',
			'account.oldPassword' => 'Old Password',
			'account.enterOldPassword' => 'Please enter old password',
			'account.enterNewPassword' => 'Please enter new password',
			'account.enterNewPasswordAgain' => 'Please enter new password again',
			'account.myQRCode' => 'My QR Code',
			'account.profile' => 'Profile',
			'account.setGender' => 'Set Gender',
			'account.setBirthday' => 'Set Birthday',
			'account.nicknameRules' => '• 2-24 characters • Not just whitespace or emojis • No sensitive words • Updates apply to all chats',
			'account.refreshDeviceKey' => 'Refresh Device Key',
			'account.refreshDeviceKeyHint' => 'If messages cannot be decrypted, click to refresh keys',
			'account.refreshingDeviceKey' => 'Refreshing device key...',
			'account.deviceKeyRefreshed' => 'Device key refreshed',
			'account.rechargeTitle' => 'Top Up',
			'account.rechargeAmountHint' => 'Enter amount (CNY), ¥0.01 to ¥10,000',
			'account.rechargeAmountExample' => 'e.g. 100',
			'account.e2eeDeviceIdLabel' => 'Device ID',
			'account.webQRLoginTitle' => 'Scan to Login',
			'account.webQRLoginHint' => 'Scan the QR code with ImBoy on your phone',
			'account.webSwitchToPassword' => 'Login with account and password',
			'account.webPasswordLoginTitle' => 'Account Login',
			'account.webAccountHint' => 'Enter account / phone / email',
			'account.webPasswordHint' => 'Enter password',
			'account.pleaseRelogin' => 'Please log in again',
			'account.otherLoginMethods' => 'Other sign-in methods',
			'account.alipaySim.selectMethod' => 'Select Payment Method',
			'account.alipaySim.confirmPay' => 'Confirm Payment',
			'account.alipaySim.enterPassword' => 'Enter Payment Password',
			'account.alipaySim.alipaySuccess' => 'Payment Successful',
			'account.alipaySim.huabei' => 'Huabei Installments',
			'account.alipaySim.energy' => 'Succeeded to obtain 5g Green Energy',
			'account.alipaySim.storeName' => 'InfoTech Flagship Store',
			'account.alipaySim.paymentAmount' => 'Amount: ',
			'account.alipaySim.balanceSource' => 'Account Balance',
			'account.payCancelled' => 'Payment cancelled',
			'account.payMethodTitle' => 'Select Payment Method',
			'account.payMethodAlipay' => 'Alipay',
			'account.payMethodWechat' => 'WeChat Pay',
			'account.payMethodWallet' => 'Wallet Balance',
			'account.payMethodMock' => 'Mock payment (development environment)',
			'account.payMethodComingSoon' => 'This payment method is coming soon. Stay tuned!',
			'account.bindAlipay' => 'Link Alipay',
			'account.unbindAlipay' => 'Unlink',
			'account.confirmUnbindAlipay' => 'Confirm unlink',
			'account.loginHistoryTitle' => 'Login history',
			'account.loginHistorySelected' => ({required Object account}) => 'Selected account: ${account}',
			'account.loginHistoryChooseToClear' => 'Select a saved account before clearing its data',
			'account.loginHistoryClear' => 'Clear selected account data on this device',
			'account.loginHistoryClearTitle' => 'Clear this account’s device data?',
			'account.loginHistoryClearConfirm' => 'Confirm clearing',
			'account.loginHistoryClearBody' => ({required Object account}) => 'Clear all local data for “${account}” on this device? You will need to sign in again after clearing. The account and its data on the server will not be deleted.',
			'account.loginHistoryClearFailed' => 'Cleanup incomplete',
			'account.loginHistoryIdentityUnavailable' => 'Sign in to this account once, then sign out and try again. This older history entry cannot reliably identify the account, so no data was cleared.',
			'account.loginHistoryCleanupBusy' => 'Sign out of the current account and wait for any sign-in or cleanup operation to finish, then try again.',
			'account.loginHistorySharedData' => 'This account shares local data with another sign-in environment and cannot currently be cleared separately.',
			'account.loginHistoryOwnershipUnavailable' => 'This device has older shared data whose account ownership cannot be determined. No data was cleared. To avoid affecting other accounts, address the older data before trying again.',
			'account.switchAccount' => 'Switch account',
			'agent.plazaTitle' => 'AI Assistants',
			'agent.transparencyBanner' => 'Everyone here is an AI assistant, clearly labeled as such. In encrypted chats, there are only real people.',
			'agent.searchHint' => 'Search assistants',
			'agent.emptyTitle' => 'No AI assistants yet. Check back later.',
			'agent.searchEmpty' => 'No matching assistants',
			'agent.sendMessage' => 'Message',
			'agent.badgeAi' => 'AI',
			'agent.badgeOfficial' => 'Official',
			'agent.badgeAiA11y' => 'AI assistant',
			'agent.badgeOfficialA11y' => 'Official account',
			'agent.legacyBotMigrated' => 'This bot entry has been upgraded. Chat with AI assistants in the plaza instead',
			'agent.legacyBotGoPlaza' => 'Go to Assistant Plaza',
			'agentTask.title' => 'AI Tasks',
			'agentTask.working' => 'Running',
			'agentTask.submitted' => 'Submitted',
			'agentTask.progress' => 'In Progress',
			'agentTask.completed' => 'Completed',
			'agentTask.failed' => 'Failed',
			'agentTask.cancelled' => 'Cancelled',
			'agentTask.awaitingApproval' => 'Awaiting Approval',
			'agentTask.approve' => 'Approve',
			'agentTask.reject' => 'Reject',
			'appeal.title' => 'Enforcement & Appeals',
			'appeal.actionsSection' => 'Actions on me',
			'appeal.actionsEmpty' => 'No enforcement actions',
			'appeal.appealsSection' => 'My appeals',
			'appeal.appealsEmpty' => 'No appeals submitted',
			'appeal.dialogTitle' => 'Submit an appeal',
			'appeal.reasonPlaceholder' => 'Explain your reason (required)',
			'appeal.submit' => 'Submit appeal',
			'appeal.submitFailed' => 'Failed to submit appeal',
			'appeal.appealedTag' => 'Appealed',
			'appeal.appealableTag' => 'Appealable',
			'appeal.actionWarning' => 'Warning',
			'appeal.actionGroupMute' => 'Group mute',
			'appeal.actionGroupKick' => 'Removed from group',
			'appeal.actionReject' => 'Content rejected',
			'appeal.actionAccountRestrict' => 'Account restricted',
			'appeal.actionContentRemoval' => 'Content removed',
			'appeal.statusPending' => 'Under review',
			'appeal.statusAccepted' => 'Overturned',
			'appeal.statusRejected' => 'Upheld',
			'appeal.allClearTitle' => 'All clear',
			'appeal.allClearSubtitle' => 'No enforcement actions on you, and no appeals needed.',
			'attachmentManager.title' => 'Attachments',
			'attachmentManager.centerHint' => 'Find authorized group, channel and conversation attachments in this workspace.',
			'attachmentManager.allGroups' => 'All groups',
			'attachmentManager.allChannels' => 'All channels',
			'attachmentManager.allPeople' => 'All uploaders',
			'attachmentManager.personSearch' => 'Uploader name, account or ID',
			'attachmentManager.dateRange' => 'Date range',
			'attachmentManager.clearFilters' => 'Clear filters',
			'attachmentManager.personalTitle' => 'On-device attachments',
			'attachmentManager.enterpriseTitle' => 'Enterprise attachments',
			'attachmentManager.personalHint' => 'Find attachments in local chat history. Tap a file to return to its source message.',
			'attachmentManager.personalBoundary' => 'Local availability is not a cloud backup. Clearing cache keeps the message index; deleted chat history is not automatically restored. Encrypted content still requires available keys.',
			'attachmentManager.groupSource' => 'Group attachments',
			'attachmentManager.enterpriseHint' => 'Choose a group in the current workspace to browse its cloud files.',
			'attachmentManager.enterpriseBoundary' => 'Attachments marked enterprise retained remain in enterprise cloud storage after local cache or chat history cleanup. Source group, channel or conversation permissions still control access.',
			'attachmentManager.searchHint' => 'Search attachment names',
			'attachmentManager.searchGroupsHint' => 'Search groups',
			'attachmentManager.emptyLocal' => 'No locally viewable attachments',
			'attachmentManager.emptySearch' => 'No matching attachments',
			'attachmentManager.openSource' => 'View source message',
			'attachmentManager.loadMore' => 'Load more',
			'attachmentManager.localOnly' => 'Local message index',
			'attachmentManager.cacheConfirmTitle' => 'Clear temporary cache?',
			'attachmentManager.cacheConfirmBody' => 'Clear temporary downloads and previews without deleting chat history, encryption keys or enterprise cloud attachments. Some content must be downloaded again.',
			'attachmentManager.cacheFailed' => 'Could not clear cache. Try again.',
			'attachmentManager.cacheAction' => 'Clear temporary cache',
			'attachmentManager.storageHint' => 'Manage device usage here. Use on-device attachments to find and view files.',
			'attachmentManager.unavailableSource' => 'The source conversation no longer exists. This attachment cannot be opened safely.',
			'attachmentManager.moreFailed' => 'Could not load more. Retry.',
			'attachmentManager.loadFailed' => 'Couldn\'t load attachments. Tap to retry',
			'attachmentManager.resultCount' => ({required Object count}) => '${count} attachments',
			'attachmentManager.emptyHint' => 'Try a different keyword or filter',
			'attachmentManager.clearFiltersAction' => 'Clear filters',
			'attachmentManager.retryAction' => 'Retry',
			'attachmentManager.selectGroupTitle' => 'Select a group',
			'attachmentManager.selectChannelTitle' => 'Select a channel',
			'attachmentManager.enterpriseRetained' => 'Enterprise retained',
			'attachmentManager.enterpriseUnmanaged' => 'Retention not registered',
			'attachmentManager.sourceAll' => 'All sources',
			'attachmentManager.sourceGroups' => 'Groups',
			'attachmentManager.sourceChannels' => 'Channels',
			'attachmentManager.sourceTalkRecords' => 'Conversation records',
			'attachmentManager.talkRecordSourceHint' => 'Open the conversation record. Playback and export require record permissions.',
			'attachmentManager.organizationCenterHint' => 'Find authorized attachments in this organization, including conversation records without a workspace.',
			'attachmentManager.governanceAction' => 'Attachment governance',
			'attachmentManager.governancePurgeApproved' => 'Cleanup approved',
			'attachmentManager.governancePhysicalPending' => 'Approval does not mean the file has been deleted. Check its cleanup status for progress.',
			'attachmentManager.governanceRefreshConflict' => 'The record version changed. Refresh and review before submitting again.',
			'attachmentManager.governanceHoldReason' => 'Hold reason (up to 200 characters)',
			'attachmentManager.governanceExtendUntil' => 'Extend retention until',
			'attachmentManager.governancePurgeConfirm' => 'Approve cleanup for this attachment? This governance approval cannot be reversed. Cleanup still requires all reference, upload and processing safeguards to pass.',
			'attachmentManager.governanceHoldAction' => 'Set hold',
			'attachmentManager.governanceReleaseHoldAction' => 'Release hold',
			'attachmentManager.governanceExtendAction' => 'Extend retention',
			'attachmentManager.governancePurgeAction' => 'Approve cleanup',
			'billing.title' => 'Subscriptions',
			'billing.planPeriodMonthly' => 'Monthly',
			'billing.planPeriodYearly' => 'Yearly',
			'billing.subscribe' => 'Subscribe',
			'billing.currentPlan' => 'Current plan',
			'billing.noPlans' => 'No plans available yet. Stay tuned',
			'billing.loadFailed' => 'Failed to load. Pull down to retry',
			'billing.retry' => 'Retry',
			'billing.paySuccess' => 'Subscribed successfully',
			'billing.payFailed' => 'Payment failed',
			'billing.payCancelled' => 'Payment cancelled',
			'billing.payMethodTitle' => 'Choose a payment method',
			'billing.payMethodMock' => 'Sandbox pay (dev only)',
			'billing.payMethodAlipay' => 'Alipay',
			'billing.payMethodWechat' => 'WeChat Pay',
			'billing.payMethodComingSoon' => 'This payment method is coming soon',
			'billing.quotaUnlimited' => 'Unlimited',
			'channel.composeLeaveImagesLost' => 'Selected images will not be saved. Leave anyway?',
			'channel.title' => 'Channels',
			'channel.loading' => 'Loading...',
			'channel.subscribed' => 'Subscribed',
			'channel.managed' => 'Managed',
			'channel.discover' => 'Discover',
			'channel.create' => 'Create Channel',
			'channel.creationRecoveryUnavailable' => 'Creation result unknown, please try again later',
			'channel.searchHint' => 'Search channel name or ID',
			'channel.noResults' => 'No channels found',
			'channel.noRecommendedChannels' => 'No recommended channels Check back later',
			'channel.noSubscribedChannels' => 'No subscribed channels yet Discover more channels',
			'channel.noManagedChannels' => 'No managed channels yet Create a channel to start',
			'channel.subscribers' => 'subscribers',
			'channel.readFull' => 'Read full',
			'channel.subscribe' => 'Subscribe',
			'channel.subscribeSuccess' => 'Subscribed successfully',
			'channel.subscribeFailed' => 'Failed to subscribe',
			'channel.unsubscribe' => 'Unsubscribe',
			'channel.unsubscribeConfirm' => 'Unsubscribe',
			'channel.unsubscribeConfirmDesc' => 'Are you sure you want to unsubscribe? You won\'t receive messages from this channel.',
			'channel.share' => 'Share',
			'channel.shareNotImplemented' => 'Share feature coming soon',
			'channel.nameLabel' => 'Channel Name',
			'channel.nameHint' => 'Enter channel name',
			'channel.nameRequired' => 'Channel name is required',
			'channel.nameTooLong' => 'Channel name cannot exceed 50 characters',
			'channel.descriptionLabel' => 'Description',
			'channel.descriptionHint' => 'Describe your channel (optional)',
			'channel.customIdLabel' => 'Custom ID (optional)',
			'channel.customIdHint' => 'e.g., my_channel',
			'channel.customIdHelper' => 'Set to make your channel searchable by ID',
			'channel.customIdInvalid' => 'Only letters, numbers, and underscores allowed',
			'channel.customIdLength' => 'Must be 4-30 characters',
			'channel.typePublic' => 'Public',
			'channel.typePrivate' => 'Private',
			'channel.typePublicDesc' => 'Anyone can find and subscribe to your channel',
			'channel.typePrivateDesc' => 'Only accessible via invitation link',
			'channel.createTips' => 'After creating, you can publish messages to all subscribers. Only admins can publish messages.',
			'channel.today' => 'Today',
			'channel.yesterday' => 'Yesterday',
			'channel.daysAgo' => 'days ago',
			'channel.messages' => 'Messages',
			'channel.views' => 'Views',
			'channel.editChannel' => 'Edit Channel',
			'channel.editChannelNotImplemented' => 'Edit channel coming soon',
			'channel.manageAdmins' => 'Manage Admins',
			'channel.manageAdminsNotImplemented' => 'Manage admins coming soon',
			'channel.manageSubscribers' => 'Manage Subscribers',
			'channel.manageSubscribersNotImplemented' => 'Manage subscribers coming soon',
			'channel.deleteChannel' => 'Delete Channel',
			'channel.deleteChannelConfirm' => 'Are you sure you want to delete this channel? This cannot be undone.',
			'channel.deleteChannelNotImplemented' => 'Delete channel coming soon',
			'channel.channelNotFound' => 'Channel not found',
			'channel.channelDeleted' => 'Channel deleted',
			'channel.deleteChannelFailed' => 'Failed to delete channel',
			'channel.writeMessage' => 'Write a message...',
			'channel.publishFailed' => 'Failed to publish',
			'channel.writeArticle' => 'Write Post',
			'channel.publish' => 'Publish',
			'channel.preview' => 'Preview',
			'channel.addImage' => 'Add Image',
			'channel.titleOptional' => 'Title (optional)',
			'channel.coverLabel' => 'Cover',
			'channel.coverSet' => 'Set as cover',
			'channel.formatBold' => 'Bold',
			'channel.formatItalic' => 'Italic',
			'channel.formatStrikethrough' => 'Strikethrough',
			'channel.formatHeading' => 'Heading',
			'channel.formatList' => 'List',
			'channel.formatQuote' => 'Quote',
			'channel.formatLink' => 'Link',
			'channel.linkTextPlaceholder' => 'link text',
			'channel.pinMessage' => 'Pin Message',
			'channel.unpinMessage' => 'Unpin Message',
			'channel.pinMessageNotImplemented' => 'Pin feature coming soon',
			'channel.unpinMessageNotImplemented' => 'Unpin feature coming soon',
			'channel.messagePinned' => 'Message pinned',
			'channel.messageUnpinned' => 'Message unpinned',
			'channel.deleteMessage' => 'Delete Message',
			'channel.deleteMessageConfirm' => 'Are you sure you want to delete this message?',
			'channel.messageDeleted' => 'Message deleted',
			'channel.addAdmin' => 'Add Admin',
			'channel.addAdminSuccess' => 'Admin added successfully',
			'channel.addAdminFailed' => 'Failed to add admin',
			'channel.removeAdmin' => 'Remove Admin',
			'channel.removeAdminConfirm' => 'Are you sure you want to remove this admin?',
			'channel.removeAdminSuccess' => 'Admin removed',
			'channel.removeAdminFailed' => 'Failed to remove admin',
			'channel.changeRole' => 'Change Role',
			'channel.updateRoleSuccess' => 'Role updated successfully',
			'channel.updateRoleFailed' => 'Failed to update role',
			'channel.selectFromContacts' => 'Select from contacts',
			'channel.searchContactsHint' => 'Search by name or account',
			'channel.noContactsToAdd' => 'All friends are already admins',
			'channel.selectRole' => 'Select role',
			'channel.noAdmins' => 'No admins yet',
			'channel.roleCreator' => 'Creator',
			'channel.roleAdmin' => 'Admin',
			'channel.roleAdminDesc' => 'Can manage channel',
			'channel.roleEditor' => 'Editor',
			'channel.roleEditorDesc' => 'Can publish messages',
			'channel.searchSubscribers' => 'Search Subscribers',
			'channel.subscriberSearchHint' => 'Search by nickname or ID',
			'channel.noSearchResults' => 'No matching subscribers found',
			'channel.noSubscribers' => 'No subscribers yet',
			'channel.removeSubscriber' => 'Remove Subscriber',
			'channel.removeSubscriberConfirm' => 'Are you sure you want to remove this subscriber?',
			'channel.removeSubscriberSuccess' => 'Subscriber removed',
			'channel.removeSubscriberFailed' => 'Failed to remove subscriber',
			'channel.subscribedAt' => 'Subscribed at',
			'channel.viewProfile' => 'View Profile',
			'channel.inviteFromContacts' => 'Invite Friends',
			'channel.inviteSearchHint' => 'Search by nickname or account',
			'channel.noContactsToInvite' => 'All friends are already invited or subscribed',
			'channel.inviteSuccess' => 'Invitation sent',
			'channel.inviteFailed' => 'Failed to send invitation',
			'channel.updateSuccess' => 'Channel updated successfully',
			'channel.updateFailed' => 'Failed to update channel',
			'channel.typeCannotChange' => 'Cannot be changed after creation',
			'channel.stats' => 'Statistics',
			'channel.shareToChat' => 'Send to Friend',
			'channel.qrcode' => 'Channel QR Code',
			'channel.qrcodeTips' => ({required Object days, required Object date}) => 'QR code valid for ${days} days (until ${date})',
			'channel.defaultName' => 'Unnamed Channel',
			'channel.noMessagesManaged' => 'No content published yet',
			'channel.noMessagesManagedDesc' => 'As a channel manager, you can publish the first piece of content below.',
			'channel.noMessagesVisitor' => 'Subscribe to see content',
			'channel.noMessagesVisitorDesc' => 'Stay tuned! The content of this channel will be available after you subscribe.',
			'channel.noMessagesSubscribed' => 'No content yet',
			'channel.noMessagesSubscribedDesc' => 'Subscribed successfully! Please stay tuned for new updates.',
			'channel.continueEditing' => 'Continue Editing',
			'channel.publishFirstContent' => 'Publish first content',
			'channel.noSubscribersDesc' => 'No subscribers yet, share it with your friends!',
			'channel.allCategories' => 'All',
			'channel.sortPopular' => 'Popular',
			'channel.sortNewest' => 'Newest',
			'channel.emoji' => 'Emoji',
			'channel.justNow' => 'Just now',
			'channel.minutesAgo' => 'min ago',
			'channel.hoursAgo' => 'hours ago',
			'channel.weeksAgo' => 'weeks ago',
			'channel.visibilityLabel' => 'Visibility',
			'channel.accessTypeLabel' => 'Pricing',
			'channel.accessTypeFree' => 'Free',
			'channel.accessTypePaid' => 'Paid',
			'channel.typePublicPaidDesc' => 'Anyone can discover the channel and subscribe after purchase',
			'channel.typePrivatePaidDesc' => 'Only invited users can enter the purchase flow and subscribe after payment',
			'channel.articleBodyHint' => 'Write something… Bold, italic, headings, lists and other formats are supported',
			'channel.cancelOrder' => 'Cancel Order',
			'channel.cancelOrderConfirmTitle' => 'Confirm Cancellation',
			'channel.cancelOrderConfirmMessage' => 'Are you sure you want to cancel this pending order? It cannot be paid after cancellation.',
			'channel.cancelOrderSuccess' => 'Order cancelled',
			'channel.comment' => 'Comment',
			'channel.commentDeleteNoPermission' => 'You do not have permission to delete this comment',
			'channel.commentFailed' => 'Failed to post comment',
			'channel.deleteComment' => 'Delete Comment',
			'channel.deleteCommentConfirm' => 'Are you sure you want to delete this comment?',
			'channel.like' => 'Like',
			'channel.myOrders' => 'My Orders',
			'channel.noComments' => 'No comments yet',
			'channel.noOrders' => 'No orders yet',
			'channel.orderAmount' => 'Amount',
			'channel.orderChannel' => 'Channel',
			'channel.orderContinuePay' => 'Continue Payment',
			'channel.orderCreatedAt' => 'Order Time',
			'channel.orderDetail' => 'Order Details',
			'channel.orderNo' => 'Order No.',
			'channel.orderPaidAt' => 'Paid At',
			'channel.orderPaymentMethod' => 'Payment Method',
			'channel.orderStatusLabel' => 'Status',
			'channel.orderStatusPending' => 'Pending Payment',
			'channel.orderStatusPaid' => 'Paid',
			'channel.orderStatusCancelled' => 'Cancelled',
			'channel.orderStatusRefunding' => 'Refunding',
			'channel.orderStatusRefunded' => 'Refunded',
			'channel.orderStatusExpired' => 'Expired',
			'channel.paywallUnavailable' => 'Paid features unavailable',
			'channel.paywallUnavailableHint' => 'Paid content for this channel is not available yet. Please check back later.',
			'channel.orderSubscriptionPeriod' => 'Subscription Period',
			'channel.orderValidUntil' => 'Valid Until',
			'channel.payAlipay' => 'Alipay',
			'channel.payWechat' => 'WeChat Pay',
			'channel.payWallet' => 'Wallet Balance',
			'channel.refundApply' => 'Request Refund',
			'channel.refundConfirmTitle' => 'Confirm Refund',
			'channel.refundConfirmMessage' => 'Are you sure you want to request a refund for this order? Your subscription will be cancelled after the refund.',
			'channel.refundSuccess' => 'Refund request submitted',
			'channel.reply' => 'Reply',
			'channel.replyTo' => 'Reply to',
			'channel.writeComment' => 'Write a comment...',
			'channel.info' => 'Channel Info',
			'channel.settings' => 'Channel Settings',
			'channel.inviteAdmins' => 'Invite Admins',
			'channel.shareToMyStatus' => 'Share to My Status',
			'channel.creator' => 'Creator',
			'channel.admin' => 'Admin',
			'channel.editor' => 'Editor',
			'channel.privacyTitle' => 'Public channels & privacy',
			'channel.privacyDesc' => 'Anyone can find and follow this channel. Your phone number remains completely hidden from other followers and channel admins.',
			'channel.aboutThisChannel' => 'About this channel',
			'channel.changePhoto' => 'Change photo',
			'channel.addPhoto' => 'Add photo',
			'channel.addDescription' => 'Add description',
			'channel.channelCreated' => ({required Object name}) => 'Channel "${name}" created',
			'channel.startGrowing' => ({required Object name}) => 'Start growing "${name}"',
			'channel.shareInviteText' => ({required Object name, required Object url}) => 'Come and follow my channel "${name}" at ${url}',
			'channel.discussion' => 'Discussion',
			'channel.joinDiscussion' => 'Join discussion',
			'channel.discussionIneligible' => 'Subscribe to this channel to join its discussion group',
			'channel.essence' => 'Highlights',
			'channel.allPosts' => 'All posts',
			'channel.editPostTags' => 'Edit tags',
			'channel.linkTitle' => 'Channel link',
			'channel.copyLink' => 'Copy link',
			'channel.shareLink' => 'Share link',
			'channel.linkAccessHint' => 'Links open this channel. Access and subscriptions remain subject to channel permissions. Enterprise channels require membership.',
			'channel.personalChannelLabel' => 'Personal channel',
			'channel.enterpriseChannelLabel' => 'Internal enterprise channel',
			'channel.subscribePending' => 'Subscribed; refreshing',
			'channel.subscribeRefresh' => 'Refresh subscription',
			'channel.unseenUpdatesBanner' => ({required Object count}) => '${count} new updates',
			'channel.editLeaveUnsaved' => 'Your changes are not saved. Discard them and leave?',
			'channel.avatarNotUploaded' => 'The avatar has not uploaded. Retry or restore it before saving.',
			'channel.restoreAvatar' => 'Restore avatar',
			'chat.bankCard' => 'Bank Card',
			'chat.receivePayment' => 'Receive & Pay',
			'chat.alreadyMember' => 'Already a member',
			'chat.awaitingReply' => 'Awaiting reply',
			'chat.businessCard' => 'Business card',
			'chat.busyTryAgainLater' => 'User is busy. Please try again later.',
			'chat.later' => 'Later',
			'chat.peerIsTyping' => ({required Object name}) => '${name} is typing...',
			'chat.chatHoldDownTalk' => 'Hold to speak',
			'chat.chatMessage' => 'Chat messages',
			'chat.chatSettingMute' => 'Mute notifications',
			'chat.chatSettingMuted' => 'Muted',
			'chat.chatSettingUnmuted' => 'Unmuted',
			'chat.createGroupF2f' => 'Face-to-face group creation',
			'chat.displayProfile' => 'Display your profile',
			'chat.file' => 'File',
			'chat.unknownFile' => 'Unknown file',
			'chat.fileSize' => 'File size',
			'chat.forward' => 'Forward',
			'chat.forwardTo' => 'Forward to',
			'chat.forwardToFriend' => 'Forward to friend',
			'chat.forwardedToChats' => ({required Object count}) => 'Forwarded to ${count} chats',
			'chat.batchForwardTargetLimit' => ({required Object max}) => 'Select up to ${max} chats',
			'chat.batchForwardProgress' => ({required Object completed, required Object total}) => 'Forwarding ${completed}/${total}',
			'chat.batchForwardDone' => ({required Object success, required Object failed}) => 'Forward complete: ${success} succeeded, ${failed} failed',
			'chat.batchForwardRetryFailed' => 'Retry failed only',
			'chat.batchForwardLimitMessages' => ({required Object max}) => 'Forward up to ${max} messages',
			'chat.bundleTitle' => 'Chat history',
			'chat.bundlePreview' => ({required Object count}) => '[Chat history] ${count} messages',
			'chat.great' => 'Excellent',
			'chat.groupFile' => 'Group Files',
			'chat.groupFileImagePreview' => 'Image preview',
			'chat.groupFileVideoPreview' => 'Video preview',
			'chat.groupFileAudioPreview' => 'Audio preview',
			'chat.groupFileMediaPause' => 'Pause',
			'chat.groupFileMediaPlay' => 'Play',
			'chat.groupFileUrlMissing' => 'File URL missing, cannot open',
			'chat.groupFileUrlInvalid' => 'Invalid file URL',
			'chat.groupFilePreview' => 'File Preview',
			'chat.groupFileUnnamed' => 'Unnamed file',
			'chat.groupFileCategoryEmpty' => ({required Object category}) => 'No ${category} files',
			'chat.groupFileEmpty' => 'No group files',
			'chat.groupFileCategoryDoc' => 'Documents',
			_ => null,
		} ?? switch (path) {
			'chat.groupFileCategoryImage' => 'Images',
			'chat.groupFileCategoryVideo' => 'Videos',
			'chat.groupFileCategoryAudio' => 'Audio',
			'chat.groupFileCategoryOther' => 'Other',
			'chat.groupChat' => 'Group chat',
			'chat.image' => 'Image',
			'chat.imageMessage' => '[Image]',
			'chat.initiateChat' => 'Start group chat',
			'chat.exportMyData' => 'Export My Data',
			'chat.exportDataDesc' => 'Export your personal info, contacts, and chat history',
			'chat.customMessage' => 'Custom message',
			'chat.card' => 'Card',
			'chat.messageWasWithdrawn' => 'recalled a message',
			'chat.messageWasWithdrawnWithTitle' => ({required Object param}) => '${param} recalled a message',
			'chat.offline' => 'Offline',
			'chat.online' => 'Online',
			'chat.paramAlreadyExist' => ({required Object param}) => '${param} already exists',
			'chat.pin' => 'Pin',
			'chat.pinned' => 'Pinned',
			'chat.rating' => 'Rating',
			'chat.readAgreeParam' => ({required Object param}) => 'Have read and agree to ${param}',
			'chat.remindMeLater' => 'Remind me later',
			'chat.quickReplyManage' => 'Manage quick replies',
			'chat.quickReplyEmpty' => 'No quick replies yet — tap the button below to add one',
			'chat.quickReplyDuplicate' => 'This phrase already exists',
			'chat.quickReplyMaxReached' => ({required Object max}) => 'At most ${max} entries',
			'chat.quickReplyHint' => 'Type your phrase...',
			'chat.muteMember' => 'Mute Member',
			'chat.unmuteMember' => 'Unmute',
			'chat.muted' => 'Muted',
			'chat.mutedFor' => ({required Object label}) => 'Muted ${label}',
			'chat.muteUnitMinutes' => ({required Object count}) => '${count} min',
			'chat.muteUnitHours' => ({required Object count}) => '${count} hr',
			'chat.muteUnitDays' => ({required Object count}) => '${count} day(s)',
			'chat.youAreMuted' => 'You are muted',
			'chat.youAreMutedWithTime' => ({required Object minutes}) => 'You are muted, ${minutes} minutes remaining',
			'chat.repliedAt' => 'Replied at',
			'chat.reply' => 'Reply',
			'chat.resendCode' => 'Resend verification code',
			'chat.revoke' => 'Recall',
			'chat.scanQrCodeBusinessCard' => 'Scan QR code card',
			'chat.scanQrEntry' => 'Scan QR code',
			'chat.privateChat' => 'Private Chat',
			'chat.sendFriendRequest' => 'Send friend request',
			'chat.sendMsgRejected' => 'Message was rejected',
			'chat.sendTo' => 'Send to',
			'chat.send' => _root.common.buttonSend,
			'chat.sending' => 'Sending...',
			'chat.socialProfile' => 'Social profile',
			'chat.sureOpenTheFile' => 'Are you sure you want to open the file?',
			'chat.titleMessage' => 'Messages',
			'chat.unpin' => 'Unpin',
			'chat.userData' => 'User data',
			'chat.video' => 'Video',
			'chat.videoMessage' => '[Video]',
			'chat.viewAttachments' => 'View attachments',
			'chat.viewLargeImage' => 'View large image',
			'chat.voice' => 'Voice',
			'chat.voiceMessage' => 'Voice message',
			'chat.youWithdrewAMessage' => 'You recalled a message',
			'chat.formatCheck' => 'Format check',
			'chat.featureRequest' => 'Feature request',
			'chat.chatResend' => 'Resend',
			'chat.profileExportProfile' => 'Export profile',
			'chat.momentsSend' => 'Send',
			'chat.loginExpiredMessage' => 'Session expired. Please log in again.',
			'chat.alipayLoginInterrupted' => 'Alipay sign-in was interrupted. Please try again.',
			'chat.customImage' => 'Custom Image',
			'chat.burnAfterReading' => 'Burn After Reading',
			'chat.goodReadability' => 'Good readability',
			'chat.profileCompleteness' => 'Profile Completeness',
			'chat.tagStatistics' => 'Tag Statistics',
			'chat.unsupportedMessageType' => 'Unsupported message type',
			'chat.passwordMismatch' => 'Passwords do not match',
			'chat.pleaseTryAgainLater' => 'Please try again later',
			'chat.historyUnavailable' => 'History messages are temporarily unavailable',
			'chat.historyUnavailableHint' => 'Server-side history archive is disabled or unavailable. Tap retry to re-sync',
			'chat.momentsRecordVideo' => 'Record Video',
			'chat.momentsVisibilityPrivate' => 'Private',
			'chat.momentsMediaTooManyImages' => 'You can select at most 9 images',
			'chat.momentsMediaTooManyVideos' => 'You can select at most 1 video',
			'chat.momentsMediaMixedImageAndVideo' => 'Images and videos cannot be posted together',
			'chat.momentsReplyPrefix' => 'Reply @',
			'chat.momentsReplySeparator' => ': ',
			'chat.momentsReplyingTo' => 'Replying to @{name}',
			'chat.sendNewMessage' => 'Send new message',
			'chat.markRead' => 'Mark as read',
			'chat.markUnread' => 'Mark as unread',
			'chat.manualPendingBadge' => 'Pending',
			'chat.cancelManualPending' => 'Cancel pending',
			'chat.manualPendingOff' => 'Not pending',
			'chat.manualPendingConflict' => ({required Object param}) => 'Server\'s current state: ${param}',
			'chat.pleaseEnterSignature' => 'Please enter signature',
			'chat.exportProfile' => 'Export Profile',
			'chat.setSignature' => 'Set Signature',
			'chat.setAvatar' => 'Set Avatar',
			'chat.fastForward' => ({required Object seconds}) => 'Fast Forward ${seconds}',
			'chat.messageId' => 'Message ID',
			'chat.chatType' => 'Chat type',
			'chat.chatStatusSending' => 'Sending',
			'chat.chatStatusSent' => 'Sent',
			'chat.chatStatusDelivered' => 'Delivered',
			'chat.chatStatusSeen' => 'Seen',
			'chat.deletingMessage' => 'Deleting...',
			'chat.deletingLocalMessage' => 'Deleting local message...',
			'chat.quickReplyReceived' => 'Received',
			'chat.quickReplyThanks' => 'Thanks',
			'chat.quickReplyWait' => 'Wait a moment',
			'chat.groupCategoryGroupCount' => ({required Object count}) => '${count} groups',
			'chat.groupAlbumCreateTitle' => 'New Album',
			'chat.groupAlbumCreated' => 'Album created',
			'chat.profileCompleted' => 'Profile complete!',
			'chat.profileProgress' => ({required Object percent}) => '${percent}% complete',
			'chat.createdAtLabel' => ({required Object time}) => 'Created: ${time}',
			'chat.expiredAtLabel' => ({required Object time}) => 'Expires: ${time}',
			'chat.myReceivedTab' => 'Received',
			'chat.orderStatusLabel' => ({required Object status}) => 'Status: ${status}',
			'chat.orderCreatedAtLabel' => ({required Object time}) => 'Created: ${time}',
			'chat.orderPaymentAtLabel' => ({required Object time}) => 'Paid: ${time}',
			'chat.orderStatusPending' => 'Pending Payment',
			'chat.orderStatusPaid' => 'Paid',
			'chat.orderStatusRefunded' => 'Refunded',
			'chat.orderStatusExpired' => 'Expired',
			'chat.defaultFileName' => 'File',
			'chat.fileUrlInvalid' => 'Invalid file link',
			'chat.e2eeStatusAvailable' => 'Available',
			'chat.e2eeGenerateNewKey' => 'Generate New Key',
			'chat.e2eeGenerateNewKeyDesc' => 'Generate a new E2EE key pair (old messages will be unreadable)',
			'chat.e2eeActivated' => 'Active',
			'chat.e2eeCreatedAtLabel' => 'Created At',
			'chat.e2eeGeneratingKey' => 'Generating key, please wait...',
			'chat.e2eeNewKeyGenerated' => 'New E2EE key pair generated!',
			'chat.webFeatureMultiDevice' => 'Multi-Device Sync',
			'chat.webFeatureMultiDeviceDesc' => 'Switch seamlessly between phone and computer, messages sync in real time',
			'chat.webFeatureE2EE' => 'End-to-End Encryption',
			'chat.webFeatureE2EEDesc' => 'All messages are end-to-end encrypted, ensuring privacy and security',
			'chat.webFeatureFileTransfer' => 'File Transfer',
			'chat.webFeatureFileTransferDesc' => 'Drag and drop to send files, supports various formats',
			'chat.webQRStatusWaiting' => 'Open ImBoy on your phone > Messages > Scan at top right',
			'chat.webQRStatusScanned' => 'Please tap "Confirm Login" on your phone',
			'chat.webQRStatusVerifying' => 'Verifying...',
			'chat.webQRStatusExpired' => 'Please click refresh to scan again',
			'chat.e2eeErrInvalidFormat' => 'Message format error, encryption failed',
			'chat.e2eeRecreatingKey' => 'Recreating key...',
			'chat.e2eeKeyRecreated' => 'Key recreated successfully',
			'chat.e2eeRecoveryNewDeviceTitle' => 'New device detected',
			'chat.e2eeRecoveryNewDeviceBody' => 'To protect your messages, a new end-to-end encryption key was generated on this device.\nHistorical messages were encrypted with the key from your old device and can only be viewed after restoring the key. You can restore it via "Import local backup".',
			'chat.e2eeRecoveryDecryptFailedTitle' => 'Cannot decrypt this message',
			'chat.e2eeRecoveryDecryptFailedBody' => 'This message was encrypted with another device\'s key.\n\nIf you switched devices or reinstalled the app, recover your encryption key to view history messages.',
			'chat.e2eeRecoveryLater' => 'Later',
			'chat.e2eeRecoveryGoRecover' => 'Recover',
			'chat.e2eeRecoveryBannerText' => 'Encrypted history messages detected — recover your key to view them. Tap to recover.',
			'chat.liveRoomCreateTitle' => 'Create Live Room',
			'chat.liveRoomCreating' => 'Creating...',
			'chat.liveRoomWatch' => 'Watch Live',
			'chat.sendMessage' => 'Send Message',
			'chat.switchToVoiceInput' => 'Switch to voice input',
			'chat.switchToKeyboardInput' => 'Switch to keyboard input',
			'chat.extraItems' => 'Extras',
			'chat.messageInputHint' => 'Say something...',
			'chat.invalidMessageType' => '[Unsupported message]',
			'chat.burnReadBadge' => 'Burn',
			'chat.convertToText' => 'Convert to Text',
			'chat.releaseConvertToText' => 'Release to convert to text',
			'chat.voiceReleaseCancelSend' => 'Release to cancel sending',
			'chat.voiceReleaseCancel' => 'Release to cancel',
			'chat.voiceSlideHint' => 'Slide up to cancel / convert to text',
			'chat.encryptedMessagePlaceholder' => '[Encrypted message]',
			'chat.e2eeDecryptStoreUnavailable' => 'Encrypted storage is temporarily unavailable and this message could not be decrypted. Please restart the app and try again',
			'chat.invalidMessagePlaceholder' => '[Invalid message]',
			'chat.videoCallPlaceholder' => '[Video call]',
			'chat.voiceCallPlaceholder' => '[Voice call]',
			'chat.notFriendCannotSend' => 'You are not friends, unable to send messages',
			'chat.inbox.filterDirect' => 'Direct',
			'chat.inbox.searchHint' => 'Search names or latest messages',
			'chat.inbox.searchHistory' => 'Search message history',
			'chat.inbox.unreadEmpty' => 'No unread or pending messages',
			'chat.inbox.emptyFilter' => 'No conversations in this category',
			'chat.inbox.clearFilters' => 'View all messages',
			'chat.inbox.channelLoadFailed' => 'Channel messages could not be loaded',
			'chat.inbox.notificationSettings' => 'Notification settings',
			'chat.inbox.channelOnly' => 'Show only in Channels',
			'chat.inbox.channelOnlyDescription' => 'Keep your subscription and notifications. Restore to Messages from the Channels page.',
			'chat.inbox.restoreToInbox' => 'Show in Messages',
			'chat.inbox.actionFailed' => 'Action failed. Please try again.',
			'chat.inbox.undo' => 'Undo',
			'chat.inbox.openChannels' => 'Open Channels',
			'chat.inbox.channelEmptyDescription' => 'Update subscriptions or restore hidden channels from the Channels page.',
			'chat.multiSelect' => 'Select',
			'chat.multiSelectCount' => ({required Object count}) => '${count} selected',
			'chat.multiSelectLimit' => ({required Object count}) => 'You can select up to ${count} messages',
			'chat.multiSelectUnavailable' => 'This message cannot be selected',
			'chat.multiSelectCancel' => 'Cancel',
			'chat.multiSelectDeselectAll' => 'Deselect all',
			'chat.multiSelectForwardEach' => 'Forward separately',
			'chat.multiSelectForwardBundle' => 'Forward together',
			'chat.multiSelectExport' => 'Export',
			'chat.exportE2eeConfirmTitle' => 'Export encrypted conversation',
			'chat.exportE2eeConfirmBody' => 'The exported content will leave the encrypted environment. Anyone who obtains the file can read it.',
			'chat.exportConfirmOk' => 'Export anyway',
			'chat.exportConfirmCancel' => 'Cancel',
			'chat.exportShared' => 'Shared',
			'chat.exportFailed' => 'Export failed',
			'chat.exportNothingToExport' => 'No messages to export',
			'chat.exportPlaceholderImage' => '[Image]',
			'chat.exportPlaceholderVoice' => '[Voice]',
			'chat.exportPlaceholderVideo' => '[Video]',
			'chat.exportPlaceholderFile' => '[File]',
			'chat.exportPlaceholderLocation' => '[Location]',
			'chat.exportPlaceholderExpression' => '[Sticker]',
			'chat.exportPlaceholderMessage' => '[Message]',
			'chat.exportLabelConversation' => 'Conversation',
			'chat.exportLabelExportedAt' => 'Exported at',
			'chat.exportLabelCount' => 'Messages',
			'chat.exportHtmlTitle' => 'IMBoy Chat History',
			'chat.exportHtmlLang' => 'en-US',
			'chat.unknownSender' => 'Unknown sender',
			'chat.fileWithNameSize' => ({required Object name, required Object size}) => '${name} (${size})',
			'chat.voiceDurationSeconds' => ({required Object seconds}) => '${seconds} s',
			'chat.bundleInvalidOrEmpty' => 'Invalid or empty chat history',
			'chat.bundleForwardedBy' => ({required Object name}) => 'Forwarded by ${name}',
			'chat.retrySubmitted' => 'Retry submitted. Waiting for confirmation.',
			'chat.retryAwaitingConfirmation' => 'Sending has not been confirmed yet. Please do not resend.',
			'chat.chatStatusOutcomeUnknown' => 'This attempt was rejected; delivery is unconfirmed',
			'chat.e2eeMsgBeforeDevice' => 'This message was sent before this device joined and cannot be shown here',
			'chat.e2eeMsgBeforeDeviceTapHint' => 'This message was encrypted without this device (e.g. history from before a device switch) and cannot be decrypted here; new messages sent to and from this device are unaffected',
			'common.about' => 'About',
			'common.aboutApp' => 'About App',
			'common.accept' => 'Accept',
			'common.acceptFriendRequest' => 'Accept friend request',
			'common.addFriend' => 'Add friend',
			'common.dataNotFound' => 'This page\'s data is missing or has expired',
			'common.smallChange' => 'Pocket Money',
			'common.addTag' => 'Add tag',
			'common.addToContacts' => 'Add to contacts',
			'common.addToDenylist' => 'Add to blocklist',
			'common.added' => 'Added',
			'common.addedToDenylistTips' => 'Added to blocklist. You will no longer receive messages from this user.',
			'common.all' => 'All',
			'common.allTime' => 'All time',
			'common.allTypes' => 'All types',
			'common.allowSearchMe' => 'Allow others to search me',
			'common.allowedBeSearched' => 'Recently registered friends who allow search',
			'common.appSizeTips' => 'Includes APK, compiler output, and native library files required for the app to function.',
			'common.applyAddFriend' => 'Request to add friend',
			'common.awaitingVerification' => 'Awaiting verification',
			'common.buttonAccomplish' => 'Done',
			'common.buttonAdd' => 'Add',
			'common.buttonBack' => 'Back',
			'common.bindMobileAndEmailTips' => 'Bind phone number and email to make your account more secure',
			'common.bindNow' => 'Bind now',
			'common.buttonCancel' => 'Cancel',
			'common.buttonCreate' => 'Create',
			'common.phoneInputHint' => 'Enter phone number',
			'common.buttonMore' => 'More',
			'common.buttonRefresh' => 'Refresh',
			'common.buttonClose' => 'Close',
			'common.buttonConfirm' => 'Confirm',
			'common.buttonContinue' => 'Continue',
			'common.buttonGotIt' => 'Got it',
			'common.buttonCopy' => 'Copy',
			'common.buttonDelete' => 'Delete',
			'common.buttonLogout' => 'Log out',
			'common.buttonOk' => 'OK',
			'common.buttonRetry' => 'Retry',
			'common.buttonSave' => 'Save',
			'common.buttonSelectFromAlbum' => 'Select from album',
			'common.buttonSend' => 'Send',
			'common.buttonTakingPictures' => 'Camera',
			'common.cacheTips' => 'Cache is temporary data generated during app usage. Clearing cache will not affect your normal use.',
			'common.callDuration' => 'Call duration',
			'common.callEnded' => 'Call ended',
			'common.calling' => 'Calling',
			'common.returnToCall' => 'Return to current call',
			'common.callInProgressHint' => 'A call is already in progress',
			'common.networkUnstable' => 'Unstable network',
			'common.cancel' => _root.common.buttonCancel,
			'common.ok' => _root.common.buttonOk,
			'common.operationSuccessful' => 'Operation successful',
			'common.save' => _root.common.buttonSave,
			'common.reset' => 'Reset',
			'common.clear' => 'Clear',
			'common.saveTag' => ({required Object count}) => 'Save tags (${count})',
			'common.cancelLogoutBody' => 'This account is in the account deletion reconsideration period. If you successfully log in, the deletion process will be terminated. To continue with deletion, please do not log in to IMBoy within 15 days after submitting the deletion request.',
			'common.cancelLogoutTitle' => 'Terminate deletion process?',
			'common.cancelled' => 'Cancelled',
			'common.chatSettingBackground' => 'Chat background',
			'common.chatSettingPinnedSuccess' => 'Pinned successfully',
			'common.chatSettingUnpinnedSuccess' => 'Unpinned successfully',
			'common.chatSettings' => 'Chat settings',
			'common.checkForUpdates' => 'Check for updates',
			'common.clearAll' => 'Clear all',
			'common.clearChatRecord' => 'Clear chat history',
			'common.complaintSuccess' => 'Complaint submitted',
			'common.complaintFailed' => 'Complaint failed, please try again',
			'common.confirmDeleteChatRecord' => 'Delete chat records?',
			'common.confirmRecoverSuccess' => 'Password changed successfully.',
			'common.contactSetting' => 'Contact setting',
			'common.contactTags' => 'Contact tags',
			'common.continueDownloading' => 'Continue downloading',
			'common.copy' => 'Copy',
			'common.createGroupF2fConfirmTips' => 'These friends will also join the group chat',
			'common.createGroupF2fTips' => 'Enter the same four digits as friends nearby to join the same group chat',
			'common.f2fSecretCode' => 'Secret Code',
			'common.f2fEnteringGroup' => ({required Object count}) => '${count} people have joined the group chat',
			'common.delete' => _root.common.buttonDelete,
			'common.deleteCollectConfirmDesc' => 'Cannot be recovered after deletion, are you sure you want to delete this favorite?',
			'common.deleteContact' => 'Delete contact',
			'common.deleteForEveryone' => 'Delete for everyone',
			'common.deleteForMe' => 'Delete for me',
			'common.deleteTagTips' => 'After deleting the tag, contacts in the tag will not be deleted',
			'common.deleteThisDevice' => 'Delete this device',
			'common.deleteThisDeviceTips' => 'After deletion, security verification will be required when logging in to this device next time.',
			'common.denylistNoteDesc' => 'Blocked users cannot send you messages or view your updates. Click on user to view details.',
			'common.denylistNoteTitle' => 'Blocklist description',
			'common.details' => 'Details',
			'common.deviceDetails' => 'Device details',
			'common.downloaded' => 'Downloaded',
			'common.edit' => 'Edit',
			'common.editTag' => 'Edit tag',
			'common.errorEmptyDirectory' => ({required Object param}) => '${param} is empty',
			'common.errorFailedConnectServer' => _root.common.error,
			'common.errorHttpNotSupported' => _root.common.error,
			'common.errorInternalServer' => _root.common.error,
			'common.errorInvalid' => ({required Object param}) => '${param} is invalid',
			'common.errorInvalidRequest' => _root.common.error,
			'common.errorLengthBetween' => ({required Object param, required Object min, required Object max}) => '${param} length must be between ${min} and ${max}',
			'common.errorManyRequest' => 'Too many requests',
			'common.errorPassword' => 'Incorrect password',
			'common.errorRequestForbidden' => _root.common.error,
			'common.errorRequestSyntax' => _root.common.error,
			'common.errorRequired' => ({required Object param}) => '${param} is required',
			'common.errorRetypePassword' => _root.common.error,
			'common.errorServerDown' => _root.common.error,
			'common.errorServerRefused' => _root.common.error,
			'common.errorUnexpected' => _root.common.error,
			'common.failedGetLatLong' => _root.common.errorNetwork,
			'common.failedGetMapTryAgain' => _root.common.errorNetwork,
			'common.failedRequestPleaseCheckNetwork' => _root.common.errorNetwork,
			'common.feedback' => 'Feedback',
			'common.feedbackContentRequired' => 'Feedback content cannot be empty',
			'common.feedbackDetails' => 'Feedback details',
			'common.feedbackSuccessMsg' => 'We have received your feedback and will process it as soon as possible!',
			'common.followSystemTips' => 'When enabled, dark mode will follow system settings',
			'common.themeBrowserLocalOnly' => 'Theme preferences are saved only in this browser and do not sync to other devices.',
			'common.genderUpdateFailed' => 'Gender setting failed, please try again',
			'common.groupAnnouncement' => 'Group announcement',
			'common.groupFileUploadSuccess' => 'File uploaded successfully',
			'common.groupFileUploadFailed' => 'Upload failed, please try again',
			'common.groupFileUploadRetry' => ({required Object name}) => 'Retry uploading "${name}"',
			'common.groupFileDeleteSuccess' => 'File deleted',
			'common.groupFileDeleteFailed' => 'Delete failed, please try again',
			'common.groupFileUploadTooltip' => 'Upload file',
			'common.groupFileSearch' => 'Search group files',
			'common.groupFileReadFailed' => 'File read failed, please try again',
			'common.groupFileDeleteTitle' => 'Delete Group File',
			'common.groupFileDeleteConfirm' => ({required Object name}) => 'Delete file "${name}"?',
			'common.groupFileImageLoadFailed' => 'Image failed to load',
			'common.groupFileOpenFailed' => 'Cannot open file link',
			'common.groupFileCategoryAll' => 'All',
			'common.groupFileSearchEmpty' => 'No matching files',
			'common.groupFileAudioLoadFailed' => 'Audio failed to load',
			'common.groupFileAudioLoading' => 'Loading audio...',
			'common.groupQrcodeTips' => ({required Object days, required Object date}) => 'This QR code is valid for ${days} days (before ${date}), will update when re-entering',
			'common.helpDocument' => 'Help documentation',
			'common.incomingCall' => ({required Object param}) => '${param} calling',
			'common.installNow' => 'Install now',
			'common.iosAppIdUnknown' => ({required Object param}) => 'AppStore not listed or AppID[${param}] does not exist',
			'common.koKr' => 'Korean (South Korea)',
			'common.languageSetting' => 'Language Settings',
			'common.lastActiveTips' => 'When the device is in a secure state, the login time will be automatically extended to ensure timely message delivery, and the last active time will be updated.',
			'common.lastSeenJustNow' => 'Just online',
			'common.lastSeenLongTimeAgo' => 'Online a long time ago',
			'common.lastSeenMonthsAgo' => ({required Object param}) => '${param} months ago',
			'common.loadError' => 'Loading failed, please try again',
			'common.loadMore' => 'Load more',
			'common.loading' => 'Loading...',
			'common.locationMessage' => 'Location message',
			'common.loginDeviceManagementTips' => 'Your account has been logged in on the following devices. You can delete devices, and security verification will be required when logging in to those devices.',
			'common.messageCall' => 'Send message',
			'common.messageContent' => 'Message content',
			'common.messageRevoked' => 'Message recalled',
			'common.quoteMessageNotAvailable' => 'Referenced message is unavailable',
			'common.quoteMessageUnavailable' => 'This referenced message may have expired or be outside your accessible history. Retry or check with the sender.',
			'common.quoteMessageAuthorizationUnavailable' => 'Access to this historical message cannot be verified right now. Try again later or contact the conversation administrator.',
			'common.quoteMessageExpired' => 'The referenced message has expired and cannot be restored. Ask the sender to confirm its content.',
			'common.quoteMessageForbidden' => 'You do not have access to this referenced message. Contact the conversation administrator to check your permissions.',
			'common.quoteMessageLoadFailed' => 'The referenced message could not be loaded. Check your connection, then tap again to retry.',
			'common.quoteMessageUndecryptable' => 'This device cannot decrypt the referenced message. Retry or ask the sender to resend it.',
			'common.microphone' => 'Microphone',
			'common.microphonePermissionNotObtained' => 'Microphone permission not granted',
			'common.moreInfo' => 'More info',
			'common.nearbyPeopleTips' => 'Exchange contact information with nearby people and make new friends',
			'common.needContinueWorkHard' => 'Keep going!',
			'common.networkErrorWithAction' => ({required Object param}) => '${param} failed, please check your network connection',
			'common.networkException' => 'Network connection error',
			'common.errorNetwork' => 'Network error',
			'common.networkExceptionPlaseNeedNetworkToViewData' => 'Network error. Please connect to view data.',
			'common.newVersionDetected' => 'New version detected',
			'common.newVersionDetectedWithVersion' => ({required Object param}) => 'New version detected ${param}',
			'common.nextStep' => 'Next',
			'common.nicknameEmojiOnlyError' => 'Nickname cannot contain only emojis',
			'common.nicknameEmptyError' => 'Nickname cannot be empty',
			'common.nicknameLengthError' => 'Nickname length should be between 2-24 characters',
			'common.nicknameSensitiveWordError' => 'Nickname contains sensitive words, please re-enter',
			'common.nicknameUpdateFailed' => 'Nickname update failed, please try again',
			'common.nicknameWhitespaceError' => 'Nickname cannot contain only whitespace',
			'common.noAvatar' => 'No avatar',
			'common.noBarcodeFound' => 'No QR code detected',
			'common.noContacts' => 'No contacts',
			'common.noConversationMessages' => 'No conversation messages',
			'common.noData' => 'No data',
			'common.noMembersInCurrentTag' => 'No members in current tag',
			'common.noNewFriends' => 'No new friends',
			'common.noPermission' => 'No permission',
			'common.noReply' => 'No reply yet',
			'common.noUpdateDescription' => 'No update description',
			'common.notAuthorizedLatLong' => 'You have not authorized to get latitude and longitude',
			'common.notBad' => 'Not bad',
			'common.notBound' => 'Not bound',
			'common.notFilled' => 'Not filled',
			'common.notInstallAnyMapApp' => 'You don\'t have any map app installed',
			'common.notReceiveCoeQ' => 'Didn\'t receive verification code?',
			'common.notSet' => 'Not set',
			'common.notTurnedLocationService' => 'You have not turned on location service',
			'common.nowNewVersion' => 'No new version detected',
			'common.offlineNotification' => 'Offline notification',
			'common.operationFailedAgainLater' => 'Operation failed. Please try again later.',
			'common.pauseDownloading' => 'Pause download',
			'common.peerNoResponse' => 'Other party not responding...',
			'common.permissionAcquisitionFailed' => 'Permission acquisition failed',
			'common.personalCard' => 'Personal card',
			'common.personalInformation' => 'Profile',
			'common.pinCodeFillTips' => 'Please fill all squares',
			'common.profileSettings' => 'Profile settings',
			'common.reEdit' => 'Re-edit',
			'common.regionSearchHint' => 'Search by region name',
			'common.regionSelectedLevelHint' => ({required Object region, required Object level}) => 'Selected ${region} (level ${level}). You can finish now, or keep drilling down.',
			'common.releaseFingerCancelSending' => 'Release finger to cancel sending',
			'common.removeContactFromTag' => 'Remove contact from tag',
			'common.removeMember' => 'Remove member',
			'common.atMentionYouTag' => '[@you] ',
			'common.atMentionLeftMember' => '@Left member',
			'common.muteNotifications' => 'Mute notifications',
			'common.muteNotificationsHint' => 'You won\'t get new-message alerts; unread counts still show in the list',
			'common.revokeExpired' => 'Can\'t revoke messages older than 2 minutes',
			'common.quickReplyAddTitle' => 'Add quick reply',
			'common.quickReplyEditTitle' => 'Edit quick reply',
			'common.removeAdmin' => 'Remove Admin',
			'common.setAdminConfirm' => 'Set this member as admin?',
			'common.removeAdminConfirm' => 'Remove admin role from this member?',
			'common.unmuteMemberConfirm' => 'Unmute this member?',
			'common.kickMemberConfirm' => 'Remove this member from the group?',
			'common.setAdminSuccess' => 'Admin set',
			'common.setAdminFailed' => 'Failed to set admin',
			'common.removeAdminSuccess' => 'Admin removed',
			'common.removeAdminFailed' => 'Failed to remove admin',
			'common.muteMemberSuccess' => 'Member muted',
			'common.muteMemberFailed' => 'Failed to mute member',
			'common.unmuteMemberSuccess' => 'Member unmuted',
			'common.unmuteMemberFailed' => 'Failed to unmute member',
			'common.kickMemberSuccess' => 'Member removed',
			'common.kickMemberFailed' => 'Failed to remove member',
			'common.notMuted' => 'Not Muted',
			'common.muteDuration' => 'Mute Duration',
			'common.muteDuration1hour' => '1 Hour',
			'common.muteDuration1day' => '1 Day',
			'common.muteDuration7days' => '7 Days',
			'common.muteDuration5min' => '5 Minutes',
			'common.muteDuration10min' => '10 Minutes',
			'common.muteDuration30min' => '30 Minutes',
			'common.muteDuration30days' => '30 Days',
			'common.muteUnitSeconds' => ({required Object count}) => '${count} sec',
			'common.throttleWarning' => 'Too many requests, please try again later',
			'common.throttleRetryAfter' => ({required Object seconds}) => 'Too many requests, please retry after ${seconds} seconds',
			'common.mutedCannotSend' => 'Cannot send messages while muted',
			'common.resetFilters' => 'Reset filters',
			'common.saveQrCode' => 'Save QR code',
			'common.saveSuccess' => 'Saved successfully',
			'common.scanQrcodeAddFriend' => 'Scan the QR code above to add me as a friend',
			'common.search' => 'Search',
			'common.searchScope' => 'Search scope',
			'common.searchAll' => 'All messages',
			'common.searchChatContent' => 'Find chat content',
			'common.searchChatRecord' => 'Find chat history',
			'common.searchError' => 'Search error',
			'common.searchHint' => 'Enter keywords to search messages',
			'common.searchHistory' => 'Search history',
			'common.searchLocation' => 'Search location',
			'common.searchMessagesHint' => 'Search chat content',
			'common.searchNoFound' => 'Search results empty :(',
			'common.searchNoResults' => 'No search results',
			'common.noSearchHistory' => 'No search history yet',
			'common.searchResults' => 'Search results',
			'common.selectAll' => 'Select all',
			'common.selectContacts' => 'Select contacts',
			'common.selectedRegion' => 'Selected region',
			'common.sendMsgNotFriendTips' => 'Friend verification required. Please send a friend request first to chat.',
			'common.share' => 'Share',
			'common.slideUpCancelSending' => 'Swipe up to cancel sending',
			'common.storagePermissionNotObtained' => 'Storage permission not granted',
			'common.submittedAt' => 'Submitted at',
			'common.sureDeleteData' => 'Confirm deletion? This action cannot be undone.',
			'common.sureDeleteGroupChatRecord' => 'Delete group chat records?',
			'common.switchEnvironment' => 'Switch environment',
			'common.timeDaysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} day ago', other: '${n} days ago', ), 
			'common.timeHoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} hour ago', other: '${n} hours ago', ), 
			'common.timeJustNow' => 'Just now',
			'common.timeMinutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} minute ago', other: '${n} minutes ago', ), 
			'common.tipConnectDesc' => 'No network',
			'common.tipConnectDescWithParen' => ({required Object param}) => '(${param})',
			'common.tipDeleteContact' => ({required Object param}) => 'Delete contact "${param}" and also delete chat records with this contact',
			_ => null,
		} ?? switch (path) {
			'common.tipDeviceSpace' => ({required Object param1, required Object param2}) => 'Occupies ${param1}% of device storage(${param2})',
			'common.tipSiteQuota' => ({required Object param1, required Object param2}) => 'Uses ${param1}% of site quota (quota limit ${param2})',
			'common.tipDraft' => 'Draft',
			'common.tipFailed' => 'Operation failed!',
			'common.tipSuccess' => 'Operation successful!',
			'common.tipTips' => 'Tips',
			'common.titleContact' => 'Contacts',
			'common.today' => 'Today',
			'common.unknown' => 'Unknown',
			'common.unknownMessage' => 'Unknown message',
			'common.updateLog' => 'Update log',
			'common.updateNow' => 'Update now',
			'common.uploading' => 'Uploading',
			'common.uploadSuccess' => 'Upload successful',
			'common.uploadFailed' => 'Upload failed',
			'common.userDataTips' => 'Includes app runtime files and all user data like chat messages and friend connections.',
			'common.userDisabledOrDeleted' => 'User is disabled or deleted',
			'common.userNotExist' => 'User does not exist',
			'common.version' => 'Version',
			'common.videoCall' => 'Video call',
			'common.viewAllGroupMember' => 'View all group members',
			'common.voiceCall' => 'Voice call',
			'common.groupCall' => 'Group call',
			'common.callDisconnected' => 'Call disconnected',
			'common.connecting' => 'Connecting…',
			'common.voiceInputNotImplemented' => 'Voice input feature not implemented',
			'common.waitingDownload' => 'Waiting for download',
			'common.waitingPeerAccept' => 'Waiting for the other party to accept invite...',
			'common.warning' => 'Warning:',
			'common.webpageLoading' => 'Loading webpage...',
			'common.yesterday' => 'Yesterday',
			'common.confirmRemoveFromDenylist' => 'Confirm to remove this user from blocklist?',
			'common.buttonRemove' => 'Remove',
			'common.removedFromDenylist' => 'Removed from blocklist',
			'common.newEmailAddress' => 'New email address',
			'common.emailAddress' => 'Email address',
			'common.enterEmailAddress' => 'Please enter email address',
			'common.getVerificationCode' => 'Get verification code',
			'common.confirmChange' => 'Confirm change',
			'common.verificationCodeSentToEmail' => 'Verification code will be sent to this email. Please verify within the validity period.',
			'common.verificationCodeSentToMobile' => 'Verification code will be sent to this phone. Please verify within the validity period.',
			'common.sendFailed' => 'Failed to send',
			'common.forceOffline' => 'Offline',
			'common.forceDeviceOffline' => 'Make this device offline',
			'common.forceDeviceOfflineConfirm' => 'Will send offline command to this device, confirm to continue?',
			'common.confirmForceOffline' => 'Confirm offline',
			'common.forceOfflineCommandSent' => 'Offline command sent',
			'common.feedbackSlogan' => 'Your suggestions are our motivation for improvement',
			'common.newFeedback' => 'New feedback',
			'common.feedbackHistory' => 'Feedback history',
			'common.confirmDelete' => 'Confirm delete',
			'common.verificationCode' => 'Verification code',
			'common.feedbackContent' => 'Feedback content',
			'common.officialReply' => 'Official reply',
			'common.setPasswordSecurityTips' => 'Set a login password to enhance security and ensure you can always access your account.',
			'common.locationHidden' => 'Your location has been hidden',
			'common.locationVisible' => 'Your location has been shown',
			'common.noNearbyPeople' => 'No nearby people yet',
			'common.clickSearchButtonToFind' => 'Click the search button above to find nearby people',
			'common.operationFailed' => _root.common.error,
			'common.featureInDevelopment' => 'Feature under development...',
			'common.addedToDenylist' => 'Added to blocklist',
			'common.groupAnnouncementPublish' => 'Publish announcement',
			'common.pleaseEnterAnnouncementContent' => 'Please enter announcement content',
			'common.selectExpirationDateOptional' => 'Select expiration date (optional)',
			'common.groupAnnouncementDeleteConfirm' => 'Are you sure you want to delete this announcement?',
			'common.groupAnnouncementDelete' => 'Delete',
			'common.groupAnnouncementLoadFailed' => 'Failed to load announcements, please try again later',
			'common.groupAnnouncementPublishFailed' => 'Failed to publish announcement',
			'common.groupAnnouncementPublishSuccess' => 'Announcement published',
			'common.groupAnnouncementDeleteFailed' => 'Failed to delete announcement',
			'common.groupAnnouncementDeleteSuccess' => 'Announcement deleted',
			'common.privacyClearChatHistory' => 'Clear chat history',
			'common.privacyClearChatHistoryConfirm' => 'Are you sure you want to clear all chat history? This action cannot be undone.',
			'common.privacyLogoutAccountConfirm' => 'Are you sure you want to delete your account? This action will permanently delete your account and all data, and cannot be undone.',
			'common.privacySettings' => 'Privacy settings',
			'common.searchSettings' => 'Search settings',
			'common.allowSearchByAccount' => 'Allow search by account',
			'common.allowSearchByAccountDesc' => 'Other users can find you through your account',
			'common.allowAddByPhone' => 'Allow add by phone',
			'common.allowAddByPhoneDesc' => 'Other users can add you as a friend through your phone number',
			'common.allowAddByQR' => 'Allow add by QR code',
			'common.allowAddByQRDesc' => 'Other users can add you as a friend by scanning your QR code',
			'common.statusSettings' => 'Status settings',
			'common.showOnlineStatus' => 'Show online status',
			'common.showOnlineStatusDesc' => 'When off, friends cannot see your online status or last seen time; message delivery is unaffected',
			'common.allowNearbyVisible' => 'Visible to nearby people',
			'common.dataSettings' => 'Data settings',
			'common.clearChatRecords' => 'Clear chat records',
			'common.clearChatRecordsDesc' => 'Clear all chat records, this action cannot be undone',
			'common.deleteAccountAction' => 'Delete account',
			'common.deleteAccountActionDesc' => 'Permanently delete account and all data, this action cannot be undone',
			'common.chatHistoryCleared' => 'Chat history cleared',
			'common.chatDeleteMessage' => 'Delete message',
			'common.chatCopy' => 'Copy',
			'common.chatSaveImage' => 'Save image',
			'common.chatDeleteLocalOnly' => 'Delete local only',
			'common.chatDeleteFailed' => 'Delete failed',
			'common.chatNetworkErrorDeleteLocal' => 'Network connection failed. Delete local message only?',
			'common.chatDeleteConfirm' => 'Are you sure you want to delete this message? This action cannot be undone.',
			'common.chatDeleteOnlyLocal' => 'Delete only for you, still visible to others',
			'common.chatDeleteAll' => 'Delete for everyone, cannot be undone',
			'common.chatInitFailed' => 'Chat initialization failed',
			'common.cameraShootFailed' => 'Camera failed',
			'common.cameraCapture' => 'Camera',
			'common.cameraModePhoto' => 'Photo',
			'common.cameraModeVideo' => 'Video',
			'common.cameraRetake' => 'Retake',
			'common.cameraUse' => 'Use',
			'common.cameraNoDevice' => 'No camera available',
			'common.avatarEditAvatar' => 'Edit avatar',
			'common.backgroundUseCustomColor' => 'Use custom color',
			'common.backgroundOnlySolidColor' => 'Only applies to solid color backgrounds',
			'common.backgroundSelectColor' => 'Select color',
			'common.profileShareProfile' => 'Share profile',
			'common.tagClearAllConfirm' => 'Are you sure you want to clear all tags?',
			'common.tagClearAll' => 'Confirm clear',
			'common.audioPlayFailed' => 'Playback failed',
			'common.forcedOfflineByDevice' => ({required Object device}) => 'You have been forced offline by device [${device}]',
			'common.loadingTagDataFailed' => 'Failed to load tag data',
			'common.pleaseEnterContent' => 'Please enter content',
			'common.comingSoon' => 'Coming soon',
			'common.backgroundTransparency' => 'Background Transparency',
			'common.defaultBackground' => 'Default Background',
			'common.solidColorBackground' => 'Solid Color Background',
			'common.selectImageFailed' => 'Failed to select image',
			'common.locationSelectNotImplemented' => 'Location selection feature not implemented',
			'common.selectLocationFailed' => 'Failed to select location',
			'common.sendCardNotImplemented' => 'Card sending feature not implemented',
			'common.voiceSendFailed' => 'Failed to send voice',
			'common.featureNotImplemented' => 'Feature not implemented',
			'common.sendCollectionNotImplemented' => 'Collection sending feature not implemented',
			'common.fileOpenNotImplemented' => 'File opening feature not implemented',
			'common.fileShareNotImplemented' => 'File sharing feature not implemented',
			'common.retrySuccess' => 'Resent successfully',
			'common.deleteSuccess' => 'Deleted successfully',
			'common.localDeleteSuccess' => 'Local deletion successful',
			'common.localDeleteFailed' => 'Local deletion failed',
			'common.revokeSuccess' => 'Revoked successfully',
			'common.editContentCannotBeEmpty' => 'Edit content cannot be empty',
			'common.editSuccess' => 'Edit successful',
			'common.enabled' => 'Enabled',
			'common.disabled' => 'Disabled',
			'common.fontSizeSettingUpdated' => 'Font size setting updated',
			'common.fontSizeSetting' => 'Font Size Setting',
			'common.fontTooSmallMayAffect' => 'Font is too small and may affect reading',
			'common.dragSliderAdjustFontSize' => 'Drag slider to adjust font size',
			'common.personalInfo' => 'Personal Info',
			'common.nicknameNotSet' => 'Nickname not set',
			'common.basicInfo' => 'Basic Info',
			'common.contactInfo' => 'Contact Info',
			'common.editTags' => 'Edit Tags',
			'common.quickActions' => 'Quick Actions',
			'common.noNewFriendRequests' => 'No new friend requests for now',
			'common.pleaseEnterVerificationMessage' => 'Please enter verification message',
			'common.unknownRegion' => 'Unknown region',
			'common.noCommonGroups' => 'No common groups',
			'common.noMoreInfo' => 'No more information',
			'common.verificationMessage' => 'Verification Message',
			'common.burnEnabledMessage' => ({required Object duration}) => 'After enabling: Messages will be auto-destroyed ${duration} after being read',
			'common.burnDisabledMessage' => 'After disabling: Messages will not be auto-destroyed',
			'common.noGroupAnnouncement' => 'No group announcement',
			'common.featureComingSoon' => 'Feature coming soon',
			'common.understood' => 'Understood',
			'common.noProblem' => 'No problem',
			'common.onMyWay' => 'On my way',
			'common.operationOptions' => 'Operation Options',
			'common.copyTextContent' => 'Copy text content',
			'common.shareWithOtherFriends' => 'Share with other friends',
			'common.addTagsToFavorites' => 'Add tags to favorites',
			'common.addRemarkToFavorites' => 'Add remark to favorites',
			'common.deleteThisCollection' => 'Delete this collection',
			'common.changeSuccess' => 'Changed successfully',
			'common.lengthOk' => 'Length OK',
			'common.confirmNewPassword' => 'Confirm New Password',
			'common.validationPassed' => 'Validation passed',
			'common.momentsContentHint' => 'Share something...',
			'common.momentsAddMedia' => 'Add media',
			'common.momentsAllowUidsLabel' => 'Visible to these UIDs (comma-separated)',
			'common.momentsNoData' => 'No moments yet',
			'common.momentsDeleteConfirm' => 'Are you sure you want to delete this moment?',
			'common.momentsDeleteCommentConfirm' => 'Are you sure you want to delete this comment?',
			'common.momentsNotFound' => 'Moment not found or no permission to view',
			'common.momentsContentOrMediaRequired' => 'Content or media is required',
			'common.momentsPublishFailed' => 'Failed to publish',
			'common.momentsAllowComment' => 'Allow Comments',
			'common.momentsNoComments' => 'No comments yet',
			'common.momentsCommentFailed' => 'Comment failed, please try again',
			'common.momentsDeleteFailed' => 'Delete failed, please try again',
			'common.momentsReportSubmitted' => 'Report submitted',
			'common.momentsReportFailed' => 'Report failed, please try again',
			'common.momentReportReasonSpam' => 'Spam or ads',
			'common.momentReportReasonHarassment' => 'Harassment',
			'common.momentReportReasonPorn' => 'Pornography',
			'common.momentReportReasonFraud' => 'Fraud or scam',
			'common.momentReportReasonInfringement' => 'Copyright infringement',
			'common.momentReportReasonOther' => 'Other',
			'common.momentReportReasonPrompt' => 'Select a reason',
			'common.momentsLoadMoreComments' => 'Load more comments',
			'common.momentsUploadFailed' => 'Media upload failed, please try again',
			'common.saveFailed' => 'Save failed',
			'common.confirm' => 'Confirm',
			'common.success' => 'Success',
			'common.personalDisplay' => 'Personal Display',
			'common.personalSignature' => 'Personal Signature',
			'common.personalBackground' => 'Personal Background',
			'common.expression' => 'Expression',
			'common.extendedInfo' => 'Extended Info',
			'common.profession' => 'Profession',
			'common.shareFailed' => 'Share failed',
			'common.exportSuccessThenCopiedToClipboard' => ({required Object param}) => '${param} format profile exported and copied to clipboard',
			'common.setRegion' => 'Set Region',
			'common.deleteOperationAbnormal' => 'Delete operation failed, please try again',
			'common.revoking' => 'Revoking...',
			'common.editing' => 'Editing...',
			'common.messageIdCannotBeEmpty' => 'Message ID is empty, cannot perform operation',
			'common.startRevokeMessageFlow' => 'Recalling message',
			'common.revokeMessageTracking' => 'Processing recall',
			'common.useNewActionMechanism' => 'Processing',
			'common.revokeMessageSendResult' => 'Recall result',
			'common.revokeRequestSendComplete' => 'Recall request sent',
			'common.revokeFailed' => 'Revoke failed',
			'common.revokeMessageException' => 'Recall error',
			'common.revokeOperationAbnormal' => 'Recall operation failed',
			'common.startEditMessageFlow' => 'Editing message',
			'common.editMessageTracking' => 'Processing edit',
			'common.newContent' => 'New content',
			'common.editMessageSendResult' => 'Edit result',
			'common.editRequestSendComplete' => 'Edit request sent',
			'common.editFailed' => 'Edit failed',
			'common.editMessageException' => 'Edit error',
			'common.editOperationAbnormal' => 'Edit operation failed',
			'common.error' => 'Error',
			'common.cannotOpenWebpage' => 'Cannot open webpage',
			'common.selectImageFailedWithError' => 'Failed to select image',
			'common.reactionAdded' => 'Reaction added',
			'common.reactionCancelled' => 'Reaction cancelled',
			'common.retryFailedPleaseCheckNetwork' => 'Retry failed, please check your network connection',
			'common.retryAbnormal' => 'Retry failed',
			'common.deleteFailedPleaseTryAgain' => 'Delete failed, please try again',
			'common.deleteFailedPleaseCheckNetwork' => 'Delete failed, please check your network connection',
			'common.seconds' => 'seconds',
			'common.settingFailedPleaseTryAgain' => 'Setting failed, please try again',
			'common.partialDeleteSuccess' => ({required Object success, required Object fail}) => 'Partial delete success: ${success} successful, ${fail} failed',
			'common.recordingCancelled' => 'Recording cancelled',
			'common.pullOfflineMessagesFailed' => 'Failed to pull offline messages',
			'common.pullOfflineMessagesAbnormal' => 'Failed to pull offline messages',
			'common.logoutRequestFailedPleaseCheckNetwork' => 'Logout request failed, please check your network connection',
			'common.permissionOnlySupportAndroidAndIos' => 'Permission only supports Android and iOS',
			'common.chatStatusFailed' => 'Failed',
			'common.chatErrorInDenylist' => 'You are on their blacklist',
			'common.notificationFriendRequest' => 'Friend Request',
			'common.notificationFriendRequestBody' => ({required Object requesterName}) => '${requesterName} wants to add you as a friend',
			'common.notificationGroupInvite' => 'Group Invite',
			'common.notificationGroupInviteBody' => ({required Object inviterName, required Object groupName}) => '${inviterName} invited you to join ${groupName}',
			'common.youRevokedMessage' => 'You revoked a message',
			'common.otherRevokedMessage' => 'The other party revoked a message',
			'common.networkFailureTryAgain' => 'Network error. Please try again!',
			'common.networkNotAvailable' => 'No internet connection.',
			'common.pleaseCheckNetworkConnection' => 'Please check your network connection.',
			'common.lastSeenMinutesAgo' => ({required num n}) => _root.common.timeMinutesAgo(n: n),
			'common.lastSeenHoursAgo' => ({required num n}) => _root.common.timeHoursAgo(n: n),
			'common.lastSeenDaysAgo' => ({required num n}) => _root.common.timeDaysAgo(n: n),
			'common.fontSettings' => _root.common.fontSizeSetting,
			'common.retryingSend' => 'Retrying send...',
			'common.quickReplyOk' => 'OK',
			'common.quickReplyOkThanks' => 'OK, thanks',
			'common.noDetailedInfo' => 'This user has not set detailed personal information',
			'common.noNewRegisteredUsers' => 'No new registered users Please check back later',
			'common.newRegisteredUsersTip' => 'Recently registered users are shown here, you can add them as friends',
			'common.noFavoritesYet' => 'No favorites yet. Start collecting interesting messages!',
			'common.fontPreviewText' => 'This is the body text. You can see how different font sizes look here.',
			'common.smaller' => 'Smaller',
			'common.currentFontScale' => ({required Object param1, required Object param2}) => 'Current: ${param1} ${param2}%',
			'common.groupAnnouncementExpiry' => ({required Object time}) => 'Expires: ${time}',
			'common.groupAlbumCreateFailed' => 'Create failed, please try again',
			'common.groupAlbumDeleteTitle' => 'Delete Album',
			'common.groupAlbumDeleteConfirm' => ({required Object name}) => 'Delete album「${name}」?',
			'common.groupAlbumDeleted' => 'Album deleted',
			'common.groupAlbumDeleteFailed' => 'Delete failed, please try again',
			'common.groupAlbumRenameFailed' => 'Update failed, please try again',
			'common.groupAlbumUploadTooltip' => 'Upload photo',
			'common.groupAlbumDeleteTooltip' => 'Delete album',
			'common.groupAlbumNoAlbum' => 'No albums yet',
			'common.groupAlbumPhotoReadFailed' => 'Failed to read photo, please retry',
			'common.groupAlbumPhotoUploaded' => 'Photo uploaded',
			'common.groupAlbumPhotoUploadFailed' => 'Upload failed, please try again',
			'common.groupAlbumUploadRetryFailed' => ({required Object count}) => 'Retry uploading ${count} failed photos',
			'common.groupAlbumPhotoUploadedPartial' => ({required Object success, required Object fail}) => '${success} uploaded, ${fail} failed',
			'common.groupAlbumCreateTooltip' => 'New album',
			'common.groupAlbumPhotoBatchDeleteTitle' => 'Bulk delete photos',
			'common.groupAlbumPhotoBatchDeleteConfirm' => ({required Object count}) => 'Delete ${count} selected photos?',
			'common.groupAlbumPhotoDeleteFailed' => 'Delete failed, please try again',
			'common.groupAlbumPhotoDeletedAll' => ({required Object count}) => 'Deleted ${count} photos',
			'common.groupAlbumPhotoDeletedPartial' => ({required Object success, required Object fail}) => 'Deleted ${success}, ${fail} failed',
			'common.groupAlbumPhotoDeleteTitle' => 'Delete Photo',
			'common.groupAlbumPhotoDeleteConfirm' => 'Delete this photo?',
			'common.groupAlbumPhotoDeleted' => 'Photo deleted',
			'common.groupAlbumPhotoBatchDeleteTooltip' => 'Bulk delete',
			'common.groupAlbumPhotoExitSelection' => 'Exit selection',
			'common.groupAlbumPhotoOpenFailed' => 'Cannot open photo link',
			'common.groupAlbumPhotoNotFound' => 'Photo not found or deleted',
			'common.groupAlbumPhotoOpenExternal' => 'Open in app',
			'common.groupAlbumPhotoCoverUpdated' => 'Set as album cover',
			'common.groupAlbumPhotoCoverFailed' => 'Set cover failed, please try again',
			'common.groupAlbumPhotoNext' => 'Next',
			'common.groupAlbumPhotoResolution' => 'Resolution',
			'common.groupAlbumPhotoUploader' => 'Uploaded by',
			'common.sectionDisplay' => 'Display',
			'common.sectionTheme' => 'Theme',
			'common.selectLanguage' => 'Select Language',
			'common.completionSuggestions' => 'Suggestions:',
			'common.sectionGeneral' => 'General',
			'common.sectionPrivacySecurity' => 'Privacy & Security',
			'common.sectionHelpAbout' => 'Help & About',
			'common.msgOnlyVisibleToParties' => 'Message readable only by sender and recipient',
			'common.msgNotEncrypted' => 'Message transmitted unencrypted',
			'common.unreadCount' => ({required Object count}) => '${count} unread',
			'common.durationMinutes' => ({required Object count}) => '${count}min',
			'common.durationSeconds' => ({required Object count}) => '${count}s',
			'common.rechargeAmountError' => 'Please enter an amount between ¥0.01 and ¥10,000',
			'common.rechargeSuccess' => 'Top up successful',
			'common.rechargeConfirm' => 'Confirm Top Up',
			'common.transactionHistory2' => 'Transaction History',
			'common.noTransactionHistory' => 'No transactions yet',
			'common.transactionTypeIncome' => 'Top Up',
			'common.transactionTypeExpense' => 'Purchase',
			'common.sectionLoginCredentials' => 'Login Credentials',
			'common.channelInvitations' => 'Channel Invitations',
			'common.acceptInvitationFailed' => 'Failed to accept invitation',
			'common.rejectInvitationFailed' => 'Failed to reject invitation',
			'common.invitationAccepted' => 'Invitation accepted',
			'common.invitationRejected' => 'Invitation rejected',
			'common.invitationStatusPending' => 'Pending',
			'common.invitationStatusAccepted' => 'Accepted',
			'common.invitationStatusRejected' => 'Rejected',
			'common.invitationStatusExpired' => 'Expired',
			'common.invitationStatusCancelled' => 'Cancelled',
			'common.invitationStatusUnknown' => 'Unknown',
			'common.noReceivedInvitations' => 'No invitations received',
			'common.noSentInvitations' => 'No invitations sent',
			'common.processingDots' => 'Processing...',
			'common.purchaseFailed' => 'Purchase failed, please try again',
			'common.purchaseSuccess' => 'Purchase successful',
			'common.noOrders' => 'No orders yet',
			'common.orderDetailLoadFailed' => 'Failed to load order details',
			'common.orderNoLabel' => ({required Object no}) => 'Order No: ${no}',
			'common.orderStatusCancelled' => 'Cancelled',
			'common.orderStatusUnknown' => 'Unknown',
			'common.fileOpenFailed' => 'Unable to open this file',
			'common.e2eeLocalBackup' => 'Local Backup',
			'common.e2eeLocalBackupDesc' => 'Export encrypted backup file locally or to cloud',
			'common.e2eeDeleteKey' => 'Delete Key',
			'common.e2eeDeleteKeyDesc' => 'Delete locally stored key (cannot be recovered)',
			'common.e2eeCurrentKeyInfo' => 'Current Key Info',
			'common.e2eeE2EEEnabled' => 'End-to-end encryption enabled',
			'common.e2eeNoKeyDetected' => 'No E2EE Key Detected',
			'common.e2eeNoKeyDesc' => 'Please generate a key pair or restore from backup',
			'common.e2eeAboutTitle' => 'About End-to-End Encryption',
			'common.e2eeInfoPoint1' => '• Your messages are encrypted before sending, the server cannot read them',
			'common.e2eeInfoPoint2' => '• Old messages may become unreadable after changing device or deleting key',
			'common.e2eeInfoPoint3' => '• Please back up your key regularly to prevent data loss',
			'common.e2eeExportBackup' => 'Export Backup',
			'common.e2eeExportBackupDesc' => 'Generate encrypted backup file',
			'common.e2eeImportBackup' => 'Import Backup',
			'common.e2eeImportBackupDesc' => 'Restore key from backup file',
			'common.e2eeGenerateKeyConfirm' => 'Generate a new E2EE key pair?',
			'common.e2eeWarnOldMessagesLost' => '• Old messages will be unreadable',
			'common.e2eeWarnNeedNewBackup' => '• A new backup file will need to be generated',
			'common.e2eeConfirmGenerate' => 'Confirm Generate',
			'common.aiPlaintextConfirmTitle' => 'Plaintext chat with AI assistant',
			'common.aiPlaintextConfirmBody' => 'Messages and attachments in this chat are NOT end-to-end encrypted; the server can read them.',
			'common.aiPlaintextConfirmNote' => 'This device will remember your confirmation and ask again if the peer\'s identity or key changes.',
			'common.aiPlaintextConfirmOk' => 'I understand, send',
			'common.aiPlaintextConfirmCancel' => 'Cancel',
			'common.e2eeDeleteKeyConfirm' => 'Delete the current key?',
			'common.e2eeWarnCannotRestore' => '• Cannot be recovered after deletion',
			'common.e2eeWarnAllMsgsLost' => '• All E2EE messages will be unreadable',
			'common.e2eeConfirmDelete' => 'Confirm Delete',
			'common.e2eeKeyGeneratedSuccess' => 'Key Generated Successfully',
			'common.e2eeDeviceIdInfo' => ({required Object id}) => 'Device ID: ${id}',
			'common.e2eeKeyIdInfo' => ({required Object id}) => 'Key ID: ${id}',
			'common.e2eeCreatedAtInfo' => ({required Object time}) => 'Created: ${time}',
			'common.e2eeImportantNote' => 'Important Note',
			'common.e2eeWarnOldMayNotDecrypt' => '• Old messages may be unreadable',
			'common.e2eeSuggestBackupNow' => '• It is recommended to export a backup immediately',
			'common.e2eeGoBackup' => 'Go Backup',
			'common.e2eeKeyGenerateFailed' => 'Key generation failed, please try again',
			'common.e2eeKeyDeleted' => 'Key deleted',
			'common.e2eeDeleteFailed' => 'Deletion failed, please try again',
			'common.webFeatureNotification' => 'Desktop Notifications',
			'common.webFeatureNotificationDesc' => 'Receive new message alerts even when you\'re away from the page',
			'common.webQRConfirmOnPhone' => 'Please confirm login on your phone',
			'common.webQRLoginFailed' => 'Login failed',
			'common.webQRLoginSuccess' => 'Login successful',
			'common.webQRExpiresIn' => ({required Object seconds}) => 'Expires in ${seconds} seconds',
			'common.webQRStatusFailed' => 'Login failed, please try again',
			'common.webQRStatusSuccess' => 'Redirecting...',
			'common.webLoginEmptyError' => 'Please enter account and password',
			'common.webQRGenerateFailed' => 'Failed to generate QR code',
			'common.webQRTokenInvalid' => 'Invalid login token',
			'common.e2eeErrNoRecipientKey' => 'Cannot get recipient\'s device key, message not sent',
			'common.e2eeErrPeerNotOnboarded' => 'The other person has never signed in on any device yet, so the message cannot be encrypted. Please try again after they sign in.',
			'common.e2eeDecryptFailed' => 'Message cannot be decrypted',
			'common.e2eeDecryptFailedReasons' => 'This message cannot be decrypted. Possible reasons:',
			'common.e2eeDecryptReasonOtherDevice' => '• You logged in on another device',
			'common.e2eeDecryptReasonKeyExpired' => '• Device key has expired',
			'common.e2eeDecryptReasonDataCorrupt' => '• App data is corrupted',
			'common.e2eeDecryptChooseSolution' => 'Please choose a solution:',
			'common.e2eeDecryptRecreateHint' => 'Note: after recreating, the other party needs to fetch your new key; encrypted messages not yet delivered during the change may not be resent automatically. Message history is not affected.',
			'common.e2eePeerKeyChanged' => 'This contact\'s safety number has changed (they may have reinstalled the app or switched devices). If security matters to you, verify their identity through another channel.',
			'common.complianceKeyChangedTitle' => 'Compliance audit key has changed',
			'common.complianceKeyChangedBody' => 'The compliance audit public key from the server does not match the locally pinned value. If this is an intentional key rotation by your administrator, tap "Confirm rotation". Otherwise, do not send encrypted messages and contact your administrator.',
			'common.complianceKeyChangedActionConfirm' => 'Confirm rotation',
			'common.complianceKeyChangedActionKeep' => 'Not now',
			'common.e2eeDecryptActionRecreateKey' => 'Recreate key (recommended)',
			'common.e2eeDecryptActionRelogin' => 'Log in again',
			'common.e2eeDecryptActionRemindLater' => 'Remind me later',
			'common.e2eeBackupExportTitle' => 'Export E2EE Backup',
			'common.e2eeBackupPwdCantRecover' => '• Backup password cannot be recovered, please remember it!',
			'common.e2eeBackupStoreMultipleNote' => '• Store backup file in multiple secure locations (email, cloud, USB)',
			'common.e2eeBackupPwdLabel' => 'Backup Password *',
			'common.e2eeBackupPwdHint' => 'At least 12 chars, with upper/lowercase letters, numbers and special symbols',
			'common.e2eeBackupConfirmPwdLabel' => 'Confirm Password *',
			'common.e2eeBackupConfirmPwdHint' => 'Enter password again',
			'common.e2eeBackupNoteLabel' => 'Note (optional)',
			'common.e2eeBackupNoteHint' => 'e.g. Main phone backup - Jan 2026',
			'common.e2eeBackupPwdStrengthLabel' => 'Password strength',
			'common.e2eeBackupPwdWeak' => 'Weak - add more complexity',
			'common.e2eeBackupPwdMedium' => 'Medium - add more length or complexity',
			'common.e2eeBackupPwdStrong' => 'Strong - acceptable',
			'common.e2eeBackupPwdVeryStrong' => 'Very strong - secure',
			'common.e2eeBackupGenerateBtn' => 'Generate backup file',
			'common.e2eeBackupFileGenerated' => 'Backup file generated!',
			'common.e2eeBackupShareBtn' => 'Share via email / cloud',
			'common.e2eeBackupShareContent' => 'This is my Imboy E2EE key backup file. Keep it safe and do not share with others.',
			'common.e2eeBackupErrPwdMismatch' => 'Passwords do not match',
			'common.e2eeBackupErrNoKeyData' => 'Unable to retrieve key data',
			'common.e2eeBackupErrExportFailed' => 'Export failed, please try again',
			'common.e2eeBackupErrShareFailed' => 'Share failed, please try again',
			'common.e2eeBackupExportSuccessTitle' => 'Backup exported successfully',
			'common.e2eeBackupExportSuccessBody' => 'Your E2EE key backup has been successfully generated.',
			'common.e2eeBackupImportantNoteColon' => 'Important:',
			'common.e2eeBackupKeepSafe' => '• Keep the backup file and password safe',
			'common.e2eeBackupStoreMultipleLoc' => '• Store the file in multiple secure locations',
			'common.e2eeBackupPwdCantRecoverNote' => '• Password cannot be recovered, please remember it',
			'common.e2eeBackupImportTitle' => 'Import E2EE Backup',
			'common.e2eeBackupImportGuide' => 'Import Instructions',
			'common.e2eeBackupImportReplaceKey' => '• Importing will replace the current E2EE key',
			'common.e2eeBackupImportTrustedSource' => '• Ensure the backup file comes from a trusted source',
			'common.e2eeBackupSelectFile' => 'Select backup file',
			'common.e2eeBackupSelectFileHint' => 'Tap to select backup file (.enc)',
			'common.e2eeBackupInfoTitle' => 'Backup info',
			'common.e2eeBackupVersionLabel' => 'Version',
			'common.e2eeBackupAlgorithmLabel' => 'Algorithm',
			'common.e2eeBackupFileSizeLabel' => 'File size',
			'common.e2eeBackupFileBytes' => ({required Object bytes}) => '${bytes} bytes',
			'common.e2eeBackupGeneratedFile' => ({required Object name}) => 'File: ${name}',
			'common.e2eeBackupFileValid' => '✓ File format is valid',
			'common.e2eeBackupImportPwdHint' => 'Enter the password set during backup',
			'common.e2eeBackupImportBtn' => 'Import key',
			'common.e2eeBackupErrSelectFile' => 'Failed to select file, please try again',
			'common.e2eeBackupErrValidateFailed' => 'File validation failed, please check file format',
			'common.e2eeBackupErrImportFailed' => 'Import failed, please check your password',
			'common.e2eeBackupImportSuccessTitle' => 'Import successful',
			'common.e2eeBackupImportSuccessBody' => 'E2EE key has been restored successfully!',
			'common.e2eeBackupImportSuccessNote' => 'Note: Only group sessions included in this backup and written successfully can unlock their corresponding history. One-to-one history cannot be recovered because 1:1 keys are not backed up across devices.',
			'common.e2eeBackupHistoryGrantTitle' => 'Restore historical group keys',
			'common.e2eeBackupHistoryGrantBody' => ({required Object count}) => 'This separately authorizes this device to restore ${count} group keys and decrypt history only within each membership generation and message sequence range. Identity keys are already restored; canceling skips these group keys.',
			'common.e2eeBackupHistoryRestoreResult' => ({required Object restored, required Object omitted}) => 'Historical group keys: ${restored} authorized and restored, ${omitted} omitted',
			'common.e2eeBackupErrAccountMismatch' => 'This backup belongs to a different account; restore rejected',
			'common.e2eeBackupErrStaleBackup' => 'This backup is older than the most recent successful restore on this device (possible replay); rejected',
			'common.e2eeBackupRestorePartialTitle' => 'Partially completed',
			'common.e2eeBackupRestorePartialBody' => ({required Object written, required Object total}) => 'E2EE keys restored; group key restore interrupted (${written}/${total} entries written). Re-import the same backup to resume — repeated writes are safe',
			'common.e2eeBackupSafetyNumberChangedNote' => 'Your identity key has changed, so safety numbers with your contacts will change. Please re-verify',
			'common.e2eeBackupCreatedAtRow' => 'Created at',
			'common.e2eeBackupCloudUploadBtn' => 'Back up to cloud',
			'common.e2eeBackupCloudUploadSuccess' => ({required Object version}) => 'Backed up to cloud (version ${version})',
			'common.e2eeBackupErrCloudUploadFailed' => 'Cloud backup failed, please retry',
			'common.e2eeBackupCloudRestoreTitle' => 'Restore from cloud backup',
			'common.e2eeBackupCloudRestoreHint' => ({required Object version}) => 'Cloud backup detected (version ${version})',
			'common.e2eeBackupCloudRestoreBtn' => 'Restore from cloud',
			'common.e2eeBackupCloudRestoreConfirmNote' => 'Restoring will overwrite the current E2EE keys on this device',
			'common.e2eeBackupCloudPwdHint' => 'Enter your backup passphrase',
			'common.e2eeBackupErrNoCloudBackup' => 'No cloud backup found',
			'common.e2eeBackupErrCloudPwd' => 'Wrong passphrase or corrupted backup',
			'common.e2eeBackupErrCloudRestoreFailed' => 'Cloud restore failed, please retry',
			'common.e2eeBackupUrlImportTitle' => 'Or import from a link',
			'common.e2eeBackupUrlImportHint' => 'Paste the backup file URL (HTTPS only); it will be downloaded and verified automatically',
			'common.e2eeBackupUrlFieldLabel' => 'Backup file URL',
			'common.e2eeBackupUrlFieldHint' => 'https://...',
			'common.e2eeBackupUrlImportBtn' => 'Download and verify',
			'common.e2eeBackupUrlDownloading' => 'Downloading…',
			'common.e2eeBackupErrUrlInvalid' => 'Invalid URL, HTTPS only',
			'common.e2eeBackupErrUrlDownload' => 'Download failed, please check the URL and network',
			'common.e2eeBackupErrUrlTimeout' => 'Download timed out, please retry',
			'common.e2eeBackupErrUrlTls' => 'Secure connection failed, unable to verify server certificate',
			'common.e2eeBackupErrUrlHttp' => 'Server returned an error',
			'common.e2eeBackupErrUrlEmpty' => 'Server returned empty content',
			'common.e2eeBackupErrUrlTooLarge' => 'File too large (exceeds 10MB limit)',
			'common.passwordEncryptFailed' => 'Password encryption failed',
			'common.initConfigTimeout' => 'Config fetch timed out: please check network or server status',
			'common.initConfigNetworkError' => ({required Object code}) => 'Network or server error (HTTP ${code})',
			'common.initConfigProtocolError' => 'Server returned an invalid protocol response',
			'common.initConfigFetchFailed' => 'Failed to fetch config, please check your network connection',
			'common.initConfigDecryptFailed' => 'Configuration decryption failed: the app and server security keys do not match. Please update the app or contact support.',
			'common.saveFailedRetry' => 'Save failed, please try again',
			'common.downloadFileNotFound' => 'Download file not found, please retry',
			'common.downloadHashRetrying' => ({required Object retry, required Object max}) => 'File verification failed, re-downloading (${retry}/${max})',
			'common.downloadHashFailed' => 'File verification failed repeatedly, please check your network and retry',
			'common.buttonBackHome' => 'Back to Home',
			'common.featureNotEnabled' => 'This feature is not enabled',
			_ => null,
		} ?? switch (path) {
			'common.featureDisabledName' => ({required Object name}) => '${name} is not enabled and temporarily unavailable',
			'common.imageLoadFailed' => 'Load failed',
			'common.loadFailedWithError' => ({required Object error}) => 'Load failed: ${error}',
			'common.webAudioNotSupported' => 'Voice messages are not supported on the web platform',
			'common.e2eeKeyRecreationFailed' => ({required Object error}) => 'Key creation failed: ${error}',
			'common.redPacket' => 'Red Packet',
			'common.transfer' => 'Transfer',
			'common.withdraw' => 'Withdraw',
			'common.redPacketSend' => 'Send Red Packet',
			'common.redPacketDetail' => 'Red Packet Details',
			'common.transferSend' => 'Send Transfer',
			'common.greetingDefault' => 'Best wishes!',
			'common.transferAmountYuan' => ({required Object amount}) => 'Transfer: ${amount} CNY',
			'common.insufficientBalance' => 'Insufficient Balance',
			'common.withdrawSuccess' => 'Withdrawal Successful',
			'common.withdrawConfirm' => 'Confirm Withdrawal',
			'common.withdrawFeeNotice' => 'Fees and arrival time are subject to actual settlement',
			'common.withdrawAmountError' => 'Amount must be at least ¥0.01',
			'common.withdrawAccountEmpty' => 'Please enter your withdrawal account',
			'common.withdrawMethod' => 'Withdrawal Method',
			'common.withdrawAmountLabel' => 'Withdrawal Amount',
			'common.withdrawAlipay' => 'Alipay',
			'common.withdrawWechat' => 'WeChat',
			'common.walletBalanceLabel' => ({required Object balance}) => 'Wallet Balance ￥${balance}',
			'common.withdrawAccountHintAlipay' => 'Withdrawal Account (email or phone number)',
			'common.withdrawAccountHintWechat' => 'Withdrawal Account (WeChat ID)',
			'common.withdrawAlipayFormatError' => 'Please enter a valid Alipay email or phone number',
			'common.withdrawWechatFormatError' => 'Please enter a valid WeChat ID (6-20 characters, starting with a letter)',
			'common.withdrawConfirmAmount' => ({required Object amount}) => 'Withdrawal Amount: ￥${amount}',
			'common.withdrawConfirmMethod' => ({required Object method}) => 'Withdrawal Method: ${method}',
			'common.withdrawConfirmAccount' => ({required Object account}) => 'Withdrawal Account: ${account}',
			'common.contactInfoNotSynced' => 'Contacts not synced',
			'common.logoutFailed' => 'Logout failed',
			'common.notLoggedIn' => 'Not logged in',
			'common.insufficientBalanceTitle' => 'Insufficient Balance',
			'common.insufficientBalanceContent' => ({required Object currency, required Object balance, required Object price}) => 'Current balance ${currency} ${balance}, requires ${currency} ${price}. Please top up first.',
			'common.goRecharge' => 'Top Up',
			'common.showPassword' => 'Show password',
			'common.hidePassword' => 'Hide password',
			'common.turnOnFlashlight' => 'Turn on flashlight',
			'common.turnOffFlashlight' => 'Turn off flashlight',
			'common.pauseScan' => 'Pause scanning',
			'common.resumeScan' => 'Resume scanning',
			'common.enterFullscreen' => 'Enter fullscreen',
			'common.exitFullscreen' => 'Exit fullscreen',
			'common.developer' => 'Developer',
			'common.fontSizeOptionSmall' => 'Small',
			'common.fontSizeOptionNormal' => 'Standard',
			'common.fontSizeOptionMedium' => 'Medium',
			'common.fontSizeOptionLarge' => 'Large',
			'common.fontSizeOptionExtraLarge' => 'Extra large',
			'common.fontSizeOptionHuge' => 'Huge',
			'common.searchFailedRetry' => 'Search failed, please try again',
			'common.searchDisabledTitle' => 'Message search unavailable',
			'common.searchDisabledByEncryption' => 'End-to-end encryption is on, so the server cannot read your messages and full-text search is not available',
			'common.amountMustPositive' => 'Amount must be greater than 0',
			'common.answer' => 'Answer',
			'common.collapse' => 'Collapse',
			'common.declineCall' => 'Decline',
			'common.e2eeRecoveryKeyTitle' => 'Recovery Key',
			'common.e2eeUseRecoveryKey' => 'Generate recovery key (backup credential if you forget your passphrase)',
			'common.e2eeRecoveryKeySaveNote' => 'Save this recovery key now (take a screenshot or store it in a password manager). If you forget your passphrase, it is the only credential that can decrypt your backup; once lost, the backup cannot be recovered.',
			'common.e2eeRecoveryKeyCopiedAutoClear' => ({required Object seconds}) => 'Recovery key copied. The clipboard will be cleared in ${seconds} seconds — save it now.',
			'common.e2eeErrAttachmentSeal' => 'Failed to seal the encrypted attachment; the file was not uploaded. Please try again later',
			'common.e2eeErrForwardPlaintextTarget' => 'The target chat is not end-to-end encrypted, so the encrypted attachment cannot be forwarded',
			'common.e2eeErrForwardUndecryptable' => 'The original encrypted attachment cannot be decrypted on this device; forwarding failed',
			'common.e2eeRetryFailedMessages' => 'Retry messages that failed to decrypt',
			'common.e2eeRetryFailedDone' => ({required Object count}) => 'Retried ${count} messages that failed to decrypt',
			'common.e2eeRetryFailedNone' => 'No failed messages to retry',
			'common.e2eeModeStandard' => 'Standard mode',
			'common.e2eeModeCompliance' => 'Compliance encryption',
			'common.e2eeModeStrict' => 'End-to-end encryption',
			'common.enterAmount' => 'Please enter an amount',
			'common.expandFull' => 'Expand',
			'common.justNow' => 'Just now',
			'common.minutesAgo' => 'minutes ago',
			'common.hoursAgo' => 'hours ago',
			'common.me' => 'Me',
			'common.minimize' => 'Minimize',
			'common.momentsHasFailedUploads' => 'Some media failed to upload. Retry or remove them before posting.',
			'common.noHistory' => 'No history yet',
			'common.noNewRegisteredUsersTitle' => 'No newly registered users',
			'common.payReceiveSuccess' => 'Payment received!',
			'common.purchaseConfirming' => 'Payment is being confirmed. Check your order status shortly.',
			'common.reconnecting' => 'Poor connection, reconnecting…',
			'common.redPacketBrand' => 'IMBoy Red Packet',
			'common.redPacketDialogTitle' => 'A red packet for you',
			'common.redPacketDialogSubtitle' => 'Wishing you good fortune and prosperity',
			'common.redPacketTotalAmount' => 'Total Amount',
			'common.redPacketSingleAmount' => 'Amount per Red Packet',
			'common.redPacketCount' => 'Number of Red Packets',
			'common.redPacketCountUnit' => 'packets',
			'common.redPacketCountEmpty' => 'Please enter the number of red packets',
			'common.redPacketCountMin' => 'The number of red packets must be at least 1',
			'common.redPacketAmountTooSmall' => 'Total amount must be at least ¥0.01 per red packet',
			'common.redPacketGreetingLabel' => 'Message / Greeting',
			'common.redPacketCurrentLucky' => 'Current mode: Lucky Red Packet',
			'common.redPacketCurrentNormal' => 'Current mode: Normal Red Packet',
			'common.redPacketSwitchToLucky' => 'Switch to Lucky Red Packet',
			'common.redPacketSwitchToNormal' => 'Switch to Normal Red Packet',
			'common.redPacketStuffLucky' => 'Send Lucky Red Packet',
			'common.redPacketStuffNormal' => 'Send Normal Red Packet',
			'common.redPacketReceiverLabel' => ({required Object uid}) => 'User: ${uid}',
			'common.redPacketView' => 'View Red Packet',
			'common.redPacketFetchError' => 'Error loading red packet details',
			'common.redPacketFetchFailed' => 'Failed to load red packet details',
			'common.redPacketNotFound' => 'Red packet not found or has been deleted',
			'common.switchCamera' => 'Switch Camera',
			'common.timeNowShort' => 'now',
			'common.timeMinutesShort' => ({required Object count}) => '${count}m',
			'common.timeHoursShort' => ({required Object count}) => '${count}h',
			'common.timeDaysShort' => ({required Object count}) => '${count}d',
			'common.transferAccepted' => 'Received',
			'common.transferAmountLabel' => 'Transfer Amount',
			'common.transferConfirm' => 'Confirm Transfer',
			'common.transferDefaultRemark' => 'Transfer to a friend',
			'common.transferMinAmountError' => 'The minimum transfer amount is ¥0.01',
			'common.transferPending' => 'Waiting for the recipient to confirm',
			'common.transferReceiving' => 'Receiving...',
			'common.transferRefunded' => 'Returned',
			'common.transferRemarkLabel' => 'Transfer Note',
			'common.transferTapToReceive' => 'Tap to receive',
			'common.uploadPartialFailed' => ({required Object count}) => '${count} items failed to upload',
			'common.voiceSttConverting' => 'Transcribing...',
			'common.voiceSttNotConfigured' => 'Voice-to-text is not configured yet',
			'common.voiceSttPreviewTitle' => 'Voice-to-Text Preview',
			'common.collectedVideoFormatIncorrectCannotFindVideoUri' => 'Unsupported video format, the video could not be found',
			'common.retry' => 'Retry',
			'common.retrying' => 'Retrying…',
			'common.denylistResultUnknown' => 'The result is unknown. Check the blocklist before trying again.',
			'common.denylistLocalNotSynced' => 'The server processed the request, but local state is not synced.',
			'common.friendConfirmResultUnknown' => 'Friend confirmation result is unknown. Check the friendship before trying again.',
			'common.legacyUploadRecoveryTitle' => 'Attachment recovery',
			'common.legacyUploadRecoveryBody' => 'The original upload record is kept. Check chat history first; if the original message was not sent, select a file to send as a new message.',
			'common.legacyUploadSelectOriginal' => 'Select file and send new message',
			'common.legacyUploadOutboxCheck' => 'The message may already be queued. Check the chat history before sending again.',
			'common.legacyUploadRecoveryMismatch' => 'The selected file does not match or recovery is unavailable.',
			'common.legacyUploadRecoveryContinues' => 'Attachment recovered; continuing the original message.',
			'common.legacyUploadReturnToOriginalPage' => 'The upload is incomplete. Return to the original screen, select the file again and submit; the old record is kept.',
			'common.f2fLocationRequired' => 'Enable location permission and services, then try again with nearby friends.',
			'common.f2fMemberHint' => 'Tap a friend’s avatar to view their profile and add them.',
			'common.pleaseSelectLocation' => 'Please select a location',
			'common.myLocation' => 'My location',
			'common.searchConversations' => 'Conversations',
			'common.webpageLoadProblem' => 'There was a problem loading page content. Please retry.',
			'common.webReadOnlySettingsHint' => 'Read only on the web. Make changes in the app.',
			'common.legacyUploadCheckLocal' => 'Check local send status',
			'common.textTooLarge' => 'Text exceeds 64 KiB. Edit it and try again.',
			'common.e2eeBackupDeviceKeySyncPending' => 'Note: device identity sync is not finished yet, so this device may temporarily be unable to decrypt new messages; signing in again completes the sync automatically',
			'common.e2eeBackupSetupBlockedToast' => 'Complete key backup setup first',
			'common.e2eeBackupSetupBody' => 'Set a recovery passphrase and upload a cloud backup so encrypted chat history can be restored on a new device or after reinstalling; without a backup, past messages cannot be decrypted on a new device.',
			'common.e2eeBackupSetupBusyHint' => 'Encrypting on this device and uploading to the cloud; on a weak network you can tap “Later” below to skip for now',
			'common.e2eeBackupSetupLater' => 'Later (you will be reminded again at next launch)',
			'common.e2eeBackupSetupLaterConfirmBody' => 'If you skip setup, these encrypted chats cannot be decrypted or recovered after switching devices or reinstalling. You will be reminded again at next launch.',
			'common.e2eeBackupSetupLaterConfirmLeave' => 'Skip for now',
			'common.e2eeBackupSetupLaterConfirmStay' => 'Continue setup',
			'common.e2eeBackupSetupLaterConfirmTitle' => 'Skip backup setup?',
			'common.e2eeBackupSetupPostponedToast' => 'Postponed; you will be reminded again at next launch',
			'common.e2eeBackupSetupPwdHint' => 'Choose your own recovery passphrase, or tap below to generate a random recovery key',
			'common.e2eeBackupSetupPwdTooShort' => 'Passphrase must be at least 8 characters',
			'common.e2eeBackupSetupSavedNote' => 'The recovery passphrase is stored in this device\'s secure storage; it will be reused automatically to re-upload the backup whenever keys change, without asking again.',
			'common.e2eeBackupSetupSubmit' => 'Finish and upload cloud backup',
			'common.e2eeBackupSetupTimeoutToast' => 'Upload timed out. Check the network and try again, or set up later',
			'common.e2eeBackupSetupTitle' => 'Protect your encrypted history',
			'common.e2eeBackupSetupUploading' => 'Uploading…',
			'common.e2eeBackupSetupWeakHint' => 'This passphrase is short; 12 characters or more is recommended, or use a random key via “Generate recovery key” below',
			'common.attachmentRecoveryUnavailable' => 'The original attachment could not be recovered. The task was kept.',
			'common.attachmentRecoveryContinue' => 'Recover selected attachment',
			'common.attachmentRecoveryCheckSubmission' => 'Check the original page to confirm whether your changes were submitted.',
			'common.attachmentRecoveryReselect' => 'Select the file again on the original page to start a new upload.',
			'complaint.complaint' => 'Complaint',
			'complaint.e2eeConsentTitle' => 'Submit encrypted evidence',
			'complaint.e2eeConsentBody' => 'This message is end-to-end encrypted and the server cannot see its content. Submitting an excerpt will disclose the selected plaintext to moderators for review. Do you consent?',
			'complaint.e2eeConsentSubmit' => 'Consent & submit evidence',
			'complaint.e2eeConsentDecline' => 'Report only (no content)',
			'complaintReason.spam' => 'Spam',
			'complaintReason.harassment' => 'Harassment',
			'complaintReason.inappropriate' => 'Inappropriate content',
			'complaintReason.other' => 'Other',
			'contact.blocked' => 'Blocked',
			'contact.applyChanges' => 'Please restart the app to apply the changes.',
			'contact.inputNewTag' => 'Enter new tag...',
			'contact.denylist' => 'Blocklist',
			'contact.denylistEmpty' => 'Blocklist is empty',
			'contact.favoriteGroupTagsEtc' => 'Favorite names, group names, tags, etc.',
			'contact.newFriend' => 'New friends',
			'contact.recommendToFriend' => 'Recommend to friends',
			'contact.remark' => 'Remark',
			'contact.remarksTags' => 'Remarks and tags',
			'contact.selectAGroup' => 'Select a group',
			'contact.selectFriends' => 'Select friends',
			'contact.tags' => 'Tags',
			'contact.suggestedTags' => 'Suggested Tags',
			'contact.pleaseEnterRemark' => 'Please enter remark',
			'contact.enterRemark' => 'Enter remark name',
			'contact.pleaseEnterTags' => 'Please enter tags',
			'contact.momentsVisibilityFriends' => 'Friends Only',
			'contact.tagLengthExceeded' => ({required Object param}) => 'Tag length cannot exceed ${param} characters',
			'contact.maxTagsExceeded' => ({required Object param}) => 'Maximum ${param} tags allowed',
			'contact.selectedTags' => ({required Object param, required Object max}) => 'Selected tags (${param}/${max})',
			'contact.friendRequestSent' => 'Sent',
			'contact.channelMaxTagsCount' => 'Maximum 8 tags allowed',
			'contact.tagInputHint' => 'Enter tag...',
			'customerService.entryTitle' => 'Support Workspace',
			'customerService.entrySubtitle' => 'Claim and handle queued customer conversations',
			'customerService.title' => 'Support Workspace',
			'customerService.tabQueued' => 'Queued',
			'customerService.tabActive' => 'Active',
			'customerService.tabClosed' => 'Closed',
			'customerService.countUnavailable' => '--',
			'customerService.orgSelectorLabel' => 'Organization',
			'customerService.noSeatTitle' => 'No eligible seat available',
			'customerService.noSeatHint' => 'You have no enabled customer-service seat. Contact your organization administrator',
			'customerService.waitingJustNow' => 'just now',
			'customerService.waitingMinutes' => ({required Object n}) => '${n} min',
			'customerService.waitingHoursMinutes' => ({required Object h, required Object m}) => '${h} h ${m} min',
			'customerService.waitingDaysHours' => ({required Object d, required Object h}) => '${d} d ${h} h',
			'customerService.sourceWidget' => 'Web',
			'customerService.sourceLabel' => 'Source',
			'customerService.queuedEmptyTitle' => 'No queued conversations',
			'customerService.queuedEmptyHint' => 'Pull to refresh — new conversations will appear here',
			'customerService.loadingMore' => 'Loading more…',
			'customerService.loadMoreFailed' => 'Failed to load more, scroll up to retry',
			'customerService.noMore' => 'No more conversations',
			'customerService.claimAction' => 'Claim',
			'customerService.claimSuccess' => 'Claimed',
			'customerService.claimConflict' => 'This conversation was claimed by another seat or its state changed. The queue has been refreshed',
			'customerService.claimOffboardingRequired' => 'Offboarding handover in progress; claiming is unavailable',
			'customerService.claimForbidden' => 'Seat is suspended; claiming is unavailable',
			'customerService.claimFailed' => 'Claim failed, please try again later',
			'customerService.seatAtCapacity' => 'Seat concurrency is full (active sessions reached the limit). Close an active session or ask an admin to raise the limit',
			'customerService.activeEmptyTitle' => 'No active conversations',
			'customerService.activeEmptyHint' => 'Claim a conversation from the queue and it will appear here',
			'customerService.closedEmptyTitle' => 'No closed conversations',
			'customerService.closedEmptyHint' => 'Closed conversations will be archived here',
			'customerService.loadFailedTitle' => 'Failed to load',
			'customerService.offlineHint' => 'Network unavailable, please check your connection and retry',
			'customerService.seatSuspendedNotice' => 'Seat suspended; the queue is read-only',
			'customerService.sessionTitle' => 'Support Conversation',
			'customerService.channelUnavailable' => 'Message channel unavailable — waiting for session binding',
			'customerService.visitorLabel' => 'Customer',
			'customerService.seatLabel' => 'Seat',
			'customerService.inputHint' => 'Type a reply…',
			'customerService.attachAction' => 'Attach',
			'customerService.attachUploaded' => 'Attachment uploaded',
			'customerService.attachPreviewTitle' => 'Attachment preview (enterprise secure channel)',
			'customerService.attachUnnamedFile' => 'Attachment',
			'customerService.attachStatusUnavailable' => ({required Object size}) => 'Unavailable · ${size}',
			'customerService.attachUnsupportedType' => 'Unsupported file type. Please choose another',
			'customerService.attachBinaryNoPreview' => 'Binary content, preview unavailable',
			'customerService.transferAction' => 'Transfer',
			'customerService.transferTitle' => 'Transfer to a seat in this organization',
			'customerService.transferEmpty' => 'No eligible customer-service seats in this organization',
			'customerService.targetAvailable' => 'Available',
			'customerService.targetBusy' => 'Busy',
			'customerService.transferConfirmTitle' => 'Confirm transfer',
			'customerService.transferConfirmBody' => ({required Object name}) => 'Transfer this conversation to ${name}? You will no longer handle it.',
			'customerService.transferSuccess' => 'Transferred',
			'customerService.transferConflict' => 'Conversation state changed. Refresh, review, and confirm again.',
			'customerService.transferFailed' => 'Transfer failed, please try again later',
			'customerService.closeAction' => 'Close conversation',
			'customerService.closeTitle' => 'Confirm close',
			'customerService.closeBody' => 'After closing, the customer will be asked to rate; the conversation becomes read-only.',
			'customerService.closeReasonLabel' => 'Reason (optional)',
			'customerService.closeReasonTooLong' => ({required Object max}) => 'Reason must be at most ${max} characters',
			'customerService.closeSuccess' => 'Conversation closed',
			'customerService.closeConflict' => 'Conversation state changed. Refresh, review, and confirm again.',
			'customerService.closeFailed' => 'Close failed, please try again later',
			'customerService.waitingRatingTitle' => 'Closed — waiting for the customer to rate',
			'customerService.ratedTitle' => 'The customer has rated this conversation',
			'customerService.ratingScoreLabel' => ({required Object score}) => 'Customer rating: ${score} stars',
			'customerService.readOnlySuspended' => 'Seat suspended; the channel is read-only and background sync has stopped',
			'customerService.offboardingRequired' => 'Offboarding handover in progress; handling has been handed over and this conversation is read-only',
			'customerService.closedReadonly' => 'Conversation closed; content is view-only',
			'customerService.ratedReadonly' => 'Conversation rated and finished; content is view-only',
			'customerService.sendFailed' => 'Send failed. Please try again later',
			'customerService.sendConflict' => 'The session state has changed; the latest state has been refreshed for you',
			'customerService.attachUploadFailed' => 'Attachment upload failed. Please retry',
			'customerService.transferredAway' => 'This conversation has been transferred to another agent and is read-only for you',
			'customerService.presenceMenuLabel' => 'Seat status',
			'customerService.presenceUnavailable' => 'Status unavailable',
			'customerService.seatDisabledNotice' => 'Seat disabled',
			'customerService.presenceStatusOnline' => 'Online',
			'customerService.presenceStatusAway' => 'Away',
			'customerService.presenceStatusBusy' => 'Busy',
			'customerService.presenceStatusOffline' => 'Offline',
			'customerService.presenceAwayAction' => 'Set away',
			'customerService.presenceResumeAction' => 'Resume auto',
			'customerService.presenceCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} sessions',
			'customerService.unreadBadgeLabel' => ({required Object n}) => '${n} unread',
			'customerService.governance.title' => 'Support governance',
			'customerService.governance.scopeNote' => 'Governance surface (owner/admin); the server\'s 403 is the final authorization verdict.',
			'customerService.governance.limitCardTitle' => 'Seat quota',
			'customerService.governance.limitUnlimited' => 'Unlimited',
			'customerService.governance.limitValueLabel' => ({required Object used, required Object limit}) => '${used}/${limit} seats',
			'customerService.governance.limitAtCapacity' => 'At capacity',
			'customerService.governance.limitAdjustAction' => 'Adjust quota',
			'customerService.governance.limitAdjustTitle' => 'Adjust seat quota',
			'customerService.governance.limitInputLabel' => 'Seat limit (positive integer, empty = unlimited)',
			'customerService.governance.limitClearAction' => 'Clear limit (unlimited)',
			'customerService.governance.limitInvalidInput' => 'Enter a positive integer',
			'customerService.governance.limitSaved' => 'Quota updated',
			'customerService.governance.seatsSectionTitle' => 'Seats',
			'customerService.governance.seatsEmpty' => 'No seats yet',
			'customerService.governance.seatEnabledBadge' => 'Enabled',
			'customerService.governance.seatSuspendedBadge' => 'Suspended',
			'customerService.governance.seatIdentityLabel' => ({required Object identity}) => 'Seat ${identity}',
			'customerService.governance.seatCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} sessions',
			'customerService.governance.seatLoadMore' => 'Load more',
			'customerService.governance.suspendAction' => 'Suspend seat',
			'customerService.governance.resumeAction' => 'Resume seat',
			'customerService.governance.suspendConfirmTitle' => 'Suspend this seat?',
			'customerService.governance.suspendConfirmBody' => 'Suspended seats cannot claim new sessions; in-progress sessions stay untouched and you can resume anytime.',
			'customerService.governance.actionDone' => 'Action applied',
			'customerService.governance.actionFailed' => 'Action failed. Please try again later',
			'customerService.governance.errorForbidden' => 'Governance denied: support governance is limited to organization owner/admin',
			'customerService.governance.errorNoDefaultWorkspace' => 'No default workspace is set for this organization; governance scope is undetermined',
			'customerService.governance.errorLoadFailed' => 'Failed to load',
			'customerService.governance.errorWithCode' => ({required Object msg, required Object code}) => '${msg} (${code})',
			'customerService.governance.seatLimitExceededHint' => ({required Object used, required Object limit}) => 'Seat quota exceeded: ${used}/${limit} in use, cannot add seats (seat_limit_exceeded)',
			'customerService.governance.retry' => 'Retry',
			'customerService.actionDraftWarning' => 'There is an unsent draft. Confirming this action will not send it.',
			'customerService.actionSendingWarning' => 'A message is being sent. Wait for completion and review before confirming.',
			'customerService.actionUploadingWarning' => 'An attachment is uploading. Wait for completion and review before confirming.',
			'customerService.actionUnconfirmedWarning' => 'A message remains unconfirmed. Review its outcome before submitting a session action.',
			'customerService.ratingUnknownTitle' => 'Rating status unknown',
			'customerService.ratingTimeLabel' => ({required Object time}) => 'Rated at: ${time}',
			'customerService.attachSave' => 'Save file',
			'customerService.attachSaved' => 'File saved',
			'customerService.attachSaveFailed' => 'Save failed. You can retry.',
			'customerService.attachPreparing' => 'Preparing attachment',
			'customerService.attachPresigning' => 'Requesting upload permission',
			'customerService.attachUploading' => ({required Object sent, required Object total}) => 'Uploading bytes: ${sent} / ${total}',
			'customerService.attachConfirming' => 'Confirming uploaded file',
			'customerService.attachCancelled' => 'Attachment cancelled before upload',
			'customerService.attachUnknown' => 'The upload outcome is not fully confirmed. No automatic retry or message was sent.',
			'customerService.attachRetry' => 'Retry attachment upload',
			'customerService.attachCancel' => 'Stop subsequent upload steps',
			'customerService.attachTooLarge' => 'Attachment must be nonempty and at most 25 MiB.',
			'customerService.attachPreviewTruncated' => 'Only part of the text is shown. Saving keeps the complete file.',
			'customerService.attachUploadedNotSent' => 'The file is uploaded, but message delivery is not confirmed. Check the send outcome rather than uploading again.',
			'customerService.attachUploadStopped' => 'Upload did not complete. Further steps are stopped. Check permissions and session state before choosing a file again.',
			'customerService.newMessagesJump' => 'New messages · Jump to latest',
			'discovery.findNearbyPeople' => 'Find nearby people',
			'discovery.moment' => 'Moments',
			'discovery.nearbyPeopleExplain' => 'Nearby users can view your profile and send you messages. This may help you find new friends, but may also attract unwanted attention. You can stop sharing at any time.\nYour phone number stays hidden.',
			'discovery.peopleNearby' => 'Nearby people',
			'discovery.scanResult' => 'Scan result',
			'discovery.myChannels' => 'My Channels',
			'discovery.otherUsersCanFindMe' => 'Other users can find me through search',
			'discovery.momentsDenyUidsLabel' => 'Hidden from these UIDs (comma-separated)',
			'discovery.moments' => 'Moments',
			'discovery.momentsWriteComment' => 'Write a comment...',
			'discovery.momentsVisibility' => 'Visibility',
			'discovery.momentsVisibilityPublic' => 'Public',
			'discovery.momentsVisibilityPartial' => 'Partial',
			'discovery.momentsVisibilityExclude' => 'Exclude',
			'discovery.momentsDraftRestored' => 'Restored your last unsent draft',
			'discovery.momentsFeedStale' => 'Network error — showing cached content',
			'discovery.momentActionLike' => 'Like',
			'discovery.momentActionCancelLike' => 'Unlike',
			'discovery.momentActionComment' => 'Comment',
			'discovery.momentActionDelete' => 'Delete',
			'discovery.momentActionReport' => 'Report',
			'discovery.momentActionCancel' => 'Cancel',
			'discovery.momentLikedBy' => ({required Object names}) => '${names} liked this',
			'discovery.momentAndOthersLiked' => ({required Object names, required Object count}) => '${names} and ${count} others liked this',
			'discovery.momentContentPlaceholder' => 'What\'s on your mind...',
			'discovery.momentShowFull' => 'Show full',
			'discovery.momentCollapse' => 'Collapse',
			'discovery.momentsDraftKeepTitle' => 'Keep draft?',
			'discovery.momentsDraftKeepMessage' => 'You can continue editing next time',
			'discovery.momentsDraftDiscard' => 'Discard',
			'discovery.momentsDraftKeep' => 'Keep',
			'discovery.openChannel' => 'Open Channel',
			'discovery.paidChannelLocked' => 'Paid Channel Content Locked',
			'discovery.webQRScanned' => 'Scanned',
			'discovery.momentLocation' => 'Location',
			'discovery.momentLocationNone' => 'Do not show location',
			'discovery.momentAtWho' => 'Remind who',
			'discovery.momentAtReminded' => ({required Object name}) => 'Reminded ${name}',
			'discovery.momentAtRemindedMore' => ({required Object name, required Object count}) => 'Reminded ${name} and ${count} others',
			'discovery.momentAtCount' => ({required Object count}) => '${count} people',
			'discovery.momentActionMore' => 'More',
			'discovery.momentLikesCountOnly' => ({required Object count}) => '${count} people liked this',
			'enterpriseAnnouncements.title' => 'Company announcements',
			'enterpriseAnnouncements.nextPage' => 'Next page',
			'enterpriseApp.title' => 'Enterprise app',
			'enterpriseApp.badgeAppDelegated' => 'Via application',
			'enterpriseApp.badgeHumanDelegated' => 'Human via app',
			'enterpriseApp.badgeSystemSent' => 'System notice',
			'enterpriseApp.originTitle' => 'Message origin',
			'enterpriseApp.originSenderApplication' => 'Sent by the application (Application)',
			'enterpriseApp.originSenderHuman' => 'Sent on behalf of a human (Human sender)',
			'enterpriseApp.originSenderSystem' => 'Sent by the system (System)',
			'enterpriseApp.originApplicationId' => ({required Object id}) => 'Source application ${id}',
			'enterpriseApp.originSystemId' => ({required Object id}) => 'Source system ${id}',
			'enterpriseApp.originHosted' => 'Enterprise-hosted (not a personal chat)',
			'enterpriseApp.originLabelSender' => 'Sender origin',
			'enterpriseApp.originLabelEncryption' => 'Encryption',
			'enterpriseApp.originNonE2ee' => 'Not end-to-end encrypted',
			'enterpriseApp.originE2ee' => 'End-to-end encrypted (human direct)',
			'enterpriseApp.originMismatchTitle' => 'Inconsistent origin',
			'enterpriseApp.originMismatchHint' => 'This message carries both an enterprise application origin and an end-to-end encrypted payload. It is shown as a non-encrypted enterprise-hosted message, not as a human direct encrypted message.',
			'enterpriseApp.originUnrecognized' => 'Origin marker not recognized; shown as unencrypted',
			'enterpriseApp.actionDetails' => 'Details',
			'enterpriseApp.cardLinkBadge' => 'Link card',
			'enterpriseApp.cardLinkOpen' => 'Open link',
			'enterpriseApp.cardActionBadge' => 'Business action card',
			'enterpriseApp.cardActionOpen' => 'Run action',
			'enterpriseApp.cardActionUnavailable' => 'No runnable action yet',
			'enterpriseApp.cardPayloadInvalid' => 'Card content unavailable',
			'enterpriseApp.groupTitle' => 'Enterprise group',
			'enterpriseApp.groupArchivedBadge' => 'Archived',
			'enterpriseApp.groupActionArchive' => 'Archive',
			'enterpriseApp.groupArchiveTitle' => 'Archive enterprise group',
			'enterpriseApp.groupArchiveHint' => 'Archiving is one-way: the group becomes invisible to all enterprise endpoints and cannot be restored.',
			'enterpriseApp.groupActionRename' => 'Rename group',
			'enterpriseApp.groupRenameHint' => 'New group name',
			'enterpriseApp.groupMembersTitle' => 'Members and roles',
			'enterpriseApp.groupRoleMember' => 'Member',
			'enterpriseApp.groupRoleGuest' => 'Guest',
			'enterpriseApp.groupRoleAdmin' => 'Administrator',
			'enterpriseApp.groupRoleOwner' => 'Owner',
			'enterpriseApp.groupRoleViceOwner' => 'Vice owner',
			'enterpriseApp.groupRoleOwnerLocked' => 'The owner role cannot be changed or assigned by an application',
			'enterpriseApp.groupOverLimit' => 'Member count exceeds the page limit; loading stopped',
			'enterpriseApp.groupEmpty' => 'No enterprise groups',
			'enterpriseApp.directoryTitle' => 'Member search',
			'enterpriseApp.directoryHint' => 'Search by name or staff ID',
			'enterpriseApp.directoryEmpty' => 'No matching members',
			'enterpriseApp.directoryBounded' => 'Bounded directory: paged only, no bulk export',
			'enterpriseApp.directoryLoadMore' => 'Load more',
			'enterpriseApp.directoryEnd' => 'End of list',
			'enterpriseApp.retentionTitle' => 'Attachment retention',
			'enterpriseApp.retentionUntil' => ({required Object time}) => 'Retained until ${time}',
			'enterpriseApp.holdNone' => 'Not on hold',
			'enterpriseApp.holdHeld' => 'On hold',
			'enterpriseApp.holdReason' => ({required Object reason}) => 'Hold reason: ${reason}',
			'enterpriseApp.purgeLive' => 'Not purged',
			'enterpriseApp.purgePurged' => 'Purged',
			'enterpriseApp.retentionNoDelete' => 'Governance records cannot be deleted',
			'enterpriseApp.retentionExtendOnly' => 'Retention can only be extended, never shortened',
			'enterpriseApp.purgeBlockedHold' => 'A hold is active; purge is blocked',
			'enterpriseApp.purgeBlockedRetention' => 'Retention has not elapsed; purge is blocked',
			'enterpriseApp.purgeBlockedPurged' => 'Already purged; cannot be reverted',
			'enterpriseApp.actionRetry' => 'Retry',
			'enterpriseApp.actionSignIn' => 'Sign in again',
			'enterpriseApp.error400Title' => 'Request rejected',
			'enterpriseApp.error400Hint' => 'The submitted content is not acceptable. Please review and retry.',
			'enterpriseApp.error401Title' => 'Sign-in expired',
			'enterpriseApp.error401Hint' => 'Please sign in again and retry.',
			'enterpriseApp.error403Title' => 'Application disabled',
			'enterpriseApp.error403Hint' => 'This application or its organization is disabled. Contact your enterprise administrator.',
			'enterpriseApp.error403ScopeTitle' => 'Insufficient scope',
			'enterpriseApp.error403ScopeHint' => 'The current credential has not been granted the scope this operation requires.',
			'enterpriseApp.error403BoundaryTitle' => 'Outside enterprise boundary',
			'enterpriseApp.error403BoundaryHint' => 'This resource does not belong to the enterprise or workspace of the current application.',
			'enterpriseApp.error404Title' => 'Resource not found',
			'enterpriseApp.error404Hint' => 'The resource does not exist, or is outside your accessible enterprise scope.',
			'enterpriseApp.error409Title' => 'Operation conflict',
			'enterpriseApp.error409Hint' => 'Duplicate submission or the state has changed. Refresh and retry.',
			'enterpriseApp.error422IdentityTitle' => 'Identity not mapped',
			'enterpriseApp.error422IdentityHint' => 'This member has no bound enterprise external identity yet. Bind it first.',
			'enterpriseApp.error429Title' => 'Too many requests',
			'enterpriseApp.error429Hint' => 'Enterprise rate limit reached. Please try again later.',
			'enterpriseApp.error500Title' => 'Internal error',
			'enterpriseApp.error500Hint' => 'The service is temporarily unavailable. Please retry later.',
			'enterpriseApp.error503Title' => 'Service unavailable',
			'enterpriseApp.error503Hint' => 'The enterprise security gate is closed. Please try again later.',
			'enterpriseApp.errorUnboundTitle' => 'This build has no enterprise channel bound',
			'enterpriseApp.errorUnboundHint' => 'Enterprise governance endpoints require a system-level Root credential, which is never embedded in the client. Ask your deployment owner to bind a channel.',
			'enterpriseApp.errorNetworkTitle' => 'Network unavailable',
			'enterpriseApp.errorNetworkHint' => 'Check your connection and retry.',
			'enterpriseApp.errorUnknownTitle' => 'Unrecognized result',
			'enterpriseApp.errorUnknownHint' => 'The service returned an unrecognized result. Please retry later.',
			'enterpriseOa.title' => 'OA',
			'enterpriseOa.statusLoading' => 'Connecting to enterprise workspace…',
			'enterpriseOa.statusErrorTitle' => 'Unable to load OA',
			'enterpriseOa.statusErrorHint' => 'Network issue or service temporarily unavailable. Please try again later.',
			'enterpriseOa.statusExpiredTitle' => 'Sign-in expired',
			'enterpriseOa.statusExpiredHint' => 'The OA single sign-on code has expired or was already used. Please sign in again.',
			'enterpriseOa.statusLoggedOutTitle' => 'Signed out of OA',
			'enterpriseOa.statusLoggedOutHint' => 'The OA session has ended. Single sign-on is required to continue.',
			'enterpriseOa.statusMismatchTitle' => 'Blocked navigation away from OA',
			'enterpriseOa.statusMismatchHint' => 'An unauthorized address was detected. Loading was stopped to protect your account.',
			'enterpriseOa.statusMismatchBlockedHost' => ({required Object host}) => 'Blocked: ${host}',
			'enterpriseOa.statusOa401Title' => 'OA session unauthorized',
			'enterpriseOa.statusOa401Hint' => 'The OA service returned unauthorized. Please sign in again.',
			'enterpriseOa.actionRetry' => 'Retry',
			'enterpriseOa.actionRestartSso' => 'Sign in again',
			'enterpriseOa.webviewSlotHint' => 'OA page container (integration in W3)',
			'enterpriseOa.badgeDelegated' => 'Via OA',
			'enterpriseOa.markerNoE2ee' => 'Enterprise-hosted · not end-to-end encrypted',
			'enterpriseOa.senderVia' => ({required Object origin}) => 'sent via ${origin}',
			'enterpriseOa.ssoIssuing' => 'Requesting single sign-on code…',
			'enterpriseOa.ssoCountdown' => ({required Object seconds}) => 'Code valid for ${seconds} seconds. Please sign in soon.',
			'enterpriseOa.workbenchTitle' => 'Workbench',
			'enterpriseOa.apps' => 'Apps',
			'enterpriseOa.inboundTitle' => 'OA identity login',
			'enterpriseOa.startInbound' => 'Verify identity with OA',
			'enterpriseOa.accountChoice' => 'Link an existing IMBoy account or explicitly create a new account.',
			'enterpriseOa.confirmLink' => 'Confirm linking this account',
			'enterpriseOa.useExistingAccount' => 'Sign in to an existing IMBoy account',
			'enterpriseOa.confirmCreate' => 'Confirm creating a new IMBoy account',
			'enterpriseOa.ssoInboundTitle' => 'Third-party account sign-in',
			'enterpriseOa.ssoStartInbound' => 'Sign in with your enterprise account',
			'error.restartRequired' => 'Restart Required',
			'error.pleaseCheckNetwork' => 'Please check your network settings.',
			'error.networkTroubleshootingStep1' => '1. Open phone \'Settings\' and keep \'Wi-Fi\' switch on.',
			'error.networkTroubleshootingStep2' => '2. Open phone \'Settings\' - \'General\' - \'Cellular Data\' and keep \'Cellular Data\' switch on.',
			'error.networkTroubleshootingStep3' => '3. If still unable to connect to network, please check if the \'Wi-Fi\' connected by phone has access to Internet or contact network operator.',
			_ => null,
		} ?? switch (path) {
			'error.suggestCheckNetwork' => 'Please check your network settings.',
			'error.e2eeErrTimeout' => 'Encryption timed out, please check your connection and retry',
			'error.e2eeErrNetwork' => 'Network error, encryption failed, message not sent',
			'error.e2eeErrPolicyNotReady' => 'End-to-end encryption policy is not ready yet, please try again later',
			'error.liveRoomTitleRequired' => 'Title cannot be empty',
			'group.enterSameGroup' => 'Join the same group chat with friends nearby',
			'group.enterTheGroup' => 'Enter this group',
			'group.groupAlias' => 'My nickname in this group',
			'group.groupAlbum' => 'Group Album',
			'group.groupDissolve' => 'Dissolve group',
			'group.groupLeave' => 'Leave group',
			'group.groupMembers' => 'Group members',
			'group.groupName' => 'Group chat name',
			'group.mutualGroupsWithHer' => 'Groups in common',
			'group.groupOwner' => 'Owner',
			'group.groupAdmin' => 'Admin',
			'group.groupGuest' => 'Guest',
			'group.groupInfo' => 'Group Info',
			'group.groupMemberRoleLabel' => 'Member',
			'group.noMemberWithRole' => ({required Object roleName}) => 'No ${roleName} yet',
			'group.moreActions' => 'More Actions',
			'group.touchContactAddMember' => 'Tap contacts to add group members',
			'group.groupCreated' => 'Group created',
			'group.groupCreatedSuccess' => 'Group created successfully! Invite members or enter the group now',
			'group.enterGroupChat' => 'Enter Group',
			'group.perfectionGroupInfo' => 'Complete Group Info',
			'group.setAdmin' => 'Set as Admin',
			'group.selectGroup' => 'Select group chat',
			'group.sureToDissolveGroup' => 'Are you sure you want to dissolve this group?',
			'group.sureToLeaveGroup' => 'Are you sure you want to leave this group?',
			'group.groupAlbumNameHint' => 'Enter album name',
			'group.groupAlbumRenameTitle' => 'Rename Album',
			'group.groupAlbumRenamed' => 'Album name updated',
			'group.groupAlbumUnnamed' => 'Unnamed album',
			'group.groupAlbumPhotoCount' => ({required Object count}) => '${count} photos',
			'group.groupAlbumPhotoIdMissing' => 'Photo ID missing, cannot view details',
			'group.groupAlbumPhotoListTitle' => 'Album Photos',
			'group.groupAlbumPhotoSelectedCount' => ({required Object count}) => '${count} selected',
			'group.groupAlbumPhotoEmpty' => 'No photos yet',
			'group.groupAlbumPhotoUrlMissing' => 'Photo URL missing, cannot open',
			'group.groupAlbumPhotoUrlInvalid' => 'Invalid photo URL',
			'group.groupAlbumPhotoDetailTitle' => 'Photo Details',
			'group.groupAlbumPhotoSetCover' => 'Set as cover',
			'group.groupAlbumPhotoPrev' => 'Previous',
			'group.groupAlbumPhotoLikeCount' => 'Likes',
			'group.groupAlbumPhotoCommentCount' => 'Comments',
			'group.groupAlbumPhotoMyLike' => 'My like',
			'group.groupAlbumPhotoIdLabel' => 'Photo ID',
			'group.e2eeKeyManagement' => 'E2EE Key Management',
			'group.e2eeKeyManagementSubtitle' => 'Backup, restore and manage end-to-end encryption keys',
			'group.e2eeTitle' => 'End-to-End Encryption',
			'group.e2eeEnableConfirm' => 'Once enabled, group messages will be end-to-end encrypted and only readable on members\' devices. This cannot be undone. Enable?',
			'group.transferAndLeave' => 'Transfer and leave',
			'group.sureToTransferAndLeave' => 'You will transfer ownership and leave this group. Continue?',
			'group.transferredButLeaveFailed' => 'Ownership transferred, but leaving failed. Please retry leaving.',
			'group.noEligibleSuccessor' => 'No member available to transfer to',
			'group.searchLoadedMembers' => 'Search loaded members only',
			'groupCategory.title' => 'Group Categories',
			'groupCategory.createCategory' => 'Create Category',
			'groupCategory.categoryName' => 'Category Name',
			'groupCategory.noCategory' => 'No categories yet',
			'groupCategory.deleteCategory' => 'Delete Category',
			'groupCategory.deleteCategoryConfirm' => 'Are you sure? Groups won\'t be deleted.',
			'groupCategory.categoryDeleted' => 'Category deleted',
			'groupCategory.renameCategory' => 'Rename Category',
			'groupCategory.categoryRenamed' => 'Category renamed',
			'groupCategory.renameFailed' => 'Rename failed, please retry',
			'groupCategory.deleteFailed' => 'Delete failed, please retry',
			'groupCategory.categoryDetailTip' => 'Groups under this category can be managed via "Move to Category" in the group list.',
			'groupDiscovery.title' => 'Discover Groups',
			'groupDiscovery.searchHint' => 'Search public groups',
			'groupDiscovery.allCategories' => 'All',
			'groupDiscovery.sortPopular' => 'Popular',
			'groupDiscovery.sortNewest' => 'Newest',
			'groupDiscovery.emptyTitle' => 'No public groups yet, come back later',
			'groupDiscovery.searchEmpty' => 'No matching public groups',
			'groupList.attrAll' => 'All',
			'groupList.attrOwner' => 'Created by me',
			'groupList.attrManager' => 'I manage',
			'groupList.attrJoin' => 'I joined',
			'groupList.refresh' => 'Refresh',
			'groupSchedule.title' => 'Group Schedule',
			'groupSchedule.createSchedule' => 'Create Schedule',
			'groupSchedule.scheduleTitle' => 'Title',
			'groupSchedule.selectDate' => 'Select Date',
			'groupSchedule.selectTime' => 'Select Time',
			'groupSchedule.location' => 'Location',
			'groupSchedule.noSchedule' => 'No schedules yet',
			'groupSchedule.startTime' => 'Start Time',
			'groupSchedule.endTime' => 'End Time',
			'groupSchedule.participants' => 'Participants',
			'groupSchedule.statusCancelled' => 'Cancelled',
			'groupSchedule.statusInProgress' => 'In Progress',
			'groupSchedule.statusNotStarted' => 'Not Started',
			'groupSchedule.statusEnded' => 'Ended',
			'groupSchedule.cancelSuccess' => 'Schedule cancelled',
			'groupSchedule.cancelFailed' => 'Cancel failed, please try again',
			'groupSchedule.confirmAttend' => 'Confirm Attendance',
			'groupSchedule.declineAttend' => 'Decline',
			'groupSchedule.cancelSchedule' => 'Cancel Schedule',
			'groupSchedule.scheduleIdMissing' => 'Schedule ID missing, cannot view details',
			'groupSchedule.untitledSchedule' => 'Untitled schedule',
			'groupSchedule.cardViewAndAttend' => 'View details and RSVP',
			'groupSchedule.cardViewDetail' => 'View details',
			'groupSchedule.organizer' => 'Organizer',
			'groupSchedule.participantAttending' => 'Joined',
			'groupSchedule.participantDeclined' => 'Declined',
			'groupSchedule.participantPending' => 'Pending',
			'groupSchedule.attendSummary' => ({required Object attending, required Object total}) => '${attending}/${total} joined',
			'groupSchedule.remindBefore' => ({required Object minutes}) => 'Reminds ${minutes} min before',
			'groupSchedule.duration' => ({required Object minutes}) => 'About ${minutes} min',
			'groupSchedule.hintToday' => 'today',
			'groupSchedule.hintTomorrow' => 'tomorrow',
			'groupSchedule.startsHint' => ({required Object hint, required Object time}) => 'Starts ${hint} at ${time}',
			'groupSchedule.sectionToday' => 'Today',
			'groupSchedule.sectionThisWeek' => 'This Week',
			'groupSchedule.sectionLater' => 'Later',
			'groupSchedule.allParticipants' => ({required Object count}) => 'All participants (${count})',
			'groupSchedule.collapseParticipants' => 'Collapse',
			'groupTag.title' => 'Group Tags',
			'groupTag.addTag' => 'Add Tag',
			'groupTag.tagName' => 'Tag Name',
			'groupTag.noTag' => 'No tags yet',
			'groupTag.removeTitle' => 'Remove Tag',
			'groupTag.removeConfirm' => 'Remove this tag?',
			'groupTask.title' => 'To-dos',
			'groupTask.createTask' => 'Create To-do',
			'groupTask.editTask' => 'Edit To-do',
			'groupTask.taskTitle' => 'To-do Title',
			'groupTask.taskDescription' => 'Description',
			'groupTask.deadline' => 'Deadline',
			'groupTask.noDeadline' => 'No deadline',
			'groupTask.noTask' => 'No to-dos yet',
			'groupTask.all' => 'All',
			'groupTask.pending' => 'Pending',
			'groupTask.completed' => 'Completed',
			'groupTask.taskSubmitted' => 'To-do submitted',
			'groupTask.submitTask' => 'Submit To-do',
			'groupTask.overdue' => 'Overdue',
			'groupTask.daysLeft' => ({required Object days}) => '${days} days left',
			'groupTask.hoursLeft' => ({required Object hours}) => '${hours} hours left',
			'groupTask.dueSoon' => 'Due soon',
			'groupTask.submitFailed' => 'Submit failed, please try again',
			'groupTask.pendingReview' => 'Pending Review',
			'groupTask.taskIdMissing' => 'To-do ID missing, cannot view details',
			'groupTask.taskIdMissingSubmit' => 'To-do ID missing, cannot submit',
			'groupTask.publishedAt' => ({required Object time}) => 'Published ${time}',
			'groupTask.completedAt' => ({required Object time}) => 'Completed ${time}',
			'groupVote.title' => 'Group Votes',
			'groupVote.createVote' => 'Create Vote',
			'groupVote.voteTitle' => 'Vote Title',
			'groupVote.noVote' => 'No votes yet',
			'groupVote.voteEnded' => 'Vote ended',
			'groupVote.totalVotes' => ({required Object count}) => '${count} votes',
			'groupVote.voteSuccess' => 'Voted successfully',
			'groupVote.cancelVoteSuccess' => 'Vote cancelled',
			'groupVote.eachOptionPerLine' => 'One option per line',
			'groupVote.statusInProgress' => 'In Progress',
			'groupVote.updateVote' => 'Update Vote',
			'groupVote.cancelMyVote' => 'Cancel my vote',
			'groupVote.voteIdMissing' => 'Vote ID missing, cannot view details',
			'groupVote.participantCount' => ({required Object count}) => '${count} participants',
			'groupVote.singleChoice' => 'Single choice',
			'groupVote.multipleChoice' => 'Multiple choice',
			'groupVote.endVote' => 'End vote',
			'groupVote.alreadyVoted' => 'Voted',
			'groupVote.selectedCount' => ({required Object count}) => '${count} selected',
			'groupVote.voteCount' => ({required Object count}) => '${count} votes',
			'main.totalAssets' => 'Total Assets',
			'main.album' => 'Photos',
			'main.appSize' => 'App size',
			'main.arSa' => 'Arabic (Saudi Arabia)',
			'main.audio' => 'Audio',
			'main.barcodeFound' => 'QR code detected',
			'main.botQianFan' => 'Qianfan Bot',
			'main.liveRoomWhipLabel' => 'WHIP Stream URL',
			'main.liveRoomWhepLabel' => 'WHEP Stream URL',
			'main.cache' => 'Cache',
			'main.camera' => 'Camera',
			'main.changeParam' => ({required Object param}) => 'Change ${param}',
			'main.chooseFromAlbum' => 'Select from album',
			'main.clean' => 'Clean',
			'main.codeSentToParam' => ({required Object param}) => 'Verification code sent to ${param}',
			'main.collected' => 'Favorited',
			'main.completed' => 'Completed',
			'main.copied' => 'Copied',
			'main.darkModel' => 'Dark mode',
			'main.deDd' => 'German (Germany)',
			'main.disable' => 'Disable',
			'main.enUs' => 'English (US)',
			'main.enable' => 'Enable',
			'main.expired' => 'Expired',
			'main.e2eeCollectRotating' => 'Key rotation in progress, please try again later',
			'main.e2eeCollectUnsupported' => 'Server does not support end-to-end encrypted favorites yet, please upgrade the server',
			'main.favorites' => 'Favorite',
			'main.female' => 'Female',
			'main.followSystem' => 'Follow system',
			'main.frFr' => 'French (France)',
			'main.from' => 'From',
			'main.good' => 'Great',
			'main.hangup' => 'Hang up',
			'main.iAm' => 'I am',
			'main.itIt' => 'Italian (Italy)',
			'main.jaJp' => 'Japanese (Japan)',
			'main.keepSecret' => 'Private',
			'main.lastActiveTime' => 'Last active time',
			'main.lastSeenHide' => 'Hide online status',
			'main.lastSeenNever' => 'Never online',
			'main.lastSeenWeeksAgo' => ({required Object param}) => '${param} weeks ago',
			'main.lastSeenExactTime' => ({required Object param}) => 'Last online ${param}',
			'main.licenseAgreement' => 'Software License and Service Agreement',
			'main.loudspeaker' => 'Speaker',
			'main.makeYourselfInvisible' => 'Make yourself invisible',
			'main.makeYourselfVisible' => 'Make yourself visible',
			'main.male' => 'Male',
			'main.manage' => 'Manage',
			'main.markStar' => 'Favorite',
			'main.multiSelect' => 'Multi-select',
			'main.myFavorites' => 'My favorites',
			'main.myLive' => 'My live',
			'main.name' => 'Name',
			'main.numUnit' => ({required Object param}) => '${param} items',
			'main.openInBrowser' => 'Open in browser',
			'main.or' => 'Or',
			'main.otherParty' => 'Other party',
			'main.packageSize' => 'Package size',
			'main.peerHasHungUp' => 'Other party hung up',
			'main.play' => 'Play',
			'main.pleaseInputParam' => ({required Object param}) => 'Please enter ${param}',
			'main.pleaseSelect' => 'Please select',
			'main.quote' => 'Quote',
			'main.recentlyUsed' => 'Recently used',
			'main.releaseEnd' => 'Release to end',
			'main.memberDetail' => 'Member Details',
			'main.replied' => 'Replied',
			'main.ringing' => 'Ringing...',
			'main.ruRu' => 'Russian (Russia)',
			'main.selectedCount' => ({required Object count}) => 'Selected (${count})',
			'main.selected' => 'Selected',
			'main.sent' => 'Sent',
			'main.sentByMe' => 'Sent by me',
			'main.setParam' => ({required Object param}) => 'Set ${param}',
			'main.setting' => 'Settings',
			'main.siginQ' => 'Already have an account?',
			'main.source' => 'Source',
			'main.speakingTooShort' => 'Speaking time too short',
			'main.speed' => 'Speed',
			'main.stillNeeded' => 'Still need',
			'main.storageSpace' => 'Storage space',
			'main.text' => 'Text',
			'main.thisWeek' => 'This week',
			'main.titleMine' => 'Me',
			'main.tooBad' => 'Too bad',
			'main.tryAgainQ' => 'Want to try again?',
			'main.type' => 'Type',
			'main.unanswered' => 'Unanswered',
			'main.unnamed' => 'Unnamed',
			'main.usedSpace' => 'Used space',
			'main.you' => 'You',
			'main.zhCn' => 'Simplified Chinese',
			'main.zhHant' => 'Traditional Chinese',
			'main.bound' => 'Bound',
			'main.correct' => 'Correct',
			'main.pendingInput' => 'Pending input',
			'main.lengthCheck' => 'Length check',
			'main.bugReport' => 'Bug report',
			'main.deleting' => 'Deleting...',
			'main.publish' => 'Publish',
			'main.privacyPolicy' => 'Privacy Policy',
			'main.termsOfService' => 'Terms of Service',
			'main.saving' => _root.common.loading,
			'main.systemDefault' => 'System Default',
			'main.gradientBlue' => 'Gradient Blue',
			'main.gradientPurple' => 'Gradient Purple',
			'main.copiedToClipboard' => 'Copied to clipboard',
			'main.destroyTime' => 'Destroy Time',
			'main.previewEffect' => 'Preview Effect',
			'main.thisIsTitleText' => 'This is title text',
			'main.thisIsAuxiliaryText' => 'This is auxiliary text',
			'main.toBeCompleted' => 'To be completed',
			'main.availableCount' => 'Available',
			'main.mostUsed' => 'Most Used',
			'main.school' => 'School',
			'main.hobbiesAndInterests' => 'Hobbies & Interests',
			'main.interests' => 'Interests',
			'main.selectFromAlbum' => 'Select from Album',
			'main.volumeUp' => 'Volume Up',
			'main.volumeDown' => 'Volume Down',
			'main.fastRewind' => ({required Object seconds}) => 'Fast Rewind ${seconds}',
			'main.pleaseTryAgain' => 'Please try again',
			'main.secret' => 'Secret',
			'main.takePhoto' => 'Take Photo',
			'main.deletingInProgressPleaseWait' => 'Deleting in progress, please wait...',
			'main.collecting' => 'Collecting...',
			'main.user' => 'User',
			'main.recommended' => 'Recommended',
			'main.larger' => 'Larger',
			'main.fillIn' => 'Fill In',
			'main.msgProtectedByComplianceKey' => 'Message protected by compliance key',
			'main.inviterLabel' => ({required Object uid}) => 'Inviter: ${uid}',
			'main.inviteeLabel' => ({required Object uid}) => 'Invitee: ${uid}',
			'main.mySentTab' => 'Sent',
			'main.reject' => 'Reject',
			'main.myOrders' => 'My Orders',
			'main.purchaseUnlockHint' => 'Purchase to unlock channel history and future updates.',
			'main.payingDots' => 'Paying...',
			'main.purchaseAndUnlock' => 'Purchase & Unlock Now',
			'main.orderDetail' => 'Order Details',
			'main.orderAmountLabel' => ({required Object currency, required Object amount}) => 'Amount: ${currency} ${amount}',
			'main.e2eeKeyRecoveryTitle' => 'End-to-End Encryption Key Management',
			'main.e2eeRecoveryMethods' => 'Key Recovery Methods',
			'main.e2eeDangerousOps' => 'Dangerous Operations',
			'main.e2eeKeyIdLabel' => 'Key ID',
			'main.e2eeWarnIrreversible' => '• This action cannot be undone',
			'main.e2eeWarnNeedRestoreOrNew' => '• Must restore from backup or generate a new key',
			'main.gotIt' => 'Got it',
			'main.webQRLoggingIn' => 'Logging in...',
			'main.webQRExpired' => 'QR code expired',
			'main.webQRRefresh' => 'Refresh QR Code',
			'main.webSwitchToQR' => 'Login with QR code',
			'main.e2eeErrDefault' => 'End-to-end encryption failed, message not sent',
			'main.e2eeErrPeerDeviceNotReady' => 'Some members\' devices haven\'t finished security setup, message not sent; please try again later',
			'main.e2eeErrComplianceChanged' => 'Compliance audit key changed, message not sent. Confirm rotation and retry',
			'main.e2eeErrComplianceUnavailable' => 'Compliance key temporarily unavailable, message not sent, please try again later',
			'main.e2eeErrComplianceExpired' => 'The compliance key has expired, please contact the administrator',
			'main.complianceKeyRotationConfirmed' => 'Compliance key rotation confirmed, you can resend the message',
			'main.complianceKeyRotationNoPending' => 'No pending key change to confirm',
			'main.e2eeErrDeviceNotReady' => 'Your device hasn\'t finished security initialization, please log out and back in then retry',
			'main.e2eeErrSessionExportFailed' => 'Group session key generation failed, please try again later',
			'main.e2eeErrProtocolMismatch' => 'Encryption protocol mismatch, please update the app and retry',
			'main.e2eeErrPeerSuiteUnsupported' => 'The recipient\'s device does not support the required encryption suite; message not sent. Please ask them to update the app and retry',
			'main.complianceKeyInfoTitle' => 'Compliance Audit Key',
			'main.complianceKeyInfoServerKey' => 'Public key from server',
			'main.complianceKeyInfoLocalPin' => 'Local pin (TOFU)',
			'main.complianceKeyInfoKeyId' => 'Key ID',
			'main.complianceKeyInfoAlgorithm' => 'Algorithm',
			'main.complianceKeyInfoFingerprint' => 'Public key fingerprint',
			'main.complianceKeyInfoFetchedAt' => 'Fetched at',
			'main.complianceKeyInfoPinnedAt' => 'Pinned at',
			'main.complianceKeyInfoPinnedNone' => 'Not pinned yet (will be pinned on next fetch)',
			'main.complianceKeyInfoChangedWarning' => 'Warning: the compliance public key from the server does not match the locally pinned value! If this is not an intentional rotation by your administrator, stop sending encrypted messages and contact your administrator.',
			'main.complianceKeyInfoRefreshFailed' => 'Failed to fetch. Check your network and retry',
			'main.complianceKeyInfoHint' => 'The compliance audit key is used for double encryption in compliance_e2ee mode. If the fingerprint above differs from the one published by your administrator, the server may have been compromised.',
			'main.safetyNumberTitle' => 'Safety Number',
			'main.safetyNumberHint' => 'Compare this safety number with your contact in person or over the phone. If they match, your conversation is not being intercepted by a man-in-the-middle. If they do not match, stop the conversation immediately and verify identity through another channel. Verification status is stored locally only.',
			'main.safetyNumberCopy' => 'Copy',
			'main.safetyNumberCopied' => 'Copied',
			'main.safetyNumberMarkVerified' => 'Mark as verified',
			'main.safetyNumberMarkedVerified' => 'Marked as verified',
			'main.safetyNumberPeerDevice' => 'Contact device',
			'main.safetyNumberNoDevices' => 'This contact has not enabled end-to-end encryption yet',
			'main.safetyNumberVerifyFailed' => 'Failed to get safety number, please retry later',
			'main.safetyNumberReporting' => 'Reporting verification result...',
			'main.safetyNumberReportRejected' => 'The server rejected this verification event (signature/expiry mismatch); not marked',
			'main.safetyNumberReportUnavailable' => 'Could not get device info; not reported',
			'main.safetyNumberVerified' => '✓ Verified',
			'main.safetyNumberNotVerified' => 'Not verified',
			'main.safetyNumberDeviceCount' => ({required Object count}) => '${count} device(s)',
			'main.liveRoomTitleLabel' => 'Live Room Title',
			'main.liveRoomTitleHint' => 'Enter live room title',
			'main.channelPriceLabel' => ({required Object currency, required Object amount}) => 'Price: ${currency} ${amount}',
			'main.lightModel' => 'Light mode',
			'main.complianceKeyNotConfigured' => 'No compliance audit key configured for this deployment',
			'main.mineContent' => 'My content',
			'main.mineCommonEntries' => 'Quick access',
			'main.mineManagementSupport' => 'Management & support',
			'main.mineSettingsSupport' => 'Settings & support',
			'main.mineStorageUsage' => 'Manage usage',
			'mention.mentionAll' => 'Everyone',
			'mention.mentionAllHint' => 'Notify all group members',
			'mention.noMatchedMember' => 'No matching members',
			'mention.title' => '@Mentions',
			'mention.noMention' => 'No mentions yet',
			'mention.allRead' => 'All read',
			'mention.mentionAllDenied' => 'Only admins can @everyone',
			'mention.navInfoMissing' => 'Message location info missing, unable to navigate',
			'mention.pickButtonTooltip' => '@Mention a member',
			'momentFriendPicker.confirm' => 'OK',
			'momentFriendPicker.confirmWithCount' => ({required Object count}) => 'OK (${count})',
			'momentFriendPicker.selectedCount' => ({required Object count}) => '${count} selected',
			'momentFriendPicker.emptyFriends' => 'No friends',
			'momentFriendPicker.tagLoadFailed' => 'Failed to load tag',
			'momentFriendPicker.searchHint' => 'Search friends',
			'momentNotify.title' => 'Interactions',
			'momentNotify.emptyTitle' => 'No new notifications',
			'momentNotify.emptyHint' => 'Likes and comments on your moments will appear here',
			'momentNotify.actionLike' => 'liked your moment',
			'momentNotify.actionComment' => 'commented on your moment',
			'momentNotify.markAllRead' => 'Mark all read',
			'momentNotify.clearAll' => 'Clear all',
			'momentNotify.clearConfirmTitle' => 'Clear all notifications?',
			'momentNotify.clearConfirmMessage' => 'This action cannot be undone',
			'momentNotify.confirm' => 'OK',
			'momentNotify.cancel' => 'Cancel',
			'momentNotify.delete' => 'Delete',
			'momentNotify.loadFailed' => 'Load failed, please retry',
			'organization.common.moreActions' => 'More actions',
			'organization.common.rename' => 'Rename',
			'organization.common.close' => 'Close',
			'organization.common.reload' => 'Reload',
			'organization.common.createFailed' => 'Creation failed',
			'organization.common.addFailed' => 'Failed to add',
			'organization.common.confirmArchive' => 'Confirm archive',
			'organization.common.forbidden403' => 'You are not allowed to perform this action (403)',
			'organization.common.noMembers' => 'No members yet',
			'organization.common.targetUidHint' => 'The other user\'s UID (numeric)',
			'organization.common.uidMustBePositive' => 'User UID must be a positive integer',
			'organization.common.loading' => 'Loading…',
			'organization.common.loadMore' => 'Load more',
			'organization.common.orgStatusPending' => 'Under review',
			'organization.common.orgStatusRejected' => 'Not approved',
			'organization.home.createOrg' => 'Create organization',
			'organization.home.orgNameLabel' => 'Organization name (1-200 characters)',
			'organization.home.createFailedWith' => ({required Object msg, required Object code}) => 'Creation failed: ${msg} (${code})',
			'organization.home.createSubmittedPendingReview' => 'Submitted. Pending operations review; the enterprise becomes usable once approved',
			'organization.home.tabOrg' => 'Organizations',
			'organization.home.myInvitations' => 'My invitations',
			'organization.home.emptyHint' => 'You haven\'t joined any organization yet\nPull down to refresh, or tap the top-right button to create one',
			'organization.detail.leaveOrg' => 'Leave organization',
			'organization.detail.leaveOrgBody' => 'Leaving revokes access to this organization’s directory, groups, channels and files. Organization files are retained. An invitation is required to rejoin.',
			'organization.detail.leaveFailed' => 'Unable to leave',
			'organization.detail.leaveOwnerHint' => 'Transfer organization ownership before leaving',
			'organization.detail.leaveCleanupFailed' => 'You have left, but local preferences could not be cleared. Restart and verify your selected space',
			'organization.detail.title' => 'Organization details',
			'organization.detail.notFound' => 'Organization not found',
			'organization.detail.archiveOrg' => 'Archive organization',
			'organization.detail.archiveConfirmBody' => 'Once archived, the organization becomes read-only; all write operations fail closed, and only restore can unlock it. Members and data will not be deleted.',
			'organization.detail.restoreOrg' => 'Restore organization',
			'organization.detail.restoreConfirmBody' => 'Once restored, the organization returns to the active state and write access is reopened.',
			'organization.detail.confirmRestore' => 'Confirm restore',
			'organization.detail.restoreFailed' => 'Restore failed',
			'organization.detail.archiveFailed' => 'Archive failed',
			'organization.detail.renameOrgTitle' => 'Rename organization',
			'organization.detail.renameOrgLabel' => 'Organization name (1-200 characters)',
			'organization.detail.renameAction' => 'Rename',
			'organization.detail.renameFailed' => 'Rename failed',
			'organization.detail.deletionPreflight' => 'Account deletion preflight',
			'organization.detail.deletionPreflightDesc' => 'See which dependency domains are blocking this account\'s deletion',
			'organization.detail.observedAt' => ({required Object ts}) => 'Observed at: ${ts}',
			'organization.detail.factDomains' => ({required Object domains}) => 'Covered dependency domains: ${domains}',
			'organization.detail.noBlockers' => 'No blockers',
			'organization.detail.blockers' => 'Blockers:',
			'organization.detail.factUnavailable' => 'Dependency domain facts unavailable; deletion preflight rejected (fail-closed)',
			'organization.detail.preflightFailed' => ({required Object msg, required Object code}) => 'Preflight failed: ${msg} (${code})',
			'organization.detail.myRoleAndStatus' => ({required Object role, required Object status}) => 'My role: ${role} · Status: ${status}',
			'organization.detail.archivedBadge' => 'Organization archived (read-only)',
			'organization.detail.archivedHint' => 'All write operations are rejected while archived; only restore is available',
			'organization.detail.defaultWsSet' => ({required Object id}) => 'Default Workspace: ${id}',
			'organization.detail.defaultWsUnset' => 'Default Workspace: not set',
			'organization.detail.defaultWsNote' => 'A pointer fact only; does not represent any workspace membership',
			'organization.detail.memberList' => 'Members',
			'organization.detail.memberListRestricted' => 'Members (visible to owner/admin only)',
			'organization.detail.invitationManage' => 'Invitation management',
			'organization.detail.invitationManageRestricted' => 'Invitation management (owner/admin only)',
			'organization.detail.deptEntry' => 'Departments',
			'organization.detail.deptEntryRestricted' => 'Departments (management restricted to authorized roles)',
			'organization.detail.more' => 'More',
			'organization.detail.archiveEntrySubtitle' => 'Becomes read-only; can be restored anytime',
			'organization.detail.restoreEntrySubtitle' => 'Back to active',
			'organization.members.title' => 'Members',
			'organization.members.loadMoreFailed' => ({required Object err}) => 'Failed to load more: ${err}',
			'organization.members.changeRole' => 'Change role',
			'organization.members.changeRoleBody' => ({required Object name, required Object from, required Object to}) => 'The role of “${name}” will be changed from ${from} to ${to}.',
			'organization.members.confirmChange' => 'Confirm change',
			'organization.members.changeRoleFailed' => 'Role change failed',
			'organization.members.removeMember' => 'Remove member',
			'organization.members.removeMemberBody' => ({required Object name}) => '“${name}” will be removed from this organization. Their account will not be deleted.',
			'organization.members.confirmRemove' => 'Confirm removal',
			'organization.members.removeFailed' => 'Removal failed',
			'organization.members.transferOwner' => 'Transfer ownership',
			'organization.members.transferOwnerBody' => ({required Object name}) => 'An organization has exactly one owner (C04): confirm making “${name}” the owner.\nYou will be demoted to regular admin/member. This directly affects control of the organization.',
			'organization.members.confirmTransfer' => 'Confirm transfer',
			'organization.members.transferFailed' => 'Transfer failed',
			'organization.members.demoteToMember' => 'Demote to member',
			'organization.members.promoteToAdmin' => 'Promote to admin',
			'organization.members.transferOwnerTo' => ({required Object name}) => 'Transfer ownership to “${name}”',
			'organization.members.ownerCannotChangeHere' => 'The owner cannot be changed here; use “Transfer ownership”',
			'organization.members.viewDetail' => 'View profile',
			'organization.members.suspendMember' => 'Suspend member',
			'organization.members.suspendBody' => ({required Object name}) => 'Suspend ${name}\'s access to this organization (effective immediately; personal account and other organizations unaffected). Can be restored at any time.',
			'organization.members.confirmSuspend' => 'Confirm suspension',
			'organization.members.suspendFailed' => 'Suspension failed',
			'organization.members.restoreMember' => 'Restore member',
			'organization.members.restoreBody' => ({required Object name}) => 'Restore ${name}\'s access to this organization.',
			'organization.members.confirmRestoreMember' => 'Confirm restore',
			'organization.members.restoreFailed' => 'Restore failed',
			'organization.members.offboardMember' => 'Offboard (final)',
			'organization.members.offboardBody' => ({required Object name}) => '${name} will be offboarded from this organization: removed is final and irreversible; rejoining requires a new invitation.',
			'organization.members.confirmOffboard' => 'Confirm offboarding',
			'organization.members.offboardFailed' => 'Offboarding failed',
			'organization.members.empty' => 'No members yet',
			'organization.invitations.inviteMember' => 'Invite member',
			'organization.invitations.invitationCreated' => 'Invitation created',
			'organization.invitations.tokenOnceNotice' => 'The claim token is shown only once. Copy it now and share it with the recipient out-of-band:',
			'organization.invitations.tokenCopied' => 'Token copied',
			'organization.invitations.copyToken' => 'Copy token',
			'organization.invitations.inviteFailed' => ({required Object msg, required Object code}) => 'Invitation failed: ${msg} (${code})',
			'organization.invitations.acceptTitle' => 'Accept invitation',
			'organization.invitations.acceptBody' => ({required Object orgId}) => 'You will join organization ${orgId}.\nThe invitation is one-time only; membership is subject to the server.',
			'organization.invitations.confirmAccept' => 'Accept',
			'organization.invitations.acceptFailed' => 'Failed to accept',
			'organization.invitations.rejectTitle' => 'Reject invitation',
			'organization.invitations.rejectBody' => 'Once rejected, the invitation enters a terminal state and can no longer be accepted.',
			'organization.invitations.confirmReject' => 'Confirm rejection',
			'organization.invitations.rejectFailed' => 'Failed to reject',
			'organization.invitations.revokeTitle' => 'Revoke invitation',
			'organization.invitations.revokeBody' => 'Once revoked, the invitation enters a terminal state and the target user can no longer accept it with the token.',
			'organization.invitations.confirmRevoke' => 'Confirm revocation',
			'organization.invitations.revokeFailed' => 'Failed to revoke',
			'organization.invitations.myInvitations' => 'My invitations',
			'organization.invitations.manageInvitations' => 'Invitation management',
			'organization.invitations.createInvitation' => 'Create invitation',
			_ => null,
		} ?? switch (path) {
			'organization.invitations.empty' => 'No invitations',
			'organization.invitations.emptyRecord' => 'No invitation records',
			'organization.invitations.orgLine' => ({required Object orgId}) => 'Organization ${orgId}',
			'organization.invitations.invitationLine' => ({required Object invitationId}) => 'Invitation ${invitationId}',
			'organization.invitations.targetLine' => ({required Object targetUserId, required Object subtitle}) => 'Target ${targetUserId} · ${subtitle}',
			'organization.invitations.acceptNotice' => 'Tap an invitation to accept it directly — no token needed;\nafter acceptance, membership is subject to the server.',
			'organization.invitations.revokeAction' => 'Revoke',
			'organization.invitations.acceptAction' => 'Accept invitation',
			'organization.invitations.rejectAction' => 'Reject',
			'organization.departments.title' => 'Department management',
			'organization.departments.statusLine' => ({required Object status}) => 'Status: ${status}',
			'organization.departments.memberUidLine' => ({required Object userId}) => 'Member ${userId}',
			'organization.departments.viewForbiddenDetail' => 'Not allowed to view this department (active members of this organization only)',
			'organization.departments.viewForbidden' => 'No access (active members of this organization only)',
			'organization.departments.loadFailedWith' => ({required Object msg, required Object code}) => 'Failed to load department: ${msg} (${code})',
			'organization.departments.loadFailed' => ({required Object err}) => 'Failed to load department: ${err}',
			'organization.departments.createSubHere' => 'Create sub-department here',
			'organization.departments.movePickParent' => 'Move (choose new parent)',
			'organization.departments.addMemberByUid' => 'Add member (by UID)',
			'organization.departments.archiveDept' => 'Archive department',
			'organization.departments.createRootDept' => 'Create root department',
			'organization.departments.deptNameLabel' => 'Department name',
			'organization.departments.createUnder' => ({required Object parent}) => 'Create under “${parent}”',
			'organization.departments.renameDept' => 'Rename department',
			'organization.departments.newNameLabel' => 'New name',
			'organization.departments.renameFailed' => 'Rename failed',
			'organization.departments.moveDept' => 'Move department',
			'organization.departments.rootLevel' => 'Organization root',
			'organization.departments.moveFailed' => 'Move failed',
			'organization.departments.addDeptMember' => 'Add department member',
			'organization.departments.archiveConfirmBody' => ({required Object name}) => 'Once “${name}” is archived, the department becomes read-only (memberships are kept).',
			'organization.departments.archiveFailed' => 'Archive failed',
			'organization.departments.emptyWithHint' => 'No departments yet — tap the top-right button to create one',
			'organization.departments.empty' => 'No departments',
			'organization.departments.emptySubtitle' => 'Multi-membership model: one member may belong to multiple departments; department members must first be members of this organization.',
			'organization.departments.casConflictHint' => 'The department was modified concurrently; the latest tree has been refreshed, please retry.',
			'organization.departments.expandNode' => ({required Object name}) => 'Expand "${name}"',
			'organization.departments.collapseNode' => ({required Object name}) => 'Collapse "${name}"',
			'organization.departments.removeMemberUid' => ({required Object userId}) => 'Remove member ${userId}',
			'organization.departments.removeMemberConfirm' => ({required Object userId, required Object name}) => 'Member ${userId} will be removed from "${name}". Their organization membership and roles in other departments are unaffected (multi-membership model).',
			'organization.departments.removeMemberFailed' => 'Failed to remove department member',
			'organization.departments.confirmRemoveMember' => 'Confirm removal',
			'organization.departments.setDeptAdmin' => ({required Object userId}) => 'Set ${userId} as department admin',
			'organization.departments.unsetDeptAdmin' => ({required Object userId}) => 'Revoke department admin from ${userId}',
			'organization.departments.setAdminFailed' => 'Failed to set department admin',
			'organization.departments.memberGovernActions' => 'Member governance actions',
			'organization.picker.title' => 'Switch enterprise',
			'organization.picker.switchEnterprise' => 'Switch enterprise',
			'organization.picker.switchFailed' => 'Switch failed',
			'organization.picker.switchFailedRecovered' => 'Switch failed; previous selection restored',
			'organization.picker.noneSelected' => 'No enterprise selected',
			'organization.picker.emptyHint' => 'You have not joined any enterprise yet.\nTap "Join enterprise" below and enter the invite code',
			'organization.picker.joinEnterprise' => 'Join enterprise',
			'organization.picker.joinOrgIdLabel' => 'Enterprise ID',
			'organization.picker.joinOrgIdHint' => 'Provided by an enterprise admin (numeric ID)',
			'organization.picker.joinOrgIdInvalid' => 'Enter a valid enterprise ID (numeric)',
			'organization.picker.joinCodeLabel' => 'Enterprise invite code',
			'organization.picker.joinSubmit' => 'Join',
			'organization.picker.joinInvalidCode' => 'The enterprise invite code is invalid or revoked',
			'organization.picker.joinExpiredCode' => 'The enterprise invite code has expired',
			'organization.picker.joinFailed' => ({required Object msg}) => 'Join failed: ${msg}',
			'organization.picker.joinScanQr' => 'Scan QR code',
			'organization.picker.joinCodeOnlyHint' => 'Enter the 8-character invite code',
			'organization.picker.joinConfirmTitle' => 'Confirm joining',
			'organization.picker.joinConfirmWith' => ({required Object name}) => 'You are about to join "${name}"',
			'organization.picker.joinConfirmWithRole' => ({required Object name, required Object role}) => 'Join "${name}" as ${role}?',
			'organization.picker.joinRoleMember' => 'Regular member',
			'organization.picker.joinRoleAdmin' => 'Admin',
			'organization.picker.joinConfirmSubmit' => 'Confirm',
			'organization.picker.joinBack' => 'Back',
			'organization.picker.joinQrHint' => 'Aim at the enterprise invite QR code to join',
			'organization.picker.joinQrInvalid' => 'Not a valid enterprise invite QR code',
			'organization.inviteColleagues.title' => 'Invite colleagues',
			'organization.inviteColleagues.tabInvite' => 'Invite',
			'organization.inviteColleagues.tabPossible' => 'Possible colleagues',
			'organization.inviteColleagues.wechatInvite' => 'Invite via WeChat',
			'organization.inviteColleagues.wechatInviteHint' => 'Send the invite code to WeChat friends; they join via imboy',
			'organization.inviteColleagues.faceToFace' => 'Invite face to face',
			'organization.inviteColleagues.faceToFaceHint' => 'Colleagues scan the QR code or enter the invite code',
			'organization.inviteColleagues.fromWechatGroup' => 'Add from WeChat groups',
			'organization.inviteColleagues.fromWechatGroupHint' => 'Share the invite code to a WeChat group for colleagues to join',
			'organization.inviteColleagues.shareText' => ({required Object orgName, required Object code, required Object inviteUrl}) => '${orgName} invites you to join imboy\nInvite code: ${code} (valid for 7 days)\nJoin via link: ${inviteUrl}\nOpen the imboy app and enter the code under Directory > Join organization',
			'organization.inviteColleagues.shareToWechat' => 'Share invite to WeChat',
			'organization.inviteColleagues.copyInviteCode' => 'Copy invite code',
			'organization.inviteColleagues.codeValidityHint' => 'The invite code is valid for 7 days; regenerating invalidates the old code immediately',
			'organization.inviteColleagues.possibleLoadFailed' => 'Failed to load possible colleagues, please retry',
			'organization.inviteColleagues.revokeFailed' => 'Failed to revoke, please retry later',
			'organization.inviteColleagues.guideCodeMissing' => 'No active invite code yet; ask an enterprise admin to generate one first',
			'organization.inviteColleagues.possibleEmptyCta' => 'Invite colleagues',
			'organization.inviteColleagues.codeLoadFailed' => 'Failed to load the invite code, please retry',
			'organization.inviteColleagues.codeMissingHint' => 'No active invite code yet; generate one to share',
			'organization.inviteColleagues.generateCode' => 'Generate code',
			'organization.inviteColleagues.generateForbidden' => 'Only enterprise admins can generate the invite code',
			'organization.inviteColleagues.possibleEmpty' => 'No pending colleagues',
			'organization.inviteColleagues.possibleEmptyHint' => 'Invite your colleagues to join',
			'organization.inviteColleagues.invitedBy' => ({required Object name}) => 'Invited by ${name}',
			'organization.inviteColleagues.invitedAt' => ({required Object time}) => 'Invited at ${time}',
			'organization.inviteColleagues.revoke' => 'Revoke',
			'organization.inviteColleagues.revokeTitle' => 'Revoke invitation',
			'organization.inviteColleagues.revokeBody' => ({required Object name}) => 'Revoke the invitation for "${name}"?',
			'organization.inviteColleagues.revoked' => 'Invitation revoked',
			'organization.inviteColleagues.groupStep1' => 'Share the invite code to your WeChat group',
			'organization.inviteColleagues.groupStep2' => 'Colleagues copy the code and open the imboy app',
			'organization.inviteColleagues.groupStep3' => 'Enter the code under Directory > Join organization',
			'organization.inviteColleagues.codeLabelWith' => ({required Object code}) => 'Invite code: ${code}',
			'organization.inviteQr.orgQrcode' => 'Enterprise QR code',
			'organization.inviteQr.title' => 'Invite members',
			'organization.inviteQr.entryHint' => 'Show the QR code or share the invite code; others join by scanning or typing',
			'organization.inviteQr.scanHint' => 'Others scan this code with the imboy scanner to join this enterprise',
			'organization.inviteQr.codeLabel' => 'Enterprise invite code',
			'organization.inviteQr.expiresWith' => ({required Object date}) => 'Valid until ${date}',
			'organization.inviteQr.generate' => 'Generate invite code',
			'organization.inviteQr.generateFirst' => 'No active invite code yet. A generated code is valid for 7 days; others can join by scanning or entering it.',
			'organization.inviteQr.regenerate' => 'Regenerate',
			'organization.inviteQr.regenerateTitle' => 'Regenerate invite code?',
			'organization.inviteQr.regenerateBody' => 'The current code will be revoked immediately; QR codes and codes already shared will stop working.',
			'organization.inviteQr.generateFailed' => 'Failed to generate the invite code, try again later',
			'organization.inviteQr.loadFailed' => 'Failed to load the invite code',
			'organization.inviteQr.notAdmin' => 'Only the enterprise Owner/Admin can manage invite codes',
			'organization.inviteQr.copyCode' => 'Copy code',
			'organization.inviteQr.copied' => 'Invite code copied',
			'organization.inviteQr.inviteDisabledPending' => 'The enterprise is pending review; members can be invited once approved',
			'organization.directory.currentMembersSection' => 'Direct members',
			'organization.directory.structureSection' => 'Organization structure',
			'organization.directory.title' => 'Directory',
			'organization.directory.deptSection' => 'Departments',
			'organization.directory.allMembersSection' => 'All members',
			'organization.directory.membersRestricted' => 'The full member list is visible to enterprise admins only; expand a department to see its members.',
			'organization.directory.imProfileEntry' => 'View IM profile',
			'organization.directory.myDepartmentsSection' => 'My departments',
			'organization.directory.membersSection' => 'Members',
			'organization.directory.memberCountWith' => ({required Object count}) => '${count} members',
			'organization.directory.searchHint' => 'Search departments or members',
			'organization.directory.emptyDepartments' => 'No sub-departments',
			'organization.directory.emptyMembers' => 'No members',
			'organization.directory.emptySearch' => 'No matches',
			'organization.directory.switchVerifyFailed' => 'Target organization unavailable or you are no longer a member',
			'organization.directory.switchShellFailed' => 'Failed to load workspaces of the new organization',
			'organization.directory.inviteColleaguesRow' => 'Invite colleagues...',
			'organization.directory.memberTotal' => ({required Object count}) => '${count} members in total',
			'organization.memberDetail.roleLabel' => 'Enterprise role',
			'organization.memberDetail.roleRestricted' => 'Visible to enterprise admins only',
			'organization.memberDetail.accountLabel' => 'Login account',
			'organization.memberDetail.joinedLabel' => 'Joined',
			'organization.memberDetail.workspacesTitle' => 'Authorized workspaces',
			'organization.memberDetail.workspacesEmpty' => 'This member has no workspace in this enterprise yet',
			'organization.memberDetail.workspacesFailed' => 'Failed to load authorized workspaces',
			'organization.manage.renameWorkspace' => 'Rename workspace',
			'organization.manage.renameWorkspaceTitle' => ({required Object name}) => 'Rename "${name}"',
			'organization.manage.wsMembersEntry' => 'Manage members',
			'organization.manage.renameGroup' => 'Rename',
			'organization.manage.renameGroupTitle' => ({required Object name}) => 'Rename "${name}"',
			'organization.manage.groupGovernance' => 'Members & roles',
			'organization.manage.renameChannel' => 'Rename',
			'organization.manage.channelAdmins' => 'Admins',
			'organization.manage.channelSubscribersEntry' => 'Subscribers',
			'organization.manage.entry' => 'Enterprise management',
			'organization.manage.entryRestricted' => 'Enterprise management (admins only)',
			'organization.manage.title' => 'Enterprise management',
			'organization.manage.orgNotFound' => 'Enterprise not found, or you cannot view it',
			'organization.manage.roleLine' => ({required Object role}) => 'My role: ${role}',
			'organization.manage.readOnlyHint' => 'Read-only facts; management actions require owner/admin',
			'organization.manage.workspaceOwnerHint' => 'Only workspaces you own are shown; organization-level actions (create workspace, set default) require the organization owner or an admin.',
			'organization.manage.forbiddenTitle' => 'No management permission',
			'organization.manage.forbiddenBody' => 'Enterprise management is limited to the owner and admins. Ask an admin to adjust your role if you need access.',
			'organization.manage.workspaceSection' => 'Workspaces',
			'organization.manage.createWorkspace' => 'New workspace',
			'organization.manage.workspaceNameHint' => 'Workspace name',
			'organization.manage.workspaceEmpty' => 'No workspaces yet',
			'organization.manage.workspaceEmptyHint' => 'You have not joined a workspace in this enterprise yet. Create one from the top-right action.',
			'organization.manage.workspaceScopeNote' => 'Only workspaces you have joined are listed; other workspaces in this enterprise do not appear.',
			'organization.manage.defaultBadge' => 'Default workspace',
			'organization.manage.notDefaultBadge' => 'Not default',
			'organization.manage.archivedBadge' => 'Archived',
			'organization.manage.ownerBadge' => 'I am the owner',
			'organization.manage.memberBadge' => 'I am a member',
			'organization.manage.setDefault' => 'Set as default workspace',
			'organization.manage.archiveWorkspace' => 'Archive workspace',
			'organization.manage.archiveWorkspaceTitle' => ({required Object name}) => 'Archive 「${name}」?',
			'organization.manage.archiveWorkspaceBody' => 'An archived workspace becomes read-only and its groups and channels stop accepting writes. If it is the enterprise default workspace, set a replacement first. Archiving can be undone.',
			'organization.manage.restoreWorkspace' => 'Restore workspace',
			'organization.manage.resourceSection' => 'Groups and channels',
			'organization.manage.resourceNeedsWorkspace' => 'A workspace is required before managing groups and channels.',
			'organization.manage.resourceLoadFailed' => ({required Object err}) => 'Load failed: ${err}',
			'organization.manage.retry' => 'Retry',
			'organization.manage.groupSection' => 'Enterprise groups',
			'organization.manage.createGroup' => 'New group',
			'organization.manage.creationRecoveryUnavailable' => 'Creation result unknown, retry later',
			'organization.manage.groupCreatedRenamePending' => ({required Object gid}) => 'Group created (ID: ${gid}); name was not saved',
			'organization.manage.groupNameHint' => 'Group name',
			'organization.manage.groupEmpty' => 'No enterprise groups yet',
			'organization.manage.groupMembers' => ({required Object count}) => '${count} members',
			'organization.manage.dissolveGroup' => 'Dissolve group',
			'organization.manage.dissolveGroupTitle' => ({required Object name}) => 'Dissolve 「${name}」?',
			'organization.manage.dissolveGroupBody' => 'Dissolving cannot be undone. Membership ends, but message history and audit records are kept.',
			'organization.manage.channelSection' => 'Enterprise channels',
			'organization.manage.createChannel' => 'New channel',
			'organization.manage.channelNameHint' => 'Channel name',
			'organization.manage.channelPolicyNote' => 'Enterprise channels are always free and non-public: they never appear in public discovery, and members subscribe through the workspace.',
			'organization.manage.channelEmpty' => 'No enterprise channels yet',
			'organization.manage.channelSubscribers' => ({required Object count}) => '${count} subscribers',
			'organization.manage.createChannelFailed' => 'Failed to create the channel',
			'organization.manage.archiveChannel' => 'Archive channel',
			'organization.manage.archiveChannelTitle' => ({required Object name}) => 'Archive 「${name}」?',
			'organization.manage.archiveChannelBody' => 'An archived channel leaves all public surfaces and members no longer see it. Archiving can be undone.',
			'organization.manage.restoreChannel' => 'Restore',
			'organization.manage.archivedChannelSection' => 'Archived channels',
			'organization.contactEntry.browserEntry' => 'Open directory',
			'organization.contactEntry.loadFailed' => 'Failed to load organization info',
			'organization.hub.sectionResources' => 'Organization resources',
			'organization.hub.sectionAdmin' => 'Admin area',
			'organization.hub.zoneMembers' => 'Members',
			'organization.hub.zoneMembersDesc' => 'Directory · browse by department',
			'organization.hub.zoneDepartments' => 'Departments',
			'organization.hub.zoneDepartmentsDesc' => 'Department directory and hierarchy',
			'organization.hub.zoneGroups' => 'Groups',
			'organization.hub.zoneGroupsDesc' => 'Org groups · via admin console',
			'organization.hub.zoneChannels' => 'Channels',
			'organization.hub.zoneChannelsDesc' => 'Org channels · via admin console',
			'organization.hub.zoneTools' => 'Tools',
			'organization.hub.zoneToolsDesc' => 'Workspaces · projects and collaboration',
			'organization.hub.zoneOrgTools' => 'Enterprise tools',
			'organization.hub.zoneOrgToolsDesc' => 'Workspaces, projects and tasks authorized in this enterprise',
			'organization.hub.adminMembers' => 'Member governance',
			'organization.hub.adminMembersDesc' => 'Roles · remove members',
			'organization.hub.adminInvitations' => 'Invitation management',
			'organization.hub.adminInvitationsDesc' => 'Create and revoke invitations',
			'organization.hub.adminManage' => 'Organization admin',
			'organization.hub.adminManageDesc' => 'Workspaces · groups · channels',
			'organization.hub.adminCsGovernance' => 'Support governance',
			'organization.hub.adminCsGovernanceDesc' => 'Seat quota · seat suspend/resume',
			'organization.wsMembers.title' => ({required Object ws}) => 'Workspace members · ${ws}',
			'organization.wsMembers.invite' => 'Invite members',
			'organization.wsMembers.inviteHint' => 'Pick contacts via the existing wizard (workspace owner only)',
			'organization.wsMembers.readOnlyHint' => 'Read-only view; write actions are limited to the workspace owner.',
			'organization.wsMembers.memberCount' => ({required Object count}) => 'Members ${count}',
			'organization.wsMembers.notFound' => 'Workspace not found or not visible to you',
			'organization.wsMembers.roleOwner' => 'Owner',
			'organization.wsMembers.roleMember' => 'Member',
			'organization.wsMembers.roleGuest' => 'Guest',
			'organization.wsMembers.changeRole' => 'Change role',
			'organization.wsMembers.setRoleMember' => 'Set as member',
			'organization.wsMembers.setRoleGuest' => 'Set as guest',
			'organization.wsMembers.transferOwner' => 'Transfer owner',
			'organization.wsMembers.transferOwnerTitle' => ({required Object name}) => 'Transfer owner of "${name}"?',
			'organization.wsMembers.transferOwnerBody' => 'After the transfer you are no longer the workspace owner; governance rights move to the new owner, who can transfer back.',
			'organization.wsMembers.removeMember' => 'Remove member',
			'organization.wsMembers.removeTitle' => ({required Object name}) => 'Remove "${name}"?',
			'organization.wsMembers.removeBody' => 'The member leaves this workspace; if they still own projects or have open tasks, the server rejects and lists the conflicts.',
			'organization.wsMembers.archivedReadOnly' => 'Workspace archived: governance writes are disabled by the server.',
			'organization.tools.title' => 'Enterprise tools',
			'organization.tools.titleWithOrg' => ({required Object name}) => '${name} · Enterprise tools',
			'organization.tools.scopeNote' => 'Only workspaces you joined in this enterprise and their projects are listed; tasks and milestones live in the project detail page.',
			'organization.tools.archivedNote' => 'Enterprise archived: the tools area is read-only.',
			'organization.tools.workspaceEmpty' => 'No joined workspaces',
			'organization.tools.workspaceEmptyHint' => 'Workspaces in this enterprise that you have not joined do not appear here.',
			'organization.tools.projectCount' => ({required Object count}) => 'Projects ${count}',
			'organization.tools.projectsEmpty' => 'No projects yet',
			'organization.tools.projectsError' => ({required Object err}) => 'Failed to load projects: ${err}',
			'organization.tools.moreInWorkspaceShell' => 'Browse all workspaces',
			'organization.tools.moreInWorkspaceShellHint' => 'Open the global workspace switcher (cross-enterprise).',
			'organization.chart.zoomIn' => 'Zoom in',
			'organization.chart.zoomOut' => 'Zoom out',
			'organization.chart.fit' => 'Fit to window',
			'organization.chart.expand' => 'Expand departments',
			'organization.chart.collapse' => 'Collapse departments',
			'organization.chart.gestureHint' => 'Drag to pan · Pinch to zoom',
			'organization.chart.directMembers' => ({required Object count}) => '${count} direct members',
			'organization.experienceUi.switchSpace' => 'Switch space',
			'organization.experienceUi.personalSpace' => 'Personal space',
			'organization.experienceUi.enterpriseSpaces' => 'Enterprise spaces',
			'organization.experienceUi.currentSpace' => 'Current space',
			'organization.experienceUi.enterpriseInfo' => 'Enterprise info',
			'organization.experienceUi.collaborationSpace' => 'Collaboration spaces',
			'organization.experienceUi.groupContent' => 'Group content',
			'organization.experienceUi.groupCollaboration' => 'Group collaboration',
			'organization.experienceUi.defaultWorkspace' => 'Default workspace',
			'organization.experienceUi.defaultAvailable' => 'Configured',
			'organization.experienceUi.defaultUnknown' => 'Temporarily unavailable',
			'organization.experienceUi.defaultHint' => 'Join the workspace to access it. The default setting does not grant access.',
			'organization.experienceUi.accountCheck' => 'Account deletion checks',
			'organization.experienceUi.workspaceContext' => ({required Object name}) => 'Workspace: ${name}',
			'organization.experienceUi.noIntro' => 'No description',
			'organization.experienceUi.talkRecordPersonalPendingTitle' => 'Personal conversation records need attention',
			'organization.experienceUi.talkRecordPersonalPendingBody' => 'Resolve your personal conversation records, then check deletion requirements again.',
			'organization.experienceUi.talkRecordCleanupPendingTitle' => 'Recording files are still being cleaned up',
			'organization.experienceUi.talkRecordCleanupPendingBody' => 'The record is deleted but file cleanup is incomplete. View current progress. Retention and processing safeguards cannot be bypassed.',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingTitle' => 'Enterprise record responsibility needs transfer',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingBody' => 'Transfer management responsibility first. A transfer does not automatically remove historical identity references.',
			'organization.experienceUi.talkRecordRetainedIdentityPendingTitle' => 'Historical identity references need review',
			'organization.experienceUi.talkRecordRetainedIdentityPendingBody' => 'Historical records still reference this identity, so account deletion cannot complete yet. A transfer may not resolve these references.',
			'organization.experienceUi.openPersonalTalkRecords' => 'View personal conversation records',
			'organization.experienceUi.viewTalkRecordCleanup' => 'View cleanup progress',
			'organization.experienceUi.cleanupRecordLabel' => 'Record',
			'organization.experienceUi.cleanupResourcesTruncated' => 'Only the first 20 are shown. Refresh after resolving them to check for more.',
			'organization.experienceUi.unknownBlockerTitle' => 'More items need attention',
			'passport.loginHistoryToggle' => 'Show login history',
			'passport.hintEmail' => 'Please enter email',
			'passport.hintMobile' => 'Please enter mobile number',
			'passport.hintPassword' => 'Please enter password',
			'passport.hintVerifyCode' => 'Please enter verification code',
			'passport.getVerifyCode' => 'Get Code',
			'passport.oneKeyLogin' => 'One-tap Login',
			'passport.qrCodeExpired' => 'QR code has expired. Please scan again.',
			'passport.qrCodeUsed' => 'This QR code has already been used',
			'passport.qrConnecting' => 'Connecting...',
			'passport.qrLoginAction' => 'Confirm Login',
			'passport.qrLoginCancelled' => 'Login cancelled',
			'passport.qrLoginCancelledByMe' => 'You cancelled this login',
			'passport.qrLoginConfirming' => 'Signing in...',
			'passport.qrLoginLoggedIn' => 'Logged in',
			'passport.qrLoginSuccess' => 'Login successful',
			'passport.qrWebLoginTitle' => 'Web Login Confirmation',
			'passport.qrWebLoginDesc' => 'Confirm whether to log in to this account on the web',
			'passport.alipayNotSupportedWeb' => 'Alipay login is not supported on web',
			'passport.oneKeyNotSupportedWeb' => 'One-tap login is not supported on web',
			'passport.oneKeyInitFailed' => 'Failed to initialize one-tap login, please try again later',
			'passport.oneKeyNoSimCard' => 'The current network is not supported, or the phone has no SIM card',
			'passport.cannotGetScreenSize' => 'Unable to get screen size',
			'passport.oneKeyFailedRetry' => 'One-tap login failed, check your network and try again',
			'splash.slogan' => 'Connect Freely, Communicate Anywhere',
			'talkRecord.entryTitle' => 'Face-to-face Notes',
			'talkRecord.entrySubtitlePersonal' => 'Recordings and transcripts of in-person conversations',
			'talkRecord.entrySubtitleOrg' => 'Team notes for meetings and interviews',
			'talkRecord.listTitle' => 'Face-to-face Notes',
			'talkRecord.contextSectionTitle' => 'Current space',
			'talkRecord.contextPersonal' => 'Personal space',
			'talkRecord.contextOrgFallback' => 'Current organization',
			'talkRecord.filterAll' => 'All',
			'talkRecord.filterOwned' => 'Created by me',
			'talkRecord.filterShared' => 'Shared with me',
			'talkRecord.searchHint' => 'Search notes',
			'talkRecord.durationLabel' => 'Duration',
			'talkRecord.untitledRecord' => 'Untitled note',
			'talkRecord.visibilityOwnerOnly' => 'Only me',
			'talkRecord.visibilityShared' => 'Shared',
			'talkRecord.localDraftBadge' => 'Local draft',
			'talkRecord.statusRecording' => 'Recording',
			'talkRecord.statusUploading' => 'Uploading',
			'talkRecord.statusVerifying' => 'Verifying upload',
			'talkRecord.statusAssembling' => 'Assembling audio',
			'talkRecord.statusUploadFailed' => 'Upload failed, retry available',
			'talkRecord.statusTranscribeQueued' => 'Transcription queued',
			'talkRecord.statusTranscribeRunning' => 'Transcribing',
			'talkRecord.statusTranscribeReady' => 'Transcribed',
			'talkRecord.statusTranscribeFailed' => 'Transcription failed, audio still playable',
			'talkRecord.statusNoSpeech' => 'No transcribable speech detected',
			'talkRecord.statusRecordOnly' => 'Audio only',
			'talkRecord.emptyNeverCreatedTitle' => 'No face-to-face notes yet',
			'talkRecord.emptyNeverCreatedSubtitle' => 'Save recordings and transcripts here after in-person conversations',
			'talkRecord.emptyNoMatchTitle' => 'No matching notes',
			'talkRecord.emptyNoMatchSubtitle' => 'No results under the current filter or search. Try adjusting them.',
			'talkRecord.createRecord' => 'New Note',
			'talkRecord.loadFailedTitle' => 'Failed to load notes',
			'talkRecord.loadFailedAction' => 'Retry',
			'talkRecord.prepareTitle' => 'New Face-to-face Note',
			'talkRecord.fieldTitleLabel' => 'Title',
			'talkRecord.fieldTitlePlaceholder' => 'Optional, helps you find it later',
			'talkRecord.saveToSectionTitle' => 'Save to',
			'talkRecord.saveToChangeAction' => 'Change',
			'talkRecord.processingSectionTitle' => 'Processing',
			'talkRecord.processingRecordOnly' => 'Audio only',
			'talkRecord.processingTranscribe' => 'Transcribe',
			'talkRecord.processingSummarize' => 'Transcribe and summarize',
			'talkRecord.processingRecordOnlyHint' => 'Saves the recording only; you can upgrade to transcription later on the detail page.',
			'talkRecord.processingReasonUnavailable' => 'Transcription is not configured on this instance, only the recording will be saved.',
			'talkRecord.processingReasonQuota' => 'Transcription quota is unavailable, only the recording will be saved; recording is not affected.',
			'talkRecord.processingReasonLoadFailed' => 'Processing capabilities could not be loaded, falling back to audio only.',
			'talkRecord.maxDurationHint' => ({required Object minutes}) => 'Up to ${minutes} minutes per note',
			'talkRecord.collabSectionTitle' => 'Collaboration',
			'talkRecord.collabSectionSubtitle' => 'Optional, applies to organization notes only',
			'talkRecord.collabParticipantsLabel' => 'Participants',
			'talkRecord.collabParticipantsEmpty' => 'No participants selected',
			'talkRecord.collabParticipantsCount' => ({required Object count}) => '${count} selected',
			'talkRecord.collabParticipantsUnavailable' => 'Participant directory pending; share the note after creation instead.',
			'talkRecord.noticeCheckbox' => 'I have informed on-site participants about this recording and how it will be processed',
			'talkRecord.noticeHint' => 'Confirm that participants were informed before recording',
			'talkRecord.startRecording' => 'Start Recording',
			'talkRecord.micDeniedTitle' => 'Microphone access needed',
			'talkRecord.micDeniedMessage' => 'Face-to-face notes need the microphone to record the conversation. Permission was denied; retry or enable it in system settings.',
			'talkRecord.micRetry' => 'Retry',
			'talkRecord.micOpenSettings' => 'Open Settings',
			'talkRecord.recordingUnavailableTitle' => 'Unable to start recording',
			'talkRecord.recordingUnavailableMessage' => 'Check for an unfinished recording, microphone permission, and available storage. Your draft and existing audio segments are preserved.',
			'talkRecord.saveLocationTitle' => 'Save Location',
			'talkRecord.saveLocationPersonalSection' => 'Personal',
			'talkRecord.saveLocationOrgSection' => 'Organizations',
			'talkRecord.saveLocationWorkspaceOptional' => 'No workspace',
			'talkRecord.saveLocationEmpty' => 'No save location available',
			'talkRecord.retentionPolicyLabel' => 'Retention',
			'talkRecord.changeConfirmTitle' => 'Change save location',
			'talkRecord.changeConfirmTarget' => ({required Object name}) => 'Will save to: ${name}',
			'talkRecord.changeConfirmKeepTitle' => 'The title and notes you entered will be kept',
			'talkRecord.changeConfirmClearParticipants' => 'Participant selections that do not apply to the new location will be cleared',
			'talkRecord.changeConfirmRecheck' => 'Processing will be rechecked against the new location\'s capabilities',
			'talkRecord.changeConfirmAction' => 'Change',
			'talkRecord.barRecording' => 'Recording · saving segments on device',
			'talkRecord.barPaused' => 'Paused, not counted as recording time',
			'talkRecord.barInterrupted' => 'Recording interrupted · resume manually',
			'talkRecord.barOriginPrefix' => 'From',
			'talkRecord.barExpandHint' => 'View recording status',
			'talkRecord.barControlsUnavailable' => 'Recording controls come from the recording engine; this build shows a placeholder',
			'talkRecord.barOriginPersonal' => 'Personal space',
			'talkRecord.barOriginOrgFallback' => 'Organization space',
			'talkRecord.roleOwner' => 'Owner',
			'talkRecord.roleEditor' => 'Editor',
			'talkRecord.roleViewer' => 'Viewer',
			'talkRecord.roleEditorHint' => 'You can proofread the transcript and speakers and edit shared notes; sharing and deletion are managed by the owner.',
			'talkRecord.tabSummary' => 'Summary',
			'talkRecord.tabTranscript' => 'Transcript',
			'talkRecord.speakersEntry' => 'Speaker review',
			'talkRecord.playbackUnavailable' => 'Playback not permitted for you',
			'talkRecord.playbackTicketFailed' => 'Playback session unavailable, retry available',
			'talkRecord.playbackPlayLabel' => 'Play',
			'talkRecord.playbackPauseLabel' => 'Pause',
			'talkRecord.playbackProgressLabel' => ({required Object position, required Object duration}) => 'Playback progress ${position} / ${duration}',
			'talkRecord.returnToPlayback' => 'Back to playing position',
			'talkRecord.transcriptSearchHint' => 'Search transcript keywords',
			'talkRecord.transcriptHitCount' => ({required Object count}) => '${count} matches; tap a time point to listen from there',
			'talkRecord.transcriptNoHit' => 'No matching segments',
			'talkRecord.transcriptEmpty' => 'No transcript segments yet',
			'talkRecord.speakerUnknown' => 'Unknown speaker',
			'talkRecord.speakerAnonymousPill' => 'Anonymous',
			'talkRecord.speakerManualPill' => 'Manually tagged',
			'talkRecord.speakerSelfClaimPill' => 'Self-claimed',
			'talkRecord.markPillPrefix' => 'Highlight',
			'talkRecord.markDefaultText' => 'Manual highlight',
			'talkRecord.segmentHumanEditedPill' => 'Human edited',
			'talkRecord.segmentRowSemanticLabel' => ({required Object speaker, required Object time}) => 'Speech by ${speaker} at ${time}',
			'talkRecord.segmentListenLabel' => ({required Object time}) => 'Listen from ${time}',
			'talkRecord.detailRecordOnlyTitle' => 'Audio-only recording',
			'talkRecord.detailRecordOnlyBody' => 'Transcription was not requested; no transcript or summary yet. The recording is playable and can be upgraded later.',
			'talkRecord.detailNoSpeechTitle' => 'No transcribable speech detected',
			'talkRecord.detailNoSpeechBody' => 'The recording is kept. No transcribable speech was found in this recording.',
			'talkRecord.detailTranscribeFailedTitle' => 'Transcription failed',
			'talkRecord.detailTranscribeFailedBodyEditor' => 'Transcription failed; the recording is still playable. You can retry transcription.',
			'talkRecord.detailTranscribeFailedBodyViewer' => 'Transcription failed; the recording is still playable. Please contact the owner to retry.',
			'talkRecord.detailTranscribingTitle' => 'Transcribing',
			'talkRecord.detailTranscribingBody' => 'The transcript will appear here once ready; no estimated completion time while processing.',
			'talkRecord.detailTranscribeRetry' => 'Retry transcription',
			'talkRecord.summarySectionTitle' => 'Summary',
			'talkRecord.summaryDraftBadge' => 'AI draft · verify before use',
			'talkRecord.summaryStaleBanner' => 'The transcript or speaker names were updated; this summary may be outdated',
			'talkRecord.summaryDecisionsTitle' => 'Key decisions',
			'talkRecord.summaryActionsTitle' => 'Action drafts',
			'talkRecord.summaryAssigneeUnset' => 'Assignee unset',
			'talkRecord.summaryJumpToSource' => 'View source segment',
			'talkRecord.summaryQueued' => 'Summary queued; it will appear once generated.',
			'talkRecord.summaryRunning' => 'Summarizing; it will appear once generated.',
			'talkRecord.summaryNotGenerated' => 'Transcript ready, but no summary requested yet.',
			'talkRecord.summaryNoSource' => 'No transcript yet, so no summary can be generated.',
			'talkRecord.summaryUnavailable' => 'The summary service is not configured on this instance.',
			'talkRecord.summaryFailed' => 'Summary generation failed; retry later.',
			'talkRecord.notesTitle' => 'Shared notes',
			'talkRecord.notesSharedHint' => 'Shared with the note; visible to everyone who can view this record.',
			'talkRecord.notesReadonlyHint' => 'Shared with the note; read-only for you.',
			'talkRecord.notesEditAction' => 'Edit',
			'talkRecord.notesPlaceholder' => 'Add conclusions, context, and more',
			'talkRecord.notesEmpty' => 'No shared notes yet',
			'talkRecord.notesCancel' => 'Cancel',
			'talkRecord.notesSave' => 'Save notes',
			'talkRecord.notesSavedHint' => 'Notes saved',
			'talkRecord.notesConflictHint' => 'Notes were updated by someone else. Refresh and retry; your input is kept.',
			'talkRecord.notesFailedHint' => 'Save failed, retry later; your input is kept.',
			'talkRecord.moreActionsTitle' => 'More actions',
			'talkRecord.moreActionsCancel' => 'Cancel',
			'talkRecord.actionShare' => 'Sharing',
			'talkRecord.actionExport' => 'Export text',
			'talkRecord.actionDelete' => 'Delete note',
			'talkRecord.actionPendingIntegration' => 'This action arrives in a later release (sharing/export/delete open after the related modules are integrated); this build only provides the entry.',
			'talkRecord.segmentEditTitle' => 'Segment proofreading',
			'talkRecord.segmentTimeLabel' => ({required Object time}) => 'Time point ${time}',
			'talkRecord.segmentOriginalLabel' => 'Original',
			'talkRecord.segmentEditLabel' => 'Proofread text',
			'talkRecord.segmentEditPlaceholder' => 'Correct the transcribed text',
			'talkRecord.segmentSave' => 'Save',
			'talkRecord.segmentResubmit' => 'Resubmit',
			'talkRecord.segmentSaveFailed' => 'Save failed, retry later; your input is kept.',
			'talkRecord.segmentConflictTitle' => 'Version conflict: the segment was changed by someone else',
			'talkRecord.segmentConflictBody' => 'Your input is kept. Compare it with the server\'s latest version and resubmit; saving keeps your input.',
			'talkRecord.segmentAdoptServer' => 'Use server version',
			'talkRecord.speakersTitle' => 'Speaker review',
			'talkRecord.speakersScopeHint' => 'Speaker settings apply to this note only; manual tagging and self-claiming are not identity verification and do not create a voice profile.',
			'talkRecord.speakerSetName' => 'Set display name',
			'talkRecord.speakerSetNameTitle' => 'Set display name',
			'talkRecord.speakerSetNameConfirm' => 'Save',
			'talkRecord.speakerClaimSelf' => 'Claim as me',
			'talkRecord.speakerClaimConflict' => 'This speaker is already claimed by someone else; ask the owner to correct it manually.',
			'talkRecord.speakerAudition' => 'Play sample',
			'talkRecord.speakerMarkColleague' => 'Tag colleague',
			'talkRecord.speakerDirectoryUnavailable' => 'The participant directory is pending, so colleagues cannot be selected yet; set a display name instead.',
			'talkRecord.speakerSourceHint' => 'This name is a manual tag or self-claim, not identity verification.',
			'talkRecord.shareManageTitle' => 'Sharing',
			'talkRecord.shareVisibilitySectionTitle' => 'Current visibility',
			'talkRecord.shareVisibilityOwnerOnly' => 'Only me',
			'talkRecord.shareVisibilityShared' => ({required Object count}) => 'Shared with ${count} people',
			'talkRecord.shareRosterSectionTitle' => 'Who can view',
			'talkRecord.shareOwnerRowLabel' => 'Me · Owner',
			'talkRecord.shareOwnerRowHint' => 'The owner can always view and manage sharing',
			'talkRecord.shareGrantRoleViewer' => 'View and play',
			'talkRecord.shareGrantRoleEditor' => 'Proofread and edit',
			'talkRecord.shareAllowExportPill' => 'Can export',
			'talkRecord.shareExpiresPill' => ({required Object date}) => 'Valid until ${date}',
			'talkRecord.shareGrantEditAction' => 'Edit',
			'talkRecord.shareGrantRevokeAction' => 'Revoke',
			'talkRecord.shareAddEntryOrg' => 'Add colleague',
			'talkRecord.shareAddEntryPersonal' => 'Add contact',
			'talkRecord.shareAddHintOrg' => 'Grant to colleagues in this organization who meet the workspace policy',
			'talkRecord.shareAddHintPersonal' => 'Grant to existing contacts',
			'talkRecord.shareEmptyTitle' => 'Nobody has access yet',
			'talkRecord.shareEmptyBody' => 'This note is visible only to you by default; grant access explicitly so others can view and play it.',
			'talkRecord.shareMyPermissionTitle' => 'My access',
			_ => null,
		} ?? switch (path) {
			'talkRecord.shareMyPermissionNone' => 'You have no grant for this note; sharing is managed by the owner.',
			'talkRecord.shareMyPermissionReadonly' => 'You can view and play this note; sharing is managed by the owner.',
			'talkRecord.shareVisibilityOfRecord' => ({required Object visibility}) => 'Current visibility: ${visibility}',
			'talkRecord.shareEditorCannotManageAcl' => 'Editors cannot manage sharing or delete the note; contact the owner for changes.',
			'talkRecord.shareSaveFeedback' => 'Permissions saved',
			'talkRecord.shareConflictHint' => 'Permissions were updated by someone else. Refresh and retry.',
			'talkRecord.shareSendCard' => 'Send card',
			'talkRecord.shareCardSending' => 'Working…',
			'talkRecord.shareSendCardHint' => 'Generate a note card and send it to a colleague; they still need access to view it.',
			'talkRecord.shareSendNeedsGrant' => 'Add a grant before sending a share card.',
			'talkRecord.shareCardSent' => 'Card sent (sample)',
			'talkRecord.shareCardSendFailed' => 'Send failed, retry available',
			'talkRecord.shareCardSenderUnavailable' => 'Conversation selector unavailable. Go back and try again.',
			'talkRecord.shareRevokeConfirmTitle' => ({required Object name}) => 'Revoke access for ${name}?',
			'talkRecord.shareRevokeConfirmBody' => 'They will no longer be able to access this note. Copies already exported or saved cannot be taken back.',
			'talkRecord.shareRevokeConfirmAction' => 'Revoke',
			'talkRecord.shareRevokeFailedTitle' => 'Could not revoke',
			'talkRecord.shareRevokeFailedBody' => 'Revoke failed, retry later.',
			'talkRecord.grantEditTitle' => 'Edit access',
			'talkRecord.grantEditTitleNew' => 'Grant access',
			'talkRecord.grantEditCandidateSection' => 'Choose who to grant',
			'talkRecord.grantEditCandidateSearchHint' => 'Search name or account',
			'talkRecord.grantEditCandidatesUnavailable' => 'The candidate directory is unavailable, retry later.',
			'talkRecord.grantEditCandidateEmpty' => 'No candidates to grant',
			'talkRecord.grantEditGranteeLabel' => 'Grantee',
			'talkRecord.grantEditRoleSectionTitle' => 'Role',
			'talkRecord.grantEditRoleViewerHint' => 'Can view the note and play the audio; cannot edit content.',
			'talkRecord.grantEditRoleEditorHint' => 'Can proofread transcript and speakers and edit shared notes; cannot manage sharing or delete.',
			'talkRecord.grantEditExportSectionTitle' => 'Allow export',
			'talkRecord.grantEditExportBlockedOrg' => 'Export is disabled by organization policy and cannot be enabled in grants.',
			'talkRecord.grantEditExportBlockedUnknown' => 'Current export policy could not be confirmed, so export cannot be enabled.',
			'talkRecord.grantEditExpiresSectionTitle' => 'Expires',
			'talkRecord.grantEditExpiresOn' => ({required Object date}) => 'Expires on ${date}',
			'talkRecord.grantEditExpiresHint' => 'Optional; access ends automatically at expiry.',
			'talkRecord.grantEditSave' => 'Save permissions',
			'talkRecord.grantEditSaving' => 'Working…',
			'talkRecord.grantEditConflict' => 'Permissions were updated by someone else. Go back to refresh the list and retry; your choices are kept.',
			'talkRecord.grantEditSaveFailed' => 'Save failed, retry later; your choices are kept.',
			'talkRecord.invalidTitle' => 'Temporarily unavailable',
			'talkRecord.invalidBody' => 'This content cannot be viewed right now. It may not exist, or you may not have permission.',
			'talkRecord.invalidBack' => 'Back',
			'talkRecord.resultBack' => 'Back',
			'talkRecord.exportTitle' => 'Export text',
			'talkRecord.exportFormatSectionTitle' => 'Export format',
			'talkRecord.exportFormatTxt' => 'Plain text .txt',
			'talkRecord.exportFormatMd' => 'Markdown .md',
			'talkRecord.exportFormatHint' => 'Export contains text only; no audio or unauthorized participant info.',
			'talkRecord.exportCapabilitySectionTitle' => 'Export availability',
			'talkRecord.exportBlockedNoGrant' => 'Your current role has no export permission; export requires an owner grant or policy allowance.',
			'talkRecord.exportBlockedOrgPolicy' => 'Export is disabled by organization policy.',
			'talkRecord.exportBlockedInstancePolicy' => 'Export is not enabled on this instance.',
			'talkRecord.exportBlockedUnknown' => 'Current export policy could not be confirmed; export is unavailable.',
			'talkRecord.exportIndependentCopyTitle' => 'Independent copy notice',
			'talkRecord.exportIndependentCopyBody' => 'Exporting creates an independent copy; it cannot be taken back by deleting the note or revoking access.',
			'talkRecord.exportIndependentCopyAck' => 'I understand the exported copy cannot be taken back',
			'talkRecord.exportGenerate' => 'Generate export',
			'talkRecord.exportGenerating' => 'Generating…',
			'talkRecord.exportQueuedTitle' => 'Export queued',
			'talkRecord.exportQueuedBody' => 'Request submitted; being queued does not mean the file is ready. Refresh later.',
			'talkRecord.exportRefreshState' => 'Refresh status',
			'talkRecord.exportReadyTitle' => 'Export ready',
			'talkRecord.exportReadyBody' => 'The file is ready to download; the link is short-lived and must be regenerated after expiry.',
			'talkRecord.exportExpiresAt' => ({required Object date}) => 'Valid until ${date}',
			'talkRecord.exportRemaining' => ({required Object minutes}) => 'About ${minutes} min left',
			'talkRecord.exportDownload' => 'Save export',
			'talkRecord.exportDownloading' => 'Downloading and preparing to save…',
			'talkRecord.exportDownloadReady' => 'File saved. This independent copy remains after access is revoked.',
			'talkRecord.exportDownloadFailed' => 'Could not download or save; try again',
			'talkRecord.exportExpiredTitle' => 'Export expired',
			'talkRecord.exportExpiredBody' => 'The download link has expired. Regenerate the export.',
			'talkRecord.exportRegenerate' => 'Regenerate',
			'talkRecord.exportFailedBody' => 'Export generation failed, retry available.',
			'talkRecord.exportConflictHint' => 'The note was updated by someone else. Refresh and retry.',
			'talkRecord.exportFixtureHint' => 'Component stage: the download link is a fixture sample; no real file is produced.',
			'talkRecord.transferTitle' => 'Transfer ownership',
			'talkRecord.transferScopeHint' => 'Transferring changes only the managing owner; the note\'s organization and workspace stay unchanged.',
			'talkRecord.transferCreatedByHint' => 'The creator record stays unchanged; this action is independent of sharing permissions.',
			'talkRecord.transferCandidateSectionTitle' => 'Choose the new owner',
			'talkRecord.transferCandidateEmpty' => 'No eligible colleague candidates',
			'talkRecord.transferCandidateHint' => 'Candidates are colleagues in this organization who meet the workspace policy; eligibility is decided by the server.',
			'talkRecord.transferKeepSectionTitle' => 'Original owner access',
			'talkRecord.transferKeepViewer' => 'Keep my view access after transfer',
			'talkRecord.transferKeepDefaultHint' => 'Off by default: after transfer you will no longer access this note.',
			'talkRecord.transferKeepOnHint' => 'If kept, you can still view and play, but sharing and deletion belong to the new owner.',
			'talkRecord.transferSubmit' => 'Transfer ownership',
			'talkRecord.transferSubmitting' => 'Transferring…',
			'talkRecord.transferConfirmTitle' => 'Transfer ownership?',
			'talkRecord.transferConfirmTarget' => ({required Object name}) => 'Management responsibility will be transferred to: ${name}',
			'talkRecord.transferConfirmKeepOff' => 'After transfer you keep no view access and can no longer manage this note.',
			'talkRecord.transferConfirmKeepOn' => 'After transfer you keep view access, while management belongs to the new owner.',
			'talkRecord.transferConfirmAction' => 'Confirm transfer',
			'talkRecord.transferSuccessTitle' => 'Ownership transferred',
			'talkRecord.transferSuccessOwner' => ({required Object name}) => 'New owner: ${name}',
			'talkRecord.transferSuccessKeptAccess' => 'You still have view access; sharing is managed by the new owner.',
			'talkRecord.transferSuccessScopeUnchanged' => 'The note\'s organization and workspace are unchanged.',
			'talkRecord.transferFailedBody' => 'Transfer failed, retry later.',
			'talkRecord.transferConflictHint' => 'The note was updated by someone else. Refresh and retry.',
			'talkRecord.transferPersonalUnsupported' => 'Personal notes do not support ownership transfer yet.',
			'talkRecord.transferOnlyOwner' => 'Only the current managing owner can transfer ownership.',
			'talkRecord.transferBackToDetail' => 'Back to note',
			'talkRecord.deleteTitle' => 'Delete note',
			'talkRecord.deleteConfirmTitle' => 'Delete this note?',
			'talkRecord.deleteConfirmDialogContent' => 'Content will no longer be shown; copies already exported or saved cannot be taken back.',
			'talkRecord.deleteConfirmBodyPoint1' => 'Content and summary will no longer be shown after deletion.',
			'talkRecord.deleteConfirmBodyPoint2' => 'Deletion revokes everyone\'s access first; copies already exported or saved cannot be taken back.',
			'talkRecord.deleteConfirmBodyPoint3' => 'Attachments are cleaned up per retention rules and references; submitting cleanup does not mean bytes are deleted immediately.',
			'talkRecord.deleteConfirmAction' => 'Delete',
			'talkRecord.deleteDeleting' => 'Deleting…',
			'talkRecord.deleteOnlyOwner' => 'Only the owner can delete this note.',
			'talkRecord.deleteFailedBody' => 'Delete failed, retry later.',
			'talkRecord.deleteConflictHint' => 'The note was updated by someone else. Refresh and retry.',
			'talkRecord.deleteStatusTitle' => 'Note deleted',
			'talkRecord.deleteStatusNoContentHint' => 'Note content is no longer shown.',
			'talkRecord.deleteCleanupSectionTitle' => 'Attachment cleanup status',
			'talkRecord.cleanupPendingTitle' => 'Cleanup in progress',
			'talkRecord.cleanupPendingBody' => 'Cleanup is queued; a queued job does not mean attachment bytes are deleted.',
			'talkRecord.cleanupBlockedRetentionTitle' => 'Retention period not reached',
			'talkRecord.cleanupBlockedRetentionBody' => 'The note is deleted and attachments are protected by retention rules; cleanup continues after retention ends.',
			'talkRecord.cleanupBlockedHoldTitle' => 'Protected by hold',
			'talkRecord.cleanupBlockedHoldBody' => 'The note is deleted and attachments are protected by a legal hold; cleanup continues after the hold is released.',
			'talkRecord.cleanupRetainedTitle' => 'Attachments still referenced',
			'talkRecord.cleanupRetainedBody' => 'Some attachments are still legally referenced by other business and are not physically deleted yet.',
			'talkRecord.cleanupFailedTitle' => 'Cleanup failed',
			'talkRecord.cleanupFailedBody' => 'Attachment cleanup has not completed. Refresh the status; retry is available when eligible.',
			'talkRecord.cleanupCompleteTitle' => 'Cleanup complete',
			'talkRecord.cleanupCompleteBody' => 'The note and its attachments have been cleaned up.',
			'talkRecord.cleanupNoneTitle' => 'Cleanup not submitted',
			'talkRecord.cleanupNoneBody' => 'The note has not entered the cleanup flow.',
			'talkRecord.cleanupUnknownTitle' => 'Cleanup status unknown',
			'talkRecord.cleanupUnknownBody' => 'Cleanup status is unavailable; refresh to retry.',
			'talkRecord.cleanupRetryAction' => 'Retry cleanup',
			'talkRecord.cleanupRetrying' => 'Retrying…',
			'talkRecord.cleanupRetryFailedBody' => 'Cleanup retry failed; try again later.',
			'talkRecord.deleteRefreshStatus' => 'Refresh cleanup status',
			'talkRecord.deleteBackToList' => 'Back to list',
			'talkRecord.deleteStatusFixtureHint' => 'Component stage: cleanup status comes from a fixture sample; real progress pending integration.',
			'talkRecord.microphoneStopUnconfirmed' => 'Microphone stop is not confirmed. Retry stopping; if it still fails, close the app and check the system microphone indicator.',
			'talkRecord.cleanupWriteOutcomeUnknown' => 'The attachment write outcome is not confirmed. Cleanup is incomplete and remains protected pending operator verification. Refresh to check progress.',
			'talkRecord.exportDownloadCancelled' => 'Save cancelled. You can save again.',
			'talkRecord.shareCardSendPending' => 'Queued; server confirmation is pending. Check the conversation. Retrying will not create a duplicate.',
			'talkRecord.shareCardSendCancelled' => 'Sending cancelled; no new card was sent.',
			'talkRecord.participantsInfoHint' => 'Participants describe attendance only. They do not share this record or verify speakers.',
			'talkRecord.participantsRemove' => 'Remove participant',
			'talkRecord.participantsGuestLabel' => 'Guest name or label',
			'talkRecord.participantsAddGuest' => 'Add guest',
			'talkRecord.participantsInvalid' => 'Select up to 100 people. Guest labels must be unique and 1–120 characters. Eligibility may have changed; check the list.',
			'talkRecord.participantsNoResults' => 'No matching contacts or colleagues. Try searching.',
			'talkRecord.participantsConflict' => 'The list changed and has been refreshed. Review it before editing again.',
			'talkRecord.participantsSaveFailed' => 'Could not confirm the save. Your selection is retained; retry or refresh.',
			'talkRecord.cleanupProcessorUnconfirmed' => 'Processing is stopping or being checked. Temporary audio copies have not yet been confirmed as removed. Refresh to check progress.',
			'talkRecord.uploadNoticeTitle' => 'Confirm before uploading',
			'talkRecord.uploadNoticeHint' => 'Review the current recording notice. This confirms uploading now; it does not rewrite the original recording acknowledgement or change its space.',
			'talkRecord.uploadRecording' => 'Upload recording',
			'talkRecord.retryRecordingUpload' => 'Retry upload',
			'talkRecord.notificationRequiredTitle' => 'Enable recording notifications',
			'talkRecord.notificationRequiredMessage' => 'Allow app notifications and enable the recording notification channel in system settings. Return here and retry after enabling them. Recording has not started.',
			'talkRecord.openNotificationSettings' => 'Open notification settings',
			'talkRecord.processingRecoveryTitle' => 'Confirm recording processing',
			'talkRecord.processingRecoveryHint' => 'The processing notice or processor configuration changed. Confirm to upload and process using the current versions below. The original recording acknowledgement is preserved.',
			'talkRecord.processingRecoveryUnavailable' => 'Processing is currently unavailable. Keep the recording on this device and retry later.',
			'talkRecord.keepRecordingLocal' => 'Keep on this device',
			'talkRecord.confirmProcessingUpload' => 'Agree and upload',
			'talkRecord.cleanupRetryRefreshFailed' => 'Could not read the latest status. Refresh to reconcile.',
			'talkRecord.cleanupRetryAccepted' => 'Retry accepted. Reading the latest cleanup status; queued does not mean attachments are deleted.',
			'talkRecord.cleanupRetryUnknown' => 'The submission outcome is unknown. Refresh first; submitting again reuses the same request.',
			'talkRecord.cleanupRetryPartial' => 'Only exhausted, eligible attachments will be retried. Protected attachments remain retained.',
			'talkRecord.cleanupRetryProtected' => 'Attachments are protected by a hold, retention or another valid reference and cannot be forcibly cleaned up.',
			'talkRecord.cleanupRetryWaiting' => 'Cleanup is not eligible for retry yet. Refresh after upload capabilities or other references expire.',
			'talkRecord.cleanupRetryUnavailable' => 'Cleanup retry permission could not be confirmed. Refresh the status.',
			'talkRecord.cleanupRetryReconcile' => 'Reconcile the same retry request',
			'talkRecord.uploadProgressRegister' => 'Preparing upload',
			'talkRecord.uploadProgressUpload' => 'Uploading audio',
			'talkRecord.uploadProgressConfirm' => 'Confirming audio',
			'talkRecord.uploadProgressSubmitting' => 'Submitting recording',
			'talkRecord.uploadProgressCompleted' => 'Submitted; audio processing pending',
			'talkRecord.uploadProgressFailed' => 'Upload incomplete; retry available',
			'talkRecord.uploadProgressParts' => ({required Object confirmed, required Object total}) => 'Confirmed ${confirmed}/${total} parts',
			'talkRecord.aiServicesTitle' => 'AI services',
			'talkRecord.aiServicesSubtitle' => 'Use your own API accounts. Providers charge for usage.',
			'talkRecord.aiMinimaxTitle' => 'MiniMax',
			'talkRecord.aiZhipuTitle' => 'Zhipu GLM-5.3-Flash',
			'talkRecord.aiMinimaxPurpose' => 'Audio transcription and temporary speaker labels',
			'talkRecord.aiZhipuPurpose' => 'Draft summaries, decisions and action items',
			'talkRecord.aiConfigured' => 'Configured on this device',
			'talkRecord.aiNotConfigured' => 'Not configured',
			'talkRecord.aiLoading' => 'Reading device configuration…',
			'talkRecord.aiDeviceOnlyNotice' => 'Keys are encrypted for this account on this device only. They are not uploaded to IMBoy or included in cloud backup or device migration. Enter them again on a new device.',
			'talkRecord.aiEnterprisePolicyNotice' => 'Saving a key does not authorize external processing. Organization recordings still require organization policy approval and consent for each processing request.',
			'talkRecord.aiMaxNotice' => 'Uses the separately billed Zhipu general API. An annual Coding Plan Max subscription does not automatically cover this usage. Transcripts will be sent to Zhipu.',
			'talkRecord.aiAudioExternalNotice' => 'Transcription sends audio to MiniMax and may incur charges. Each audio request must be at most 500 seconds and 50 MB; the processing flow checks and splits audio.',
			'talkRecord.aiValidationNotice' => 'Saving does not validate the key or send audio or text. Real validation may incur charges and requires separate confirmation.',
			'talkRecord.aiAccountChanged' => 'Your account or deployment changed. Return and reopen this page. Its input has been cleared.',
			'talkRecord.aiCredentialChanged' => 'Device configuration changed or is incomplete. Enter and save the key again, or return and retry.',
			'talkRecord.aiInvalidKey' => 'Enter 16–4096 non-whitespace ASCII characters, without line breaks or control characters.',
			'talkRecord.aiStorageFailed' => 'Device secure storage could not be read or written. Configuration is unconfirmed. Retry; plaintext storage will not be used.',
			'talkRecord.aiUnsupportedPlatform' => 'Device secure storage has not been verified for this platform. Saving keys is unavailable.',
			'talkRecord.aiKeyPlaceholder' => 'Enter API key',
			'talkRecord.aiReplacePlaceholder' => 'Enter a new API key; the stored key is never prefilled',
			'talkRecord.aiSaveAction' => 'Save on this device',
			'talkRecord.aiReplaceAction' => 'Replace device key',
			'talkRecord.aiDeleteAction' => 'Delete device key',
			'talkRecord.aiSaving' => 'Saving…',
			'talkRecord.aiSaved' => 'Saved on this device. The key has not been validated.',
			'talkRecord.aiDeleted' => 'Device configuration deleted. Recordings and existing results are retained.',
			'talkRecord.aiReplaceTitle' => 'Replace this device key?',
			'talkRecord.aiReplaceNotice' => 'Replaces only this account’s configuration for this service on this device. Other accounts and saved recordings are unaffected.',
			'talkRecord.aiDeleteTitle' => 'Delete this device key?',
			'talkRecord.aiDeleteNotice' => 'Stops new requests to this service. Existing recordings and results are retained. Requests already sent to the provider cannot be recalled.',
			'talkRecord.aiCancel' => 'Cancel',
			'talkRecord.aiProcessingConsent' => 'The App submits and queries in the foreground only. An accepted provider task may continue processing and incur charges after you leave. Each step rechecks permission and consent. A known provider task ID resumes queries only; an unknown outcome without an ID stops without automatic resubmission. Local prompts cannot guarantee an account spending cap.',
			'talkRecord.aiProcessTranscribe' => 'Transcribe / continue on this device',
			'talkRecord.aiProcessSummarize' => 'Draft summary / continue on this device',
			'talkRecord.aiProcessingRunning' => 'Processing on this device. Keep this page open.',
			'talkRecord.aiProcessingComplete' => 'Results submitted. Review the transcript and summary draft.',
			'talkRecord.aiProcessingKeyInvalid' => 'Provider rejected the key. Check Settings → AI services on this device. Stopped without automatic resend.',
			'talkRecord.aiProcessingBalance' => 'Provider balance is insufficient. Progress saved; stopped without automatic resend.',
			'talkRecord.aiProcessingUnknown' => 'Provider outcome is unknown and may already be charged. Sending stopped. Review the charge and original execution before any resend.',
			'talkRecord.aiProcessingStopped' => 'Processing stopped; recording retained. Check the device key, permissions, configuration and input. Unconfirmed provider requests are not called again automatically.',
			'talkRecord.aiDoubaoTitle' => 'Doubao Speech 2.0',
			'talkRecord.aiDoubaoPurpose' => 'Audio transcription and temporary speaker labels',
			'talkRecord.aiDoubaoExternalNotice' => 'Transcription sends audio to Volcengine Doubao Speech and may incur provider charges. Configure a device API Key; MiniMax keys are never reused.',
			'talkRecord.aiDoubaoPendingNotice' => 'Doubao transcription is not connected yet. You can save device settings only. Saving does not verify connectivity or enable transcription.',
			'talkRecord.aiProviderPending' => 'The provider is still processing. Progress is saved. Continue later to query; audio will not be submitted again.',
			'talkRecord.aiProviderCancel' => 'Stop transcription',
			'talkRecord.aiProviderCancelNotice' => 'This revokes IMBoy source and operation access. It cannot guarantee the provider stops processing or refunds charges.',
			'talkRecord.aiProviderResubmit' => 'Submit audio again',
			'talkRecord.aiProviderResubmitNotice' => 'This creates a new transcription and may cause a duplicate charge. The original request remains. Submit again and consent to this processing?',
			'talkRecord.aiProviderCancelled' => 'Transcription stopped. Existing audio is retained.',
			'talkRecord.aiProviderResumePreparation' => 'Continue transcription preparation',
			'talkRecord.aiProviderResumeNotice' => 'The original task has not been submitted to the provider. Prepare the audio source again and continue with current permissions and consent.',
			'talkRecord.aiAsrProvider' => 'Transcription service',
			'talkRecord.aiAsrOptionalNotice' => 'AI transcription is optional. A configured MiniMax account is currently supported. Recording alone needs no AI key.',
			'talkRecord.aiUnknownRecoveryTitle' => 'Review unknown execution and request again',
			'talkRecord.aiUnknownRecoveryNotice' => 'The results and charges of the requests below cannot be verified and may already have been charged. Confirming creates a new execution for the same job and requests only unconfirmed chunks again. Duplicate charges are possible. Previous unknown facts and results are retained. Cancel sends no recovery request.',
			'talkRecord.aiUnknownRecoveryRun' => 'Previous execution',
			'talkRecord.aiUnknownRecoveryIntents' => 'Chunk sequence / unknown request ID',
			'talkRecord.aiUnknownRecoveryConfirm' => 'Reviewed; accept possible duplicate charges',
			'welcome.step1Title' => 'Simple Connection',
			'welcome.step1Desc' => 'Experience the joy of seamless communication. Anytime, anywhere.',
			'welcome.step2Title' => 'Secure & Private',
			'welcome.step2Desc' => 'End-to-end encryption Keeps your personal moments strictly yours.',
			'welcome.step3Title' => 'Ready to Explore?',
			'welcome.step3Desc' => 'Join a vibrant community. Let the conversation begin!',
			'welcome.next' => 'Next',
			'welcome.getStarted' => 'Get Started',
			'welcome.skip' => 'Skip',
			'workspace.navOverview' => 'Overview',
			'workspace.navProjects' => 'Projects',
			'workspace.navChannels' => 'Channels',
			'workspace.navGroups' => 'Groups',
			'workspace.pickerTitle' => 'My Workspaces',
			'workspace.switchWorkspace' => 'Switch workspace',
			'workspace.pickerEmptyTitle' => 'No workspace yet',
			'workspace.pickerEmptySubtitle' => 'Create one and get started in 3 minutes (Announcements channel and General group included)',
			'workspace.archivedBadge' => 'Archived',
			'workspace.emptyNoWorkspace' => 'Select or create a workspace first',
			'workspace.experienceModePersonal' => 'Personal',
			'workspace.switchToPersonal' => 'Switch to personal',
			'workspace.createTitle' => 'Create Workspace',
			'workspace.createDesc' => 'One shot creates: the workspace, you as Owner (Workspace Member), an Announcements channel and a General group. All or nothing.',
			'workspace.createNameLabel' => 'Workspace name',
			'workspace.createNameHint' => 'e.g. Website Redesign Team',
			'workspace.createNameRequired' => 'Workspace name is required',
			'workspace.createSubmit' => 'Create',
			'workspace.createEntry' => 'Create Workspace',
			'workspace.createSuccess' => 'Workspace created',
			'workspace.createIdempotentHit' => 'Existing workspace with the same name, entering it',
			'workspace.createTemplateTitle' => 'Will be initialized',
			'workspace.createTemplateChannel' => 'Announcements channel (you become publisher & subscriber)',
			'workspace.createTemplateGroup' => 'General group (you become a Group Member)',
			'workspace.createTemplateOwner' => 'You become the workspace Owner (Workspace Member)',
			'workspace.overviewTitle' => 'Overview',
			'workspace.overviewResources' => 'Resources',
			'workspace.overviewPinnedContent' => 'Pinned channel posts',
			'workspace.overviewPinnedEmpty' => 'No pinned channel posts yet; Group Notices are not aggregated here (they belong to each group)',
			'workspace.overviewRecentFiles' => 'Recent files',
			'workspace.overviewRecentFilesEmpty' => 'Recently uploaded files will appear here; attachments are also available inside each channel',
			'workspace.membersTitle' => 'Workspace Members',
			'workspace.membersCountLabel' => ({required Object count}) => '${count} members',
			'workspace.membersEmpty' => 'No workspace members yet',
			'workspace.membersEmptySubtitle' => 'Invite registered users as Workspace Members (Owner / Member / Guest)',
			'workspace.membersViewAll' => 'View all',
			'workspace.projectsEmptyTitle' => 'No projects yet',
			'workspace.projectsEmptySubtitle' => 'Projects track clear deliverables; a community workspace with only channels and groups is perfectly fine',
			'workspace.channelsEmptyTitle' => 'No workspace channels yet',
			'workspace.channelsEmptySubtitle' => 'Channels publish ongoing content (announcements / docs); for discussion go to Groups',
			'workspace.channelTileSubtitle' => ({required Object count}) => '${count} subscribers',
			'workspace.channelDetailTitle' => 'Channel',
			'workspace.groupsEmptyTitle' => 'You haven\'t joined any workspace groups yet',
			'workspace.groupsEmptySubtitle' => 'Groups are real-time discussion spaces in the workspace (the only chat entry)',
			'workspace.groupTileSubtitle' => ({required Object count}) => '${count} group members',
			'workspace.inviteTitle' => 'Invite Workspace Member',
			'workspace.inviteDesc' => 'Only registered users can be invited; joining a workspace does not auto-join groups or subscribe channels. You can also add them to General and send an Announcements channel invitation.',
			'workspace.inviteSearchHint' => 'Search by username / user ID',
			'workspace.inviteEntry' => 'Invite Workspace Member',
			'workspace.inviteJoinGroupOption' => 'Also join the General group (become a Group Member)',
			'workspace.inviteSubscribeChannelOption' => 'Also send an Announcements channel invitation',
			'workspace.inviteOptionUnavailable' => 'Target resource not found; this option is unavailable',
			'workspace.inviteSubmit' => 'Send invite',
			'workspace.inviteResultsTitle' => 'Results (three independent)',
			'workspace.inviteResultWorkspace' => 'Join workspace (becomes Workspace Member)',
			'workspace.inviteResultGroup' => 'Join General group (becomes Group Member)',
			'workspace.inviteResultChannel' => 'Send Announcements channel invitation (subscription starts after acceptance)',
			'workspace.resultIdle' => 'Not run',
			'workspace.resultRunning' => 'Running',
			'workspace.resultSuccess' => 'Success',
			'workspace.resultFailed' => 'Failed',
			'workspace.joinEntry' => 'Join Workspace',
			'workspace.joinByTeamCode' => 'Join a workspace by team code',
			'workspace.joinTitle' => 'Join Workspace',
			'workspace.joinDesc' => 'Enter a team code to join the workspace',
			'workspace.joinCodeLabel' => 'Team code',
			'workspace.joinCodeHint' => '8 characters, uppercase letters or digits',
			'workspace.joinSubmit' => 'Join',
			'workspace.joinSuccess' => ({required Object name}) => 'Joined "${name}"',
			'workspace.joinAlreadyMember' => 'You are already in this workspace',
			'workspace.joinInvalidCode' => 'Team code is invalid or revoked',
			'workspace.joinExpiredCode' => 'Team code has expired',
			'workspace.inviteCodeSectionTitle' => 'Team Code Invite',
			'workspace.inviteCodeGenerate' => 'Generate team code',
			'workspace.inviteCodeCopy' => 'Copy',
			'workspace.inviteCodeRevoke' => 'Revoke',
			'workspace.inviteCodeExpiresAt' => ({required Object expiresAt}) => 'Valid until ${expiresAt}',
			'workspace.roleOwner' => 'Owner',
			'workspace.roleMember' => 'Member',
			'workspace.roleGuest' => 'Guest',
			'workspace.removeMemberTitle' => ({required Object name}) => 'Remove workspace member ${name}',
			'workspace.removeMemberDesc' => 'Removing ends their workspace access; unfinished tasks or owned projects will make the server return a conflict list and cancel the removal',
			'workspace.removeMemberConfirm' => 'Remove',
			'workspace.changeRoleTitle' => ({required Object name}) => 'Change workspace role of ${name}',
			'workspace.transferTitle' => ({required Object name}) => 'Transfer primary Owner to ${name}',
			'workspace.transferDesc' => 'After the transfer you become a regular Workspace Member; they gain full governance',
			'workspace.transferConfirm' => 'Transfer',
			'workspace.governanceTitle' => 'Workspace governance',
			'workspace.brandingEntry' => 'Branding (name / logo / primary color)',
			'workspace.archiveEntry' => 'Archive workspace',
			'workspace.restoreEntry' => 'Restore workspace',
			'workspace.archiveTitle' => 'Archive workspace',
			'workspace.archiveDesc' => 'Archiving makes it read-only for everyone (writes rejected by the server); restore anytime',
			'workspace.archiveConfirm' => 'Archive',
			'workspace.restoreTitle' => 'Restore workspace',
			'workspace.restoreDesc' => 'Restoring re-enables read and write',
			'workspace.restoreConfirm' => 'Restore',
			'workspace.archivedBanner' => 'Workspace archived: content is viewable, writes are disabled; the Owner can restore it on the Members page',
			'workspace.brandingTitle' => 'Workspace branding',
			'workspace.brandingNameLabel' => 'Brand name',
			'workspace.brandingLogoLabel' => 'Logo URL',
			'workspace.brandingLogoHint' => 'https://… (workspace logo image URL)',
			'workspace.brandingColorLabel' => 'Primary color',
			'workspace.brandingColorHint' => '#2474E5',
			'workspace.brandingColorHelper' => 'Only #RRGGBB / #AARRGGBB; invalid values fall back to the default theme color',
			'workspace.brandingColorInvalid' => 'Invalid color format; only #RRGGBB / #AARRGGBB is supported',
			'workspace.brandingSaved' => 'Branding saved',
			'workspace.brandingPreview' => 'Primary color preview',
			'workspace.brandingPreviewApplied' => 'This primary color applies inside the workspace',
			'workspace.brandingPreviewFallback' => 'Not set or invalid; using the default theme color',
			'workspace.projectCreateEntry' => 'New project',
			'workspace.projectCreateTitle' => 'Create Project',
			'workspace.projectNameLabel' => 'Project name',
			'workspace.projectNameHint' => 'e.g. Website revamp',
			'workspace.projectNameRequired' => 'Project name is required',
			'workspace.projectDescLabel' => 'Description (optional)',
			'workspace.projectDescHint' => 'What does this project deliver?',
			'workspace.projectSubmit' => 'Create',
			'workspace.projectCreateSuccess' => 'Project created',
			'workspace.projectDetailTitle' => 'Project Detail',
			'workspace.projectOwnerLabel' => 'Owner',
			'workspace.projectStatusLabel' => 'Status',
			'workspace.projectStatusActive' => 'Active',
			'workspace.projectStatusDone' => 'Done',
			'workspace.projectMarkDone' => 'Mark as done',
			'workspace.projectReopen' => 'Reopen project',
			'workspace.projectStatusChanged' => 'Project status updated',
			'workspace.projectTasksSection' => 'Tasks',
			'workspace.taskNewEntry' => 'New task',
			'workspace.taskFormCreateTitle' => 'New Task',
			'workspace.taskFormEditTitle' => 'Edit Task',
			'workspace.taskTitleLabel' => 'Task title',
			'workspace.taskTitleRequired' => 'Task title is required',
			'workspace.taskAssigneeLabel' => 'Assignee (Workspace Member)',
			'workspace.taskAssigneeNone' => 'Unassigned',
			'workspace.taskAssigneeRefresh' => 'Refresh assignee candidates',
			'workspace.taskSubmitCreate' => 'Create task',
			'workspace.taskSubmitSave' => 'Save',
			'workspace.taskCreatedToast' => 'Task created',
			'workspace.taskExistingToast' => 'A task with the same title already exists; reusing it',
			'workspace.taskUpdatedToast' => 'Task saved',
			'workspace.taskFilterAll' => 'All',
			'workspace.taskStatusTodo' => 'To do',
			'workspace.taskStatusDoing' => 'Doing',
			'workspace.taskStatusReview' => 'Review',
			'workspace.taskStatusDone' => 'Done',
			'workspace.taskAdvanceTo' => ({required Object status}) => 'Advance to "${status}"',
			'workspace.taskFallbackMenuTitle' => ({required Object title}) => 'Move ${title} back to…',
			'workspace.taskStatusMovedToast' => ({required Object status}) => 'Moved to "${status}"',
			'workspace.taskEmptyTitle' => 'No tasks yet',
			'workspace.taskEmptySubtitle' => 'Track execution in four states: To do → Doing → Review → Done',
			'workspace.projectsLoadMore' => 'Load more',
			'workspace.projectW2SectionTitle' => 'Project Collaboration',
			'workspace.projectMembersEntry' => 'People',
			'workspace.projectMilestonesEntry' => 'Milestones',
			'workspace.projectChannelsEntry' => 'Channels',
			'workspace.projectInsightsEntry' => 'Aggregations',
			'workspace.projectNoPermission' => 'No permission: only project members, the project owner, or workspace owners can view this',
			'workspace.projectGuestReadonly' => 'Guests have read-only access to projects',
			'workspace.projectLoadMore' => 'Load more',
			'workspace.projectMembersTitle' => 'Project Members',
			'workspace.projectMemberEmptyTitle' => 'No project members yet',
			'workspace.projectMemberEmptySubtitle' => 'The project owner can invite registered users to this project',
			'workspace.projectMemberInviteTitle' => 'Invite Project Member',
			'workspace.projectMemberInviteFieldHint' => 'Registered user ID to invite',
			'workspace.projectMemberInviteInvalidUid' => 'Enter a valid user ID',
			'workspace.projectMemberInviteSubmit' => 'Invite',
			'workspace.projectMemberInviteSuccess' => 'Added to project members',
			'workspace.projectMemberInviteExisting' => 'Already a project member',
			'workspace.projectMemberRemoveConfirmTitle' => ({required Object name}) => 'Remove project member ${name}',
			'workspace.projectMemberRemoveConfirmDesc' => 'After removal the user loses access to this project (they can be invited again)',
			'workspace.projectMemberRemoveSubmit' => 'Remove',
			'workspace.projectMemberRemovedToast' => 'Removed',
			'workspace.projectMemberAlreadyRemovedToast' => 'Already removed from project members',
			'workspace.projectMemberTransferTitle' => ({required Object name}) => 'Transfer project ownership to ${name}',
			'workspace.projectMemberTransferDesc' => 'The target gains full management rights over this project',
			'workspace.projectMemberTransferConfirm' => 'Confirm Transfer',
			'workspace.projectMemberTransferDoneToast' => 'Project ownership transferred',
			'workspace.projectMilestonesTitle' => 'Milestones',
			'workspace.projectMilestoneEmptyTitle' => 'No milestones yet',
			'workspace.projectMilestoneEmptySubtitle' => 'Mark key checkpoints (planned → reached, one-way)',
			'workspace.projectMilestoneCreateTitle' => 'New Milestone',
			'workspace.projectMilestoneNameLabel' => 'Name',
			'workspace.projectMilestoneNameRequired' => 'Milestone name is required',
			'workspace.projectMilestoneDueDateLabel' => 'Due date (YYYY-MM-DD, optional)',
			'workspace.projectMilestoneDueDateInvalid' => 'Date must be YYYY-MM-DD',
			'workspace.projectMilestoneCreateSubmit' => 'Create',
			'workspace.projectMilestoneCreatedToast' => 'Milestone created',
			'workspace.projectMilestoneFilterAll' => 'All',
			'workspace.projectMilestoneFilterPlanned' => 'Planned',
			'workspace.projectMilestoneFilterReached' => 'Reached',
			'workspace.projectMilestoneReach' => 'Mark reached',
			'workspace.projectMilestoneReachedToast' => 'Milestone reached',
			'workspace.projectMilestoneAlreadyReachedToast' => 'Milestone already reached',
			'workspace.projectMilestoneReachedHint' => 'Reached (cannot be rolled back)',
			'workspace.projectMilestoneDueLabel' => 'Due',
			'workspace.projectChannelsTitle' => 'Project Channels',
			'workspace.projectChannelEmptyTitle' => 'No linked channels yet',
			'workspace.projectChannelEmptySubtitle' => 'Link workspace channels to aggregate their pinned content and latest posts',
			'workspace.projectChannelLinkTitle' => 'Choose a channel to link',
			'workspace.projectChannelNoCandidate' => 'No candidate channels available',
			'workspace.projectChannelLinkedToast' => 'Channel linked',
			'workspace.projectChannelLinkExistingToast' => 'Channel already linked',
			'workspace.projectChannelUnlinkTitle' => ({required Object name}) => 'Unlink ${name}',
			'workspace.projectChannelUnlinkDesc' => 'The channel\'s content will no longer be aggregated into this project',
			'workspace.projectChannelUnlinkSubmit' => 'Unlink',
			'workspace.projectChannelUnlinkedToast' => 'Unlinked',
			'workspace.projectInsightsTabPinned' => 'Pinned',
			'workspace.projectInsightsTabResources' => 'Resources',
			'workspace.projectInsightsTabActivity' => 'Activity',
			'workspace.projectInsightsTabPosts' => 'Posts',
			'workspace.projectInsightsPinnedEmpty' => 'No pinned content in linked channels',
			'workspace.projectInsightsResourcesEmpty' => 'No resource links for this project',
			'workspace.projectInsightsActivityEmpty' => 'No activity yet',
			'workspace.projectInsightsPostsEmpty' => 'No posts in linked channels',
			'workspace.projectInsightsPostAuthor' => ({required Object name}) => 'Posted by ${name}',
			'workspace.advancedFeatures' => 'Advanced features',
			'workspace.assistantEntry' => 'AI assistant',
			'workspace.comingSoon' => 'Coming soon',
			'workspace.createOrJoinEnterprise' => 'Create or join an organization',
			'workspace.featureComingSoon' => 'Feature in development',
			'workspace.filterDm' => 'Direct messages',
			'workspace.filterEdit' => 'Edit',
			'workspace.filterEmptyTitle' => 'No matching conversations',
			'workspace.filterExternalChat' => 'External chats',
			'workspace.filterFlagged' => 'Flagged',
			'workspace.filterInternalChat' => 'Internal chats',
			'workspace.filterMentions' => 'Mentions',
			'workspace.filterUnread' => 'Unread',
			'workspace.filterUnreadEmptyTitle' => 'No unread conversations',
			'workspace.myCard' => 'My card',
			'workspace.orgUnverified' => 'Unverified',
			'workspace.recordFaceChat' => 'Log face-to-face chat',
			'workspace.smartSummary' => 'Smart summary',
			'workspace.tabSchedule' => 'Schedule',
			'workspace.tabTodo' => 'To-do',
			'workspace.takeABreak' => 'Take a break',
			'workspace.todoEmptyTitle' => 'No to-dos',
			'workspace.contentProtectedPending' => 'Content temporarily hidden, waiting for re-authorization',
			'workspace.contentProtectedRetry' => 'Verify again',
			'workspace.contentRevoked' => 'You no longer have access to this workspace content',
			_ => null,
		};
	}
}
