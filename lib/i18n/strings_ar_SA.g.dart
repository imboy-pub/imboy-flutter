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
class TranslationsArSa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsArSa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.arSa,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar-SA>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsArSa _root = this; // ignore: unused_field

	@override 
	TranslationsArSa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsArSa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$account$ar_SA account = _Translations$account$ar_SA._(_root);
	@override late final _Translations$agent$ar_SA agent = _Translations$agent$ar_SA._(_root);
	@override late final _Translations$agentTask$ar_SA agentTask = _Translations$agentTask$ar_SA._(_root);
	@override late final _Translations$appeal$ar_SA appeal = _Translations$appeal$ar_SA._(_root);
	@override late final _Translations$attachmentManager$ar_SA attachmentManager = _Translations$attachmentManager$ar_SA._(_root);
	@override late final _Translations$billing$ar_SA billing = _Translations$billing$ar_SA._(_root);
	@override late final _Translations$channel$ar_SA channel = _Translations$channel$ar_SA._(_root);
	@override late final _Translations$chat$ar_SA chat = _Translations$chat$ar_SA._(_root);
	@override late final _Translations$common$ar_SA common = _Translations$common$ar_SA._(_root);
	@override late final _Translations$complaint$ar_SA complaint = _Translations$complaint$ar_SA._(_root);
	@override late final _Translations$complaintReason$ar_SA complaintReason = _Translations$complaintReason$ar_SA._(_root);
	@override late final _Translations$contact$ar_SA contact = _Translations$contact$ar_SA._(_root);
	@override late final _Translations$customerService$ar_SA customerService = _Translations$customerService$ar_SA._(_root);
	@override late final _Translations$discovery$ar_SA discovery = _Translations$discovery$ar_SA._(_root);
	@override late final _Translations$enterpriseAnnouncements$ar_SA enterpriseAnnouncements = _Translations$enterpriseAnnouncements$ar_SA._(_root);
	@override late final _Translations$enterpriseApp$ar_SA enterpriseApp = _Translations$enterpriseApp$ar_SA._(_root);
	@override late final _Translations$enterpriseOa$ar_SA enterpriseOa = _Translations$enterpriseOa$ar_SA._(_root);
	@override late final _Translations$error$ar_SA error = _Translations$error$ar_SA._(_root);
	@override late final _Translations$group$ar_SA group = _Translations$group$ar_SA._(_root);
	@override late final _Translations$groupCategory$ar_SA groupCategory = _Translations$groupCategory$ar_SA._(_root);
	@override late final _Translations$groupDiscovery$ar_SA groupDiscovery = _Translations$groupDiscovery$ar_SA._(_root);
	@override late final _Translations$groupList$ar_SA groupList = _Translations$groupList$ar_SA._(_root);
	@override late final _Translations$groupSchedule$ar_SA groupSchedule = _Translations$groupSchedule$ar_SA._(_root);
	@override late final _Translations$groupTag$ar_SA groupTag = _Translations$groupTag$ar_SA._(_root);
	@override late final _Translations$groupTask$ar_SA groupTask = _Translations$groupTask$ar_SA._(_root);
	@override late final _Translations$groupVote$ar_SA groupVote = _Translations$groupVote$ar_SA._(_root);
	@override late final _Translations$main$ar_SA main = _Translations$main$ar_SA._(_root);
	@override late final _Translations$mention$ar_SA mention = _Translations$mention$ar_SA._(_root);
	@override late final _Translations$momentFriendPicker$ar_SA momentFriendPicker = _Translations$momentFriendPicker$ar_SA._(_root);
	@override late final _Translations$momentNotify$ar_SA momentNotify = _Translations$momentNotify$ar_SA._(_root);
	@override late final _Translations$organization$ar_SA organization = _Translations$organization$ar_SA._(_root);
	@override late final _Translations$passport$ar_SA passport = _Translations$passport$ar_SA._(_root);
	@override late final _Translations$splash$ar_SA splash = _Translations$splash$ar_SA._(_root);
	@override late final _Translations$talkRecord$ar_SA talkRecord = _Translations$talkRecord$ar_SA._(_root);
	@override late final _Translations$welcome$ar_SA welcome = _Translations$welcome$ar_SA._(_root);
	@override late final _Translations$workspace$ar_SA workspace = _Translations$workspace$ar_SA._(_root);
}

// Path: account
class _Translations$account$ar_SA extends Translations$account$zh_CN {
	_Translations$account$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get account => 'حساب';
	@override String get accountSecurity => 'أمان الحساب';
	@override String get avatar => 'الصورة الرمزية';
	@override String get accountSecurityEnhance => 'تحسين أمان الحساب';
	@override String get bindMobile => 'ربط رقم الهاتف المحمول';
	@override String get bindMobileFor => 'يستخدم لتسجيل الدخول واستعادة كلمة المرور واستلام الإشعارات المهمة';
	@override String get linkEmail => 'ربط عنوان البريد الإلكتروني';
	@override String get linkEmailFor => 'يستخدم لتسجيل الدخول والتحقق من الهوية واستلام الفواتير';
	@override String get codeSentToEmail => 'تم إرسال رمز التحقق إلى البريد الإلكتروني';
	@override String get codeSentToMobile => 'تم إرسال رمز التحقق إلى الهاتف';
	@override String get currentDevice => 'الجهاز الحالي';
	@override String get deviceAvailableSpace => 'المساحة المتوفرة في الجهاز';
	@override String get deviceList => 'قائمة الأجهزة';
	@override String get deviceName => 'اسم الجهاز';
	@override String get deviceType => 'نوع الجهاز';
	@override String get deviceUsedSpace => 'المساحة المستخدمة في الجهاز';
	@override String get email => 'البريد الإلكتروني';
	@override String get forgotPassword => 'هل نسيت كلمة المرور؟';
	@override String get gender => 'الجنس';
	@override String get groupQrcode => 'رمز QR للدردشة الجماعية';
	@override String get hintLoginAccount => 'حساب/بريد إلكتروني';
	@override String get logOut => 'تسجيل الخروج';
	@override String get areYouSureLogOut => 'هل أنت متأكد من أنك تريد تسجيل الخروج؟';
	@override String get login => 'تسجيل الدخول';
	@override String get loginDeviceManagement => 'إدارة أجهزة تسجيل الدخول';
	@override String get loginEmail => 'البريد الإلكتروني لتسجيل الدخول';
	@override String get logoutAccount => 'إلغاء الحساب';
	@override String get mobile => 'هاتف محمول';
	@override String get mobileQuickLogin => 'تسجيل الدخول بنقرة واحدة';
	@override String get myAccount => 'حسابي';
	@override String get myQrcode => 'رمز QR الخاص بي';
	@override String get newPassword => 'كلمة مرور جديدة';
	@override String get newlyRegisteredPeople => 'أشخاص جدد مسجلون';
	@override String get nickname => 'اللقب';
	@override String get nicknameHint => 'يرجى إدخال اللقب';
	@override String get password => 'كلمة المرور';
	@override String get recoverPassword => 'استعادة كلمة المرور';
	@override String get birthday => 'تاريخ الميلاد';
	@override String get region => 'المنطقة';
	@override String get retypePassword => 'إدخال كلمة المرور مرة أخرى';
	@override String get scanQrCode => 'مسح رمز QR';
	@override String get setNickname => 'تعيين اللقب';
	@override String get signature => 'التوقيع الشخصي';
	@override String get signup => 'التسجيل';
	@override String get sourceQrcode => 'إضافة عبر المسح الضوئي';
	@override String get changeEmail => 'تعديل البريد الإلكتروني';
	@override String get bindEmail => 'ربط البريد الإلكتروني';
	@override String get currentEmail => 'البريد الإلكتروني الحالي';
	@override String get setPassword => 'تعيين كلمة المرور';
	@override String get setLoginPassword => 'تعيين كلمة مرور تسجيل الدخول';
	@override String get enhanceAccountSecurity => 'تحسين أمان الحساب';
	@override String get passwordLengthRequirement => 'كلمة المرور طولها 4-32 حرفاً';
	@override String passwordMinLength({required Object min}) => 'كلمة المرور تحتاج على الأقل ${min} حرف';
	@override String get pleaseEnterPassword => 'يرجى إدخال كلمة المرور';
	@override String get changeMobile => 'تغيير رقم الهاتف';
	@override String get currentMobile => 'رقم الهاتف الحالي';
	@override String get newMobile => 'رقم الهاتف الجديد';
	@override String get enterMobileHint => 'يرجى إدخال رقم الهاتف';
	@override String get privacyLogoutAccount => 'إلغاء الحساب';
	@override String get wallet => 'محفظة';
	@override String get changeLoginPassword => 'تعديل كلمة مرور تسجيل الدخول';
	@override String get otherDevice => 'أجهزة أخرى';
	@override String get loginPassword => 'كلمة مرور تسجيل الدخول';
	@override String get loginPasswordDesc => 'تستخدم لتسجيل الدخول إلى حساب IMBoy';
	@override String get oldPassword => 'كلمة المرور القديمة';
	@override String get enterOldPassword => 'يرجى إدخال كلمة المرور القديمة';
	@override String get enterNewPassword => 'يرجى إدخال كلمة المرور الجديدة';
	@override String get enterNewPasswordAgain => 'يرجى إدخال كلمة المرور الجديدة مرة أخرى';
	@override String get myQRCode => 'رمز QR الخاص بي';
	@override String get profile => 'الملف الشخصي';
	@override String get setGender => 'تعيين الجنس';
	@override String get setBirthday => 'تعيين تاريخ الميلاد';
	@override String get nicknameRules => '• طول اللقب 2-24 حرف • لا يمكن أن يحتوي على مسافات أو رموز تعبيرية فقط • لا يمكن أن يحتوي على كلمات حساسة • بعد التعديل، سيتم عرضه في جميع الدردشات';
	@override String get refreshDeviceKey => 'تحديث مفتاح الجهاز';
	@override String get refreshDeviceKeyHint => 'إذا لم تُفكّ الرسائل، حدّث المفتاح بهذا الزر';
	@override String get refreshingDeviceKey => 'جارٍ تحديث مفتاح الجهاز...';
	@override String get deviceKeyRefreshed => 'تم تحديث مفتاح الجهاز';
	@override String get rechargeTitle => 'شحن';
	@override String get rechargeAmountHint => 'أدخل مبلغ الشحن (يوان)، 0.01–10000';
	@override String get rechargeAmountExample => 'مثال: 100';
	@override String get e2eeDeviceIdLabel => 'معرّف الجهاز';
	@override String get webQRLoginTitle => 'تسجيل الدخول برمز QR';
	@override String get webQRLoginHint => 'امسح رمز QR بتطبيق ImBoy على هاتفك';
	@override String get webSwitchToPassword => 'الدخول بكلمة المرور';
	@override String get webPasswordLoginTitle => 'دخول بالحساب';
	@override String get webAccountHint => 'أدخل الحساب/الهاتف/البريد';
	@override String get webPasswordHint => 'أدخل كلمة المرور';
	@override String get pleaseRelogin => 'سجّل الدخول مجدداً';
	@override String get otherLoginMethods => 'طرق تسجيل دخول أخرى';
	@override String logoutPendingBanner({required Object date}) => 'تم إرسال طلب إلغاء الحساب، ويُتوقع اكتماله في ${date}';
	@override String get logoutPendingHeader => 'حالة طلب إلغاء الحساب';
	@override String get logoutCancelRequest => 'سحب طلب إلغاء الحساب';
	@override String get logoutCancelledNote => 'تم سحب طلب إلغاء الحساب';
	@override String get logoutRetainedHeader => 'ملاحظة الاحتفاظ بالبيانات';
	@override String get logoutRetainedNote => 'بعد اكتمال الحذف: تُحفظ سجلات التدقيق والسجلات المالية وفقاً للقانون ويُجرى إخفاء هويتها؛ وستُنقل المجموعات/مساحات العمل/القنوات التي تملكها بالأولوية إلى عضو خلف';
	@override String get payCancelled => 'تم إلغاء الدفع';
	@override String get payMethodTitle => 'اختيار طريقة الدفع';
	@override String get payMethodWallet => 'رصيد المحفظة';
	@override String get payMethodMock => 'دفع محاكى (بيئة التطوير)';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodComingSoon => 'ستُتاح طريقة الدفع هذه قريباً، ترقّبها';
	@override late final _Translations$account$alipaySim$ar_SA alipaySim = _Translations$account$alipaySim$ar_SA._(_root);
	@override String get bindAlipay => 'ربط Alipay';
	@override String get unbindAlipay => 'إلغاء الربط';
	@override String get confirmUnbindAlipay => 'تأكيد إلغاء الربط';
	@override String get loginHistoryTitle => 'سجل تسجيل الدخول';
	@override String loginHistorySelected({required Object account}) => 'الحساب المحدد: ${account}';
	@override String get loginHistoryChooseToClear => 'اختر حسابًا محفوظًا قبل مسح بياناته';
	@override String get loginHistoryClear => 'مسح بيانات الحساب المحدد على هذا الجهاز';
	@override String get loginHistoryClearTitle => 'مسح بيانات هذا الحساب على الجهاز؟';
	@override String get loginHistoryClearConfirm => 'تأكيد المسح';
	@override String loginHistoryClearBody({required Object account}) => 'هل تريد مسح جميع البيانات المحلية للحساب «${account}» على هذا الجهاز؟ ستحتاج إلى تسجيل الدخول مجددًا بعد المسح. لن يُحذف الحساب وبياناته على الخادم.';
	@override String get loginHistoryClearFailed => 'لم يكتمل المسح';
	@override String get loginHistoryIdentityUnavailable => 'سجّل الدخول إلى هذا الحساب مرة واحدة، ثم سجّل الخروج وأعد المحاولة. لا يمكن تحديد الحساب بشكل موثوق من هذا السجل القديم، لذا لم تُمسح أي بيانات.';
	@override String get loginHistoryCleanupBusy => 'سجّل الخروج من الحساب الحالي وانتظر انتهاء أي عملية تسجيل دخول أو مسح، ثم أعد المحاولة.';
	@override String get loginHistorySharedData => 'يشترك هذا الحساب في البيانات المحلية مع بيئة تسجيل دخول أخرى، ولا يمكن حاليًا مسح بياناته بشكل منفصل.';
	@override String get loginHistoryOwnershipUnavailable => 'يحتوي هذا الجهاز على بيانات مشتركة قديمة لا يمكن تحديد الحساب الذي تخصه. لم تُمسح أي بيانات. لتجنب التأثير على الحسابات الأخرى، عالج البيانات القديمة أولًا ثم أعد المحاولة.';
	@override String get switchAccount => 'تبديل الحساب';
}

// Path: agent
class _Translations$agent$ar_SA extends Translations$agent$zh_CN {
	_Translations$agent$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get plazaTitle => 'مساعدو الذكاء الاصطناعي';
	@override String get transparencyBanner => 'جميع الأعضاء هنا مساعدو ذكاء اصطناعي، وهويتهم موضحة بوضوح. في المحادثات المشفّرة لا يوجد سوى أشخاص حقيقيين.';
	@override String get searchHint => 'البحث عن مساعد';
	@override String get emptyTitle => 'لا يوجد مساعدون حاليًا. عد لاحقًا.';
	@override String get searchEmpty => 'لا يوجد مساعدون مطابقون';
	@override String get sendMessage => 'مراسلة';
	@override String get badgeAi => 'ذكاء اصطناعي';
	@override String get badgeOfficial => 'رسمي';
	@override String get badgeAiA11y => 'مساعد ذكاء اصطناعي';
	@override String get badgeOfficialA11y => 'حساب رسمي';
	@override String get legacyBotMigrated => 'تمت ترقية مدخل الروبوت هذا. انتقل إلى ساحة مساعدي الذكاء الاصطناعي للتحدث مع المساعد.';
	@override String get legacyBotGoPlaza => 'الذهاب إلى ساحة المساعدين';
}

// Path: agentTask
class _Translations$agentTask$ar_SA extends Translations$agentTask$zh_CN {
	_Translations$agentTask$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'مهمة الذكاء الاصطناعي';
	@override String get working => 'جارٍ التنفيذ';
	@override String get submitted => 'مُرسَلة';
	@override String get progress => 'قيد التنفيذ';
	@override String get completed => 'مكتملة';
	@override String get failed => 'فشل التنفيذ';
	@override String get cancelled => 'ملغاة';
	@override String get awaitingApproval => 'بانتظار الموافقة';
	@override String get approve => 'موافقة';
	@override String get reject => 'رفض';
}

// Path: appeal
class _Translations$appeal$ar_SA extends Translations$appeal$zh_CN {
	_Translations$appeal$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'الإجراءات والاستئناف';
	@override String get actionsSection => 'إجراءات ضدّي';
	@override String get actionsEmpty => 'لا توجد إجراءات';
	@override String get appealsSection => 'استئنافاتي';
	@override String get appealsEmpty => 'لا توجد استئنافات';
	@override String get dialogTitle => 'تقديم استئناف';
	@override String get reasonPlaceholder => 'اذكر السبب (مطلوب)';
	@override String get submit => 'إرسال';
	@override String get submitFailed => 'فشل الإرسال';
	@override String get appealedTag => 'مستأنف';
	@override String get appealableTag => 'قابل للاستئناف';
	@override String get actionWarning => 'تحذير';
	@override String get actionGroupMute => 'كتم في المجموعة';
	@override String get actionGroupKick => 'طرد من المجموعة';
	@override String get actionReject => 'رفض المحتوى';
	@override String get actionAccountRestrict => 'تقييد الحساب';
	@override String get actionContentRemoval => 'إزالة المحتوى';
	@override String get statusPending => 'قيد المراجعة';
	@override String get statusAccepted => 'تم الإلغاء';
	@override String get statusRejected => 'تم التأكيد';
	@override String get allClearTitle => 'كل شيء على ما يرام';
	@override String get allClearSubtitle => 'لا توجد إجراءات ضدك، ولا حاجة لتقديم اعتراض.';
}

// Path: attachmentManager
class _Translations$attachmentManager$ar_SA extends Translations$attachmentManager$zh_CN {
	_Translations$attachmentManager$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get allChannels => 'جميع القنوات';
	@override String get allGroups => 'جميع المجموعات';
	@override String get allPeople => 'جميع الرافعين';
	@override String get cacheAction => 'مسح الذاكرة المؤقتة';
	@override String get cacheConfirmBody => 'سيتم مسح التخزين المؤقت للتنزيلات والمعاينات. لن تُحذف سجلّات المحادثات أو مفاتيح التشفير أو مرفقات المؤسسة في السحابة. ستحتاج بعض المحتويات إلى التنزيل مرة أخرى عند عرضها لاحقًا.';
	@override String get cacheConfirmTitle => 'مسح الذاكرة المؤقتة؟';
	@override String get cacheFailed => 'فشل مسح الذاكرة المؤقتة. حاول مجددًا لاحقًا';
	@override String get centerHint => 'يبحث في مرفقات المجموعات والقنوات وسجلّات اللقاءات المباشرة في مساحة العمل الحالية التي يُسمح لك بعرضها.';
	@override String get clearFilters => 'مسح عوامل التصفية';
	@override String get clearFiltersAction => 'مسح عوامل التصفية';
	@override String get dateRange => 'النطاق الزمني';
	@override String get emptyHint => 'جرّب تغيير الكلمات المفتاحية أو شروط التصفية';
	@override String get emptyLocal => 'لا توجد مرفقات يمكن عرضها على هذا الجهاز';
	@override String get emptySearch => 'لم يتم العثور على مرفقات مطابقة';
	@override String get enterpriseBoundary => 'المرفقات الموسومة بـ«استبقاء المؤسسة» تحتفظ بها سحابة المؤسسة ولا تُحذف عند مسح ذاكرة الجهاز أو سجل المحادثات؛ وتظل صلاحية العرض وفق صلاحيات المجموعة أو القناة أو سجل اللقاء المباشر المصدر.';
	@override String get enterpriseHint => 'اختر مجموعة في مساحة العمل الحالية لعرض ملفات السحابة.';
	@override String get enterpriseRetained => 'استبقاء المؤسسة';
	@override String get enterpriseTitle => 'مرفقات المؤسسة';
	@override String get enterpriseUnmanaged => 'غير مشمول بالاستبقاء';
	@override String get governanceAction => 'حوكمة المرفقات';
	@override String get governanceExtendAction => 'تمديد الاستبقاء';
	@override String get governanceExtendUntil => 'تمديد الاستبقاء حتى';
	@override String get governanceHoldAction => 'تعيين حجز قانوني';
	@override String get governanceHoldReason => 'سبب الحجز (200 حرفًا كحد أقصى)';
	@override String get governancePhysicalPending => 'اعتماد التنظيف لا يعني أن الملف حُذف فعلًا؛ والتقدم الفعلي تُظهره حالة التنظيف.';
	@override String get governancePurgeAction => 'اعتماد التنظيف';
	@override String get governancePurgeApproved => 'تم اعتماد التنظيف';
	@override String get governancePurgeConfirm => 'اعتماد تنظيف هذا المرفق؟ لا يمكن التراجع عن حالة الحوكمة بعد الاعتماد؛ ولن يبدأ التنظيف إلا بعد استيفاء جميع شروط حماية المراجع والرفع والمعالجة.';
	@override String get governanceRefreshConflict => 'تغيّر إصدار السجل. حدّث وتحقق ثم أعد الإرسال.';
	@override String get governanceReleaseHoldAction => 'رفع الحجز القانوني';
	@override String get groupSource => 'مرفقات المجموعات';
	@override String get loadFailed => 'فشل تحميل المرفقات. أعد المحاولة';
	@override String get loadMore => 'تحميل المزيد';
	@override String get localOnly => 'فهرس الرسائل على الجهاز';
	@override String get moreFailed => 'تعذّر تحميل المزيد. حاول مجددًا لاحقًا.';
	@override String get openSource => 'عرض الرسالة المصدر';
	@override String get organizationCenterHint => 'يبحث في مرفقات المؤسسة التي يُسمح لك بعرضها، بما فيها سجلّات اللقاءات المباشرة غير المصنّفة في مساحة عمل.';
	@override String get personSearch => 'اسم الرافع أو حسابه أو رقمه';
	@override String get personalBoundary => 'الظهور على هذا الجهاز لا يعني وجود نسخة سحابية. مسح الذاكرة المؤقتة يحتفظ بفهرس الرسائل؛ وبعد حذف سجل المحادثات لا يُستعاد شيء تلقائيًا. المحتوى المشفّر يظل يتطلب مفاتيح متاحة.';
	@override String get personalHint => 'يبحث في المرفقات وفق سجل المحادثات على الجهاز. انقر على ملف للعودة إلى الرسالة المصدر.';
	@override String get personalTitle => 'مرفقات الجهاز';
	@override String resultCount({required Object count}) => 'إجمالي المرفقات ${count}';
	@override String get retryAction => 'إعادة المحاولة';
	@override String get searchGroupsHint => 'البحث عن مجموعات';
	@override String get searchHint => 'البحث باسم المرفق';
	@override String get selectChannelTitle => 'اختيار قناة';
	@override String get selectGroupTitle => 'اختيار مجموعة';
	@override String get sourceAll => 'جميع المصادر';
	@override String get sourceChannels => 'القنوات';
	@override String get sourceGroups => 'المجموعات';
	@override String get sourceTalkRecords => 'سجلّات اللقاءات المباشرة';
	@override String get storageHint => 'تُدار هنا مساحة الجهاز؛ وللبحث عن المرفقات وعرضها استخدم مرفقات الجهاز.';
	@override String get talkRecordSourceHint => 'اعرض سجلّات اللقاءات المباشرة؛ ويظل التشغيل والتصدير وفق صلاحيات السجل.';
	@override String get title => 'المرفقات';
	@override String get unavailableSource => 'لم تعد المحادثة المصدر موجودة، فلا يمكن فتح المرفق بأمان';
}

// Path: billing
class _Translations$billing$ar_SA extends Translations$billing$zh_CN {
	_Translations$billing$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'الاشتراكات';
	@override String get planPeriodMonthly => 'شهري';
	@override String get planPeriodYearly => 'سنوي';
	@override String get subscribe => 'اشترك الآن';
	@override String get currentPlan => 'الخطة الحالية';
	@override String get noPlans => 'لا توجد خطط متاحة بعد. قريبًا';
	@override String get loadFailed => 'فشل التحميل. اسحب للأسفل للمحاولة مجددًا';
	@override String get retry => 'إعادة المحاولة';
	@override String get paySuccess => 'تم الاشتراك بنجاح';
	@override String get payFailed => 'فشل الدفع';
	@override String get payCancelled => 'تم إلغاء الدفع';
	@override String get payMethodTitle => 'اختر طريقة الدفع';
	@override String get payMethodMock => 'دفع تجريبي (للتطوير فقط)';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodComingSoon => 'طريقة الدفع هذه قريبًا';
	@override String get quotaUnlimited => 'غير محدود';
}

// Path: channel
class _Translations$channel$ar_SA extends Translations$channel$zh_CN {
	_Translations$channel$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get composeLeaveImagesLost => 'لن يتم حفظ الصور المحددة. هل تريد المغادرة؟';
	@override String get title => 'القنوات';
	@override String get loading => 'جاري التحميل...';
	@override String get subscribed => 'مشترك';
	@override String get managed => 'مُدار';
	@override String get writeArticle => 'كتابة منشور';
	@override String get discover => 'استكشف';
	@override String get create => 'إنشاء قناة';
	@override String get creationRecoveryUnavailable => 'نتيجة الإنشاء غير معروفة، يرجى المحاولة لاحقاً';
	@override String get searchHint => 'البحث بالاسم أو المعرف';
	@override String get noResults => 'لم يتم العثور على قنوات';
	@override String get noRecommendedChannels => 'لا توجد قنوات موصى بها تحقق مرة أخرى لاحقاً';
	@override String get noSubscribedChannels => 'لا توجد اشتراكات اكتشف المزيد من القنوات';
	@override String get noManagedChannels => 'لا توجد قنوات مُدارة أنشئ قناة للبدء';
	@override String get subscribers => 'مشتركين';
	@override String get subscribe => 'اشتراك';
	@override String get subscribeSuccess => 'تم الاشتراك بنجاح';
	@override String get subscribeFailed => 'فشل الاشتراك';
	@override String get unsubscribe => 'إلغاء الاشتراك';
	@override String get unsubscribeConfirm => 'إلغاء الاشتراك';
	@override String get unsubscribeConfirmDesc => 'هل تريد إلغاء الاشتراك؟ لن تستلم الرسائل.';
	@override String get share => 'مشاركة';
	@override String get shareNotImplemented => 'ميزة المشاركة قريباً';
	@override String get nameLabel => 'اسم القناة';
	@override String get nameHint => 'أدخل اسم القناة';
	@override String get nameRequired => 'اسم القناة مطلوب';
	@override String get nameTooLong => 'لا يمكن أن يتجاوز 50 حرفاً';
	@override String get descriptionLabel => 'الوصف';
	@override String get descriptionHint => 'وصف قناتك (اختياري)';
	@override String get customIdLabel => 'معرف مخصص (اختياري)';
	@override String get customIdHint => 'مثال: my_channel';
	@override String get customIdHelper => 'يتيح البحث بالمعرف';
	@override String get customIdInvalid => 'فقط أحرف وأرقام وشرطات سفلية';
	@override String get customIdLength => 'يجب أن يكون 4-30 حرفاً';
	@override String get typePublic => 'عام';
	@override String get typePrivate => 'خاص';
	@override String get typePublicDesc => 'يمكن لأي شخص العثور والاشتراك';
	@override String get typePrivateDesc => 'متاح فقط عبر رابط الدعوة';
	@override String get createTips => 'بعد الإنشاء يمكنك إرسال رسائل للمشتركين. فقط المسؤولون يمكنهم النشر.';
	@override String get today => 'اليوم';
	@override String get yesterday => 'أمس';
	@override String get daysAgo => 'أيام مضت';
	@override String get messages => 'الرسائل';
	@override String get views => 'المشاهدات';
	@override String get editChannel => 'تعديل القناة';
	@override String get editChannelNotImplemented => 'تعديل القناة قريباً';
	@override String get manageAdmins => 'إدارة المشرفين';
	@override String get manageAdminsNotImplemented => 'إدارة المشرفين قريباً';
	@override String get manageSubscribers => 'إدارة المشتركين';
	@override String get manageSubscribersNotImplemented => 'إدارة المشتركين قريباً';
	@override String get deleteChannel => 'حذف القناة';
	@override String get deleteChannelConfirm => 'هل أنت متأكد أنك تريد حذف هذه القناة؟ لا يمكن التراجع عن هذا.';
	@override String get deleteChannelNotImplemented => 'حذف القناة قريباً';
	@override String get channelDeleted => 'تم حذف القناة';
	@override String get deleteChannelFailed => 'فشل حذف القناة';
	@override String get writeMessage => 'اكتب رسالة...';
	@override String get publishFailed => 'فشل النشر';
	@override String get pinMessage => 'تثبيت الرسالة';
	@override String get unpinMessage => 'إلغاء التثبيت';
	@override String get pinMessageNotImplemented => 'ميزة التثبيت قريباً';
	@override String get unpinMessageNotImplemented => 'ميزة إلغاء التثبيت قريباً';
	@override String get messagePinned => 'تم تثبيت الرسالة';
	@override String get messageUnpinned => 'تم إلغاء التثبيت';
	@override String get deleteMessage => 'حذف الرسالة';
	@override String get deleteMessageConfirm => 'هل أنت متأكد أنك تريد حذف هذه الرسالة؟';
	@override String get messageDeleted => 'تم حذف الرسالة';
	@override String get addAdmin => 'إضافة مسؤول';
	@override String get addAdminSuccess => 'تمت إضافة المسؤول بنجاح';
	@override String get addAdminFailed => 'فشل إضافة المسؤول';
	@override String get removeAdmin => 'إزالة المسؤول';
	@override String get removeAdminConfirm => 'هل أنت متأكد أنك تريد إزالة هذا المسؤول؟';
	@override String get removeAdminSuccess => 'تمت إزالة المسؤول';
	@override String get removeAdminFailed => 'فشل إزالة المسؤول';
	@override String get changeRole => 'تغيير الدور';
	@override String get updateRoleSuccess => 'تم تحديث الدور بنجاح';
	@override String get updateRoleFailed => 'فشل تحديث الدور';
	@override String get selectFromContacts => 'اختيار من جهات الاتصال';
	@override String get searchContactsHint => 'ابحث بالاسم أو الحساب';
	@override String get noContactsToAdd => 'جميع الأصدقاء مشرفون بالفعل';
	@override String get selectRole => 'اختيار الدور';
	@override String get noAdmins => 'لا يوجد مسؤولين';
	@override String get roleCreator => 'المنشئ';
	@override String get roleAdmin => 'مسؤول';
	@override String get roleAdminDesc => 'يدير القناة';
	@override String get roleEditor => 'محرر';
	@override String get roleEditorDesc => 'ينشر الرسائل';
	@override String get searchSubscribers => 'البحث عن المشتركين';
	@override String get subscriberSearchHint => 'البحث بالاسم أو المعرف';
	@override String get noSearchResults => 'لم يتم العثور على مشتركين مطابقين';
	@override String get noSubscribers => 'لا يوجد مشتركين';
	@override String get removeSubscriber => 'إزالة المشترك';
	@override String get removeSubscriberConfirm => 'هل أنت متأكد أنك تريد إزالة هذا المشترك؟';
	@override String get removeSubscriberSuccess => 'تمت إزالة المشترك';
	@override String get removeSubscriberFailed => 'فشل إزالة المشترك';
	@override String get subscribedAt => 'مشترك منذ';
	@override String get viewProfile => 'عرض الملف الشخصي';
	@override String get inviteFromContacts => 'دعوة صديق';
	@override String get inviteSearchHint => 'ابحث بالاسم أو الحساب';
	@override String get noContactsToInvite => 'جميع الأصدقاء مدعوون أو مشتركون بالفعل';
	@override String get inviteSuccess => 'تم إرسال الدعوة';
	@override String get inviteFailed => 'تعذّر إرسال الدعوة';
	@override String get updateSuccess => 'تم تحديث القناة بنجاح';
	@override String get updateFailed => 'فشل تحديث القناة';
	@override String get typeCannotChange => 'لا يمكن تغييره بعد الإنشاء';
	@override String get stats => 'الإحصائيات';
	@override String get shareToChat => 'إرسال إلى صديق';
	@override String get qrcode => 'رمز QR للقناة';
	@override String qrcodeTips({required Object days, required Object date}) => 'رمز QR صالح لمدة ${days} أيام (حتى ${date})';
	@override String get defaultName => 'قناة بدون اسم';
	@override String get noMessagesManaged => 'لم يُنشر أي محتوى في القناة بعد';
	@override String get noMessagesManagedDesc => 'بصفتك مالك القناة، يمكنك نشر أول محتوى باستخدام الزر أدناه';
	@override String get noMessagesVisitor => 'اشترك لعرض محتوى القناة';
	@override String get noMessagesVisitorDesc => 'سيظهر محتوى القناة بعد الاشتراك';
	@override String get noMessagesSubscribed => 'لم تنشر القناة أي محتوى بعد';
	@override String get noMessagesSubscribedDesc => 'تم الاشتراك بنجاح! يرجى انتظار منشورات جديدة من الكاتب';
	@override String get continueEditing => 'متابعة التعديل';
	@override String get publishFirstContent => 'نشر أول محتوى';
	@override String get noSubscribersDesc => 'لا يوجد مشتركون بعد، شارك القناة مع أصدقائك';
	@override String get emoji => 'رموز تعبيرية';
	@override String get justNow => 'الآن';
	@override String get minutesAgo => 'دقائق مضت';
	@override String get hoursAgo => 'ساعات مضت';
	@override String get weeksAgo => 'أسابيع مضت';
	@override String get visibilityLabel => 'الرؤية';
	@override String get accessTypeLabel => 'التسعير';
	@override String get accessTypeFree => 'مجاني';
	@override String get accessTypePaid => 'مدفوع';
	@override String get typePublicPaidDesc => 'يمكن لأي شخص اكتشاف القناة والاشتراك بعد الشراء';
	@override String get typePrivatePaidDesc => 'يمكن للمستخدمين المدعوين فقط الدخول في عملية الشراء والاشتراك بعد الدفع';
	@override String get addImage => 'إضافة صورة';
	@override String get allCategories => 'الكل';
	@override String get articleBodyHint => 'اكتب شيئاً… يدعم الخط الغامق والمائل والعناوين والقوائم وغيرها من التنسيقات';
	@override String get cancelOrder => 'إلغاء الطلب';
	@override String get cancelOrderConfirmTitle => 'تأكيد إلغاء الطلب';
	@override String get cancelOrderConfirmMessage => 'هل أنت متأكد من إلغاء هذا الطلب في انتظار الدفع؟ بعد الإلغاء لن تتمكن من متابعة الدفع.';
	@override String get cancelOrderSuccess => 'تم إلغاء الطلب';
	@override String get channelNotFound => 'القناة غير موجودة';
	@override String get comment => 'تعليق';
	@override String get commentFailed => 'فشل التعليق';
	@override String get commentDeleteNoPermission => 'لا تملك صلاحية حذف هذا التعليق';
	@override String get deleteComment => 'حذف التعليق';
	@override String get deleteCommentConfirm => 'هل أنت متأكد من حذف هذا التعليق؟';
	@override String get noComments => 'لا توجد تعليقات';
	@override String get writeComment => 'اكتب تعليقاً...';
	@override String get reply => 'رد';
	@override String get replyTo => 'رداً على';
	@override String get like => 'إعجاب';
	@override String get coverLabel => 'الغلاف';
	@override String get coverSet => 'تم التعيين كغلاف';
	@override String get linkTextPlaceholder => 'نص الرابط';
	@override String get formatBold => 'غامق';
	@override String get formatItalic => 'مائل';
	@override String get formatHeading => 'عنوان';
	@override String get formatList => 'قائمة';
	@override String get formatQuote => 'اقتباس';
	@override String get formatLink => 'رابط';
	@override String get formatStrikethrough => 'يتوسطه خط';
	@override String get preview => 'معاينة';
	@override String get publish => 'نشر';
	@override String get readFull => 'قراءة النص الكامل';
	@override String get sortNewest => 'الأحدث';
	@override String get sortPopular => 'الأكثر رواجاً';
	@override String get titleOptional => 'العنوان (اختياري)';
	@override String get myOrders => 'طلباتي';
	@override String get noOrders => 'لا توجد سجلات طلبات';
	@override String get orderDetail => 'تفاصيل الطلب';
	@override String get orderNo => 'رقم الطلب';
	@override String get orderAmount => 'المبلغ';
	@override String get orderChannel => 'القناة';
	@override String get orderStatusLabel => 'الحالة';
	@override String get orderStatusPending => 'في انتظار الدفع';
	@override String get orderStatusPaid => 'مدفوع';
	@override String get orderStatusCancelled => 'ملغى';
	@override String get orderStatusExpired => 'منتهٍ';
	@override String get paywallUnavailable => 'الميزات المدفوعة غير متاحة';
	@override String get paywallUnavailableHint => 'المحتوى المدفوع لهذه القناة غير متاح بعد. عد لاحقًا.';
	@override String get orderStatusRefunded => 'مسترد';
	@override String get orderStatusRefunding => 'قيد الاسترداد';
	@override String get orderCreatedAt => 'وقت الطلب';
	@override String get orderPaidAt => 'وقت الدفع';
	@override String get orderPaymentMethod => 'طريقة الدفع';
	@override String get orderSubscriptionPeriod => 'مدة الاشتراك';
	@override String get orderValidUntil => 'صالح حتى';
	@override String get orderContinuePay => 'متابعة الدفع';
	@override String get payAlipay => 'Alipay';
	@override String get payWechat => 'WeChat Pay';
	@override String get payWallet => 'رصيد المحفظة';
	@override String get refundApply => 'طلب استرداد';
	@override String get refundConfirmTitle => 'تأكيد الاسترداد';
	@override String get refundConfirmMessage => 'هل أنت متأكد من طلب استرداد المبلغ لهذا الطلب؟ سيؤدي الاسترداد إلى إلغاء الاشتراك.';
	@override String get refundSuccess => 'تم إرسال طلب الاسترداد';
	@override String get info => 'معلومات القناة';
	@override String get settings => 'إعدادات القناة';
	@override String get inviteAdmins => 'دعوة المشرفين';
	@override String get shareToMyStatus => 'مشاركة في حالتي';
	@override String get creator => 'المنشئ';
	@override String get admin => 'مشرف';
	@override String get editor => 'محرر';
	@override String get privacyTitle => 'القنوات العامة والخصوصية';
	@override String get privacyDesc => 'يمكن لأي شخص العثور على هذه القناة ومتابعتها. رقم هويتك مخفي تمامًا عن المشتركين الآخرين ومشرفي القناة.';
	@override String get aboutThisChannel => 'حول هذه القناة';
	@override String get changePhoto => 'تغيير الصورة';
	@override String get addPhoto => 'إضافة صورة';
	@override String get addDescription => 'إضافة وصف';
	@override String channelCreated({required Object name}) => 'تم إنشاء القناة "${name}"';
	@override String startGrowing({required Object name}) => 'نمِّ القناة "${name}"';
	@override String shareInviteText({required Object name, required Object url}) => 'تابعوا قناتي "${name}" على ${url}';
	@override String get discussion => 'المناقشة';
	@override String get joinDiscussion => 'الانضمام إلى المناقشة';
	@override String get discussionIneligible => 'اشترك في هذه القناة للانضمام إلى مجموعة النقاش الخاصة بها';
	@override String get essence => 'المنشورات المميزة';
	@override String get allPosts => 'كل المنشورات';
	@override String get editPostTags => 'تعديل الوسوم';
	@override String get linkTitle => 'رابط القناة';
	@override String get copyLink => 'نسخ الرابط';
	@override String get shareLink => 'مشاركة الرابط';
	@override String get linkAccessHint => 'يفتح الرابط القناة، لكن الوصول والاشتراك يظلان خاضعين لأذونات القناة. قنوات المؤسسة متاحة للأعضاء المصرح لهم فقط.';
	@override String get personalChannelLabel => 'قناة شخصية';
	@override String get enterpriseChannelLabel => 'قناة داخلية للمؤسسة';
	@override String get subscribePending => 'تم الاشتراك، جارٍ التحديث';
	@override String get subscribeRefresh => 'تحديث الاشتراك';
	@override String unseenUpdatesBanner({required Object count}) => '${count} تحديثات جديدة';
	@override String get editLeaveUnsaved => 'لم يتم حفظ التغييرات. هل تريد تجاهلها والمغادرة؟';
	@override String get avatarNotUploaded => 'لم يتم رفع الصورة الشخصية. أعد المحاولة أو استعد الصورة قبل الحفظ.';
	@override String get restoreAvatar => 'استعادة الصورة الشخصية';
}

// Path: chat
class _Translations$chat$ar_SA extends Translations$chat$zh_CN {
	_Translations$chat$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get bankCard => 'بطاقة بنكية';
	@override String get receivePayment => 'استلام ودفع';
	@override String get alreadyMember => 'عضو بالفعل';
	@override String get awaitingReply => 'في انتظار الرد';
	@override String get businessCard => 'بطاقة عمل';
	@override String get busyTryAgainLater => 'الطرف الآخر مشغول، يرجى المحاولة مرة أخرى لاحقاً';
	@override String get later => 'لاحقاً';
	@override String peerIsTyping({required Object name}) => '${name} يكتب...';
	@override String get chatHoldDownTalk => 'اضغط مطولاً للتحدث';
	@override String get chatMessage => 'رسالة الدردشة';
	@override String get chatSettingMute => 'كتم الإشعارات';
	@override String get chatSettingMuted => 'تم تمكين الكتم';
	@override String get chatSettingUnmuted => 'تم تعطيل الكتم';
	@override String get chatStatusSending => 'جارٍ الإرسال';
	@override String get chatStatusSent => 'تم الإرسال';
	@override String get chatStatusDelivered => 'تم التسليم';
	@override String get chatStatusSeen => 'تمت القراءة';
	@override String get createGroupF2f => 'إنشاء مجموعة وجهاً لوجه';
	@override String get displayProfile => 'عرض ملفك الشخصي';
	@override String get file => 'ملف';
	@override String get unknownFile => 'ملف غير معروف';
	@override String get fileSize => 'حجم الملف';
	@override String get forward => 'إعادة توجيه';
	@override String get forwardTo => 'إعادة توجيه إلى';
	@override String get forwardToFriend => 'إعادة توجيه إلى صديق';
	@override String forwardedToChats({required Object count}) => 'تمت إعادة التوجيه إلى ${count} محادثة';
	@override String batchForwardTargetLimit({required Object max}) => 'يمكنك اختيار ${max} محادثة كحد أقصى';
	@override String batchForwardProgress({required Object completed, required Object total}) => 'جارٍ التحويل ${completed}/${total}';
	@override String batchForwardDone({required Object success, required Object failed}) => 'اكتمل التحويل: نجح ${success}، فشل ${failed}';
	@override String get batchForwardRetryFailed => 'إعادة محاولة الفاشلة فقط';
	@override String batchForwardLimitMessages({required Object max}) => 'يمكنك تحويل ${max} رسالة كحد أقصى';
	@override String get bundleTitle => 'سجل الدردشة';
	@override String bundlePreview({required Object count}) => '[سجل الدردشة] ${count} رسالة';
	@override String get great => 'ممتاز جداً';
	@override String get groupFile => 'ملفات المجموعة';
	@override String get groupFileImagePreview => 'معاينة الصورة';
	@override String get groupFileVideoPreview => 'معاينة الفيديو';
	@override String get groupFileAudioPreview => 'معاينة الصوت';
	@override String get groupFileMediaPause => 'إيقاف مؤقت';
	@override String get groupFileMediaPlay => 'تشغيل';
	@override String get groupFileUrlMissing => 'عنوان الملف مفقود، لا يمكن الفتح';
	@override String get groupFileUrlInvalid => 'عنوان الملف غير صالح';
	@override String get groupFilePreview => 'معاينة الملف';
	@override String get groupFileUnnamed => 'ملف بدون اسم';
	@override String groupFileCategoryEmpty({required Object category}) => 'لا توجد ملفات في ${category}';
	@override String get groupFileEmpty => 'لا توجد ملفات للمجموعة';
	@override String get groupFileCategoryDoc => 'مستندات';
	@override String get groupFileCategoryImage => 'صور';
	@override String get groupFileCategoryVideo => 'فيديو';
	@override String get groupFileCategoryAudio => 'صوت';
	@override String get groupFileCategoryOther => 'أخرى';
	@override String get groupChat => 'دردشة جماعية';
	@override String get image => 'صورة';
	@override String get imageMessage => '[صورة]';
	@override String get initiateChat => 'بدء مجموعة';
	@override String get exportMyData => 'تصدير بياناتي';
	@override String get exportDataDesc => 'تصدير بياناتك الشخصية وجهات الاتصال وسجل المحادثات';
	@override String get customMessage => 'رسالة مخصصة';
	@override String get card => 'بطاقة عمل';
	@override String get messageWasWithdrawn => 'تم سحب رسالة';
	@override String messageWasWithdrawnWithTitle({required Object param}) => '${param} سحب رسالة';
	@override String get offline => 'غير متصل';
	@override String get online => 'متصل';
	@override String paramAlreadyExist({required Object param}) => '${param} موجود بالفعل';
	@override String get pin => 'تثبيت';
	@override String get pinned => 'تم التثبيت';
	@override String get rating => 'تقييم';
	@override String readAgreeParam({required Object param}) => 'لقد قرأت ووافقت على ${param}';
	@override String get remindMeLater => 'ذكرني لاحقاً';
	@override String get quickReplyManage => 'إدارة الردود السريعة';
	@override String get quickReplyEmpty => 'لا توجد ردود سريعة. اضغط زر الإضافة';
	@override String get quickReplyDuplicate => 'المحتوى موجود مسبقاً';
	@override String quickReplyMaxReached({required Object max}) => 'الحد الأقصى ${max}';
	@override String get quickReplyHint => 'أدخل المحتوى...';
	@override String get muteMember => 'كتم العضو';
	@override String get unmuteMember => 'إلغاء الكتم';
	@override String get muted => 'مكتوم';
	@override String mutedFor({required Object label}) => 'كتم ${label}';
	@override String muteUnitMinutes({required Object count}) => '${count} دقيقة';
	@override String muteUnitHours({required Object count}) => '${count} ساعة';
	@override String muteUnitDays({required Object count}) => '${count} يوماً';
	@override String get youAreMuted => 'تم كتمك';
	@override String youAreMutedWithTime({required Object minutes}) => 'تم كتمك، المتبقي ${minutes} دقيقة';
	@override String get repliedAt => 'رد في';
	@override String get reply => 'رد';
	@override String get resendCode => 'إعادة إرسال رمز التحقق';
	@override String get revoke => 'سحب';
	@override String get scanQrCodeBusinessCard => 'مسح بطاقة عمل رمز QR';
	@override String get scanQrEntry => 'مسح رمز QR';
	@override String get privateChat => 'محادثة خاصة';
	@override String get sendFriendRequest => 'إرسال طلب إضافة صديق';
	@override String get sendMsgRejected => 'تم إرسال الرسالة، ولكن تم رفضها من قبل الطرف الآخر.';
	@override String get sendMessage => 'إرسال رسالة';
	@override String get sendTo => 'إرسال إلى';
	@override String get send => _root.common.buttonSend;
	@override String get sending => 'جارٍ الإرسال...';
	@override String get socialProfile => 'الملف الاجتماعي';
	@override String get sureOpenTheFile => 'هل أنت متأكد من فتح الملف؟';
	@override String get titleMessage => 'الرسائل';
	@override String get unpin => 'إلغاء التثبيت';
	@override String get userData => 'بيانات المستخدم';
	@override String get video => 'فيديو';
	@override String get videoMessage => '[فيديو]';
	@override String get viewAttachments => 'تصفح المرفقات';
	@override String get viewLargeImage => 'عرض بالحجم الكامل';
	@override String get voice => 'صوت';
	@override String get voiceMessage => 'رسالة صوتية';
	@override String get youWithdrewAMessage => 'قمت بسحب رسالة';
	@override String get formatCheck => 'فحص التنسيق';
	@override String get featureRequest => 'طلب ميزة';
	@override String get chatResend => 'إعادة الإرسال';
	@override String get profileExportProfile => 'تصدير الملف الشخصي';
	@override String get momentsSend => 'إرسال';
	@override String get loginExpiredMessage => 'انتهت صلاحية تسجيل الدخول، يرجى تسجيل الدخول مرة أخرى';
	@override String get customImage => 'صورة مخصصة';
	@override String get burnAfterReading => 'الحرق بعد القراءة';
	@override String get goodReadability => 'قابلية قراءة جيدة';
	@override String get profileCompleteness => 'اكتمال الملف الشخصي';
	@override String get tagStatistics => 'إحصائيات العلامات';
	@override String get unsupportedMessageType => 'نوع رسالة غير مدعوم';
	@override String get passwordMismatch => 'كلمتا المرور غير متطابقتين';
	@override String get pleaseTryAgainLater => 'يرجى المحاولة مرة أخرى لاحقاً';
	@override String get historyUnavailable => 'رسائل السجل غير متاحة مؤقتاً';
	@override String get historyUnavailableHint => 'أرشيف السجل على الخادم معطّل أو غير متاح. اضغط على إعادة المحاولة لإعادة المزامنة';
	@override String get momentsRecordVideo => 'تسجيل فيديو';
	@override String get momentsVisibilityPrivate => 'أنا فقط';
	@override String get momentsMediaTooManyImages => 'يمكنك اختيار 9 صور كحد أقصى';
	@override String get momentsMediaTooManyVideos => 'يمكنك اختيار فيديو واحد فقط';
	@override String get momentsMediaMixedImageAndVideo => 'لا يمكن نشر الصور والفيديو معاً';
	@override String get momentsReplyPrefix => 'رد @';
	@override String get momentsReplySeparator => ': ';
	@override String get momentsReplyingTo => 'رد على @{name}';
	@override String get sendNewMessage => 'إرسال رسالة جديدة';
	@override String get markRead => 'تعليم كمقروء';
	@override String get markUnread => 'تعليم كغير مقروء';
	@override String get manualPendingBadge => 'بانتظار المعالجة';
	@override String get cancelManualPending => 'إلغاء بانتظار المعالجة';
	@override String get manualPendingOff => 'ليس بانتظار المعالجة';
	@override String manualPendingConflict({required Object param}) => 'الحالة الحالية للخادم: ${param}';
	@override String get pleaseEnterSignature => 'أدخل توقيعك الشخصي';
	@override String get exportProfile => 'تصدير الملف الشخصي';
	@override String get setSignature => 'تعيين التوقيع الشخصي';
	@override String get setAvatar => 'تعيين الصورة الرمزية';
	@override String fastForward({required Object seconds}) => 'تقديم سريع ${seconds} ثانية';
	@override String get messageId => 'معرف الرسالة';
	@override String get chatType => 'نوع الدردشة';
	@override String get deletingMessage => 'جارٍ حذف الرسالة...';
	@override String get deletingLocalMessage => 'جارٍ حذف الرسائل المحلية...';
	@override String get quickReplyReceived => 'تم الاستلام';
	@override String get quickReplyThanks => 'شكراً';
	@override String get quickReplyWait => 'انتظر قليلاً';
	@override String groupCategoryGroupCount({required Object count}) => '${count} مجموعة';
	@override String get groupAlbumCreateTitle => 'إنشاء ألبوم مجموعة';
	@override String get groupAlbumCreated => 'تم إنشاء الألبوم';
	@override String get profileCompleted => 'اكتمل الملف الشخصي!';
	@override String profileProgress({required Object percent}) => '${percent}% مكتمل';
	@override String createdAtLabel({required Object time}) => 'أنشئ في: ${time}';
	@override String expiredAtLabel({required Object time}) => 'ينتهي في: ${time}';
	@override String get myReceivedTab => 'المستلمة';
	@override String orderStatusLabel({required Object status}) => 'الحالة: ${status}';
	@override String orderCreatedAtLabel({required Object time}) => 'أنشئ في: ${time}';
	@override String orderPaymentAtLabel({required Object time}) => 'وقت الدفع: ${time}';
	@override String get orderStatusPending => 'بانتظار الدفع';
	@override String get orderStatusPaid => 'مدفوع';
	@override String get orderStatusRefunded => 'تم الاسترداد';
	@override String get orderStatusExpired => 'منتهٍ';
	@override String get defaultFileName => 'ملف';
	@override String get fileUrlInvalid => 'رابط الملف غير صالح';
	@override String get e2eeStatusAvailable => 'متاح';
	@override String get e2eeGenerateNewKey => 'إنشاء مفتاح جديد';
	@override String get e2eeGenerateNewKeyDesc => 'إنشاء زوج مفاتيح E2EE جديد (لن يمكن فك الرسائل القديمة)';
	@override String get e2eeActivated => 'مفعّل';
	@override String get e2eeCreatedAtLabel => 'تاريخ الإنشاء';
	@override String get e2eeGeneratingKey => 'جارٍ إنشاء المفتاح، انتظر...';
	@override String get e2eeNewKeyGenerated => 'تم إنشاء زوج مفاتيح E2EE جديد!';
	@override String get webFeatureMultiDevice => 'مزامنة الأجهزة';
	@override String get webFeatureMultiDeviceDesc => 'بدّل بحرية بين الهاتف والكمبيوتر، وتُزامَل الرسائل لحظياً';
	@override String get webFeatureE2EE => 'تشفير من طرف إلى طرف';
	@override String get webFeatureE2EEDesc => 'جميع الرسائل مشفّرة من طرف إلى طرف لحماية خصوصيتك';
	@override String get webFeatureFileTransfer => 'نقل الملفات';
	@override String get webFeatureFileTransferDesc => 'اسحب الملف لإرساله، مع دعم صيغ متعددة';
	@override String get webQRStatusWaiting => 'افتح ImBoy على الهاتف > الرسائل > مسح من أعلى اليمين';
	@override String get webQRStatusScanned => 'اضغط «تأكيد الدخول» على هاتفك';
	@override String get webQRStatusVerifying => 'جارٍ التحقق...';
	@override String get webQRStatusExpired => 'حدّث وأعد المسح';
	@override String get e2eeErrInvalidFormat => 'تنسيق الرسالة خاطئ، فشل التشفير';
	@override String get e2eeRecreatingKey => 'جارٍ إعادة إنشاء المفتاح...';
	@override String get e2eeKeyRecreated => 'تمت إعادة إنشاء المفتاح';
	@override String get e2eeRecoveryNewDeviceTitle => 'تم رصد دخول من جهاز جديد';
	@override String get e2eeRecoveryNewDeviceBody => 'لحماية رسائلك، تم إنشاء مفتاح تشفير جديد من طرف إلى طرف على هذا الجهاز.\nالرسائل السابقة مشفّرة بمفتاح الجهاز القديم، ولا يمكن عرضها إلا بعد استعادة المفتاح. يمكنك الاستعادة عبر "استيراد نسخة احتياطية محلية".';
	@override String get e2eeRecoveryDecryptFailedTitle => 'تعذّر فك تشفير هذه الرسالة';
	@override String get e2eeRecoveryDecryptFailedBody => 'هذه الرسالة مشفّرة بمفتاح جهاز آخر.\n\nإذا غيّرت الجهاز أو أعدت تثبيت التطبيق، فاستعد مفتاح التشفير لعرض الرسائل السابقة.';
	@override String get e2eeRecoveryLater => 'لاحقاً';
	@override String get e2eeRecoveryGoRecover => 'استعادة';
	@override String get e2eeRecoveryBannerText => 'تم رصد رسائل سابقة مشفّرة، استعد المفتاح لعرضها. اضغط للمتابعة';
	@override String get liveRoomCreateTitle => 'إنشاء غرفة بث مباشر';
	@override String get liveRoomCreating => 'جارٍ الإنشاء...';
	@override String get liveRoomWatch => 'مشاهدة البث';
	@override String get switchToVoiceInput => 'التبديل إلى الإدخال الصوتي';
	@override String get switchToKeyboardInput => 'التبديل إلى إدخال لوحة المفاتيح';
	@override String get extraItems => 'إضافات';
	@override String get messageInputHint => 'اكتب رسالة...';
	@override String get invalidMessageType => '[رسالة غير مدعومة]';
	@override String get convertToText => 'تحويل إلى نص';
	@override String get releaseConvertToText => 'أفلت للتحويل إلى نص';
	@override String get voiceReleaseCancel => 'أفلت للإلغاء';
	@override String get voiceReleaseCancelSend => 'أفلت لإلغاء الإرسال';
	@override String get voiceSlideHint => 'اسحب لأعلى للإلغاء / التحويل إلى نص';
	@override String get burnReadBadge => 'يُحرق بعد القراءة';
	@override String get alipayLoginInterrupted => 'انقطعت عملية تسجيل الدخول عبر Alipay بسبب النظام، حاول مرة أخرى';
	@override String get encryptedMessagePlaceholder => '[رسالة مشفّرة]';
	@override String get e2eeDecryptStoreUnavailable => 'يتعذر الوصول إلى التخزين المشفّر مؤقتاً، ولم يتم فك تشفير هذه الرسالة. يرجى إعادة تشغيل التطبيق والمحاولة مجدداً';
	@override String get invalidMessagePlaceholder => '[رسالة غير صالحة]';
	@override String get videoCallPlaceholder => '[مكالمة فيديو]';
	@override String get voiceCallPlaceholder => '[مكالمة صوتية]';
	@override String get notFriendCannotSend => 'لستما أصدقاء، لا يمكن الإرسال';
	@override late final _Translations$chat$inbox$ar_SA inbox = _Translations$chat$inbox$ar_SA._(_root);
	@override String get multiSelect => 'تحديد';
	@override String multiSelectCount({required Object count}) => 'تم تحديد ${count}';
	@override String multiSelectLimit({required Object count}) => 'يمكنك تحديد ${count} رسالة كحد أقصى';
	@override String get multiSelectUnavailable => 'لا يمكن تحديد هذه الرسالة';
	@override String get multiSelectCancel => 'إلغاء';
	@override String get multiSelectDeselectAll => 'إلغاء التحديد الكل';
	@override String get multiSelectExport => 'تصدير';
	@override String get multiSelectForwardEach => 'إعادة توجيه فردي';
	@override String get multiSelectForwardBundle => 'إعادة توجيه مجمعة';
	@override String get exportE2eeConfirmTitle => 'تصدير المحادثة المشفرة';
	@override String get exportE2eeConfirmBody => 'سيتجاوز المحتوى المُصدَّر البيئة المشفرة. أي شخص يحصل على الملف سيتمكن من قراءته.';
	@override String get exportConfirmOk => 'تصدير على أي حال';
	@override String get exportConfirmCancel => 'إلغاء';
	@override String get exportShared => 'تمت المشاركة';
	@override String get exportFailed => 'فشل التصدير';
	@override String get exportNothingToExport => 'لا توجد رسائل للتصدير';
	@override String get exportPlaceholderImage => '[صورة]';
	@override String get exportPlaceholderVoice => '[رسالة صوتية]';
	@override String get exportPlaceholderVideo => '[فيديو]';
	@override String get exportPlaceholderFile => '[ملف]';
	@override String get exportPlaceholderLocation => '[موقع]';
	@override String get exportPlaceholderExpression => '[ملصق]';
	@override String get exportPlaceholderMessage => '[رسالة]';
	@override String get exportLabelConversation => 'المحادثة';
	@override String get exportLabelExportedAt => 'وقت التصدير';
	@override String get exportLabelCount => 'العدد';
	@override String get exportHtmlTitle => 'سجل محادثات IMBoy';
	@override String get exportHtmlLang => 'ar-SA';
	@override String get unknownSender => 'مُرسل غير معروف';
	@override String fileWithNameSize({required Object name, required Object size}) => '${name} (${size})';
	@override String voiceDurationSeconds({required Object seconds}) => '${seconds} ث';
	@override String get bundleInvalidOrEmpty => 'سجل محادثة غير صالح أو فارغ';
	@override String bundleForwardedBy({required Object name}) => 'أُعيد توجيهه بواسطة ${name}';
	@override String get retrySubmitted => 'تم طلب إعادة الإرسال. بانتظار التأكيد.';
	@override String get retryAwaitingConfirmation => 'لم يتم تأكيد الإرسال بعد. يُرجى عدم إعادة الإرسال.';
	@override String get chatStatusOutcomeUnknown => 'رُفضت هذه المحاولة؛ نتيجة التسليم غير مؤكدة';
	@override String get e2eeMsgBeforeDevice => 'أُرسلت هذه الرسالة قبل انضمام هذا الجهاز، فلا يمكن عرضها عليه';
	@override String get e2eeMsgBeforeDeviceTapHint => 'شُفّرت هذه الرسالة دون تضمين هذا الجهاز (مثل سجلٍ قبل تغيير الجهاز) فلا يمكن فك تشفيرها هنا؛ ولا يؤثر ذلك على الرسائل الجديدة المُرسلة والمستقبَلة على هذا الجهاز';
}

// Path: common
class _Translations$common$ar_SA extends Translations$common$zh_CN {
	_Translations$common$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get about => 'حول';
	@override String get aboutApp => 'حول التطبيق';
	@override String get accept => 'قبول';
	@override String get acceptFriendRequest => 'قبول طلب الصداقة';
	@override String get addFriend => 'إضافة صديق';
	@override String get dataNotFound => 'بيانات هذه الصفحة غير موجودة أو منتهية الصلاحية';
	@override String get smallChange => 'الفكّة';
	@override String get addTag => 'إضافة علامة';
	@override String get addToContacts => 'إضافة إلى جهات الاتصال';
	@override String get addToDenylist => 'إضافة إلى القائمة السوداء';
	@override String get added => 'تمت الإضافة';
	@override String get addedToDenylistTips => 'تمت الإضافة إلى القائمة السوداء، لن تتلقى رسائل من هذا المستخدم';
	@override String get all => 'الكل';
	@override String get allTime => 'جميع الأوقات';
	@override String get allTypes => 'جميع الأنواع';
	@override String get allowSearchMe => 'السماح بالبحث عني';
	@override String get allowedBeSearched => 'المستخدمون المسجلون حديثاً والسماح بالبحث عنهم';
	@override String get appSizeTips => 'يحتوي على الملفات الضرورية لتشغيل التطبيق، بما في ذلك ملفات APK ومخرجات المترجم المحسنة والمكتبات الأصلية غير المضغوطة.';
	@override String get applyAddFriend => 'طلب إضافة صديق';
	@override String get awaitingVerification => 'في انتظار التحقق';
	@override String get buttonAccomplish => 'إكمال';
	@override String get buttonAdd => 'إضافة';
	@override String get buttonBack => 'رجوع';
	@override String get bindMobileAndEmailTips => 'ربط رقم الهاتف المحمول وعنوان البريد الإلكتروني لتحسين أمان حسابك';
	@override String get bindNow => 'ربط الآن';
	@override String get buttonCancel => 'إلغاء';
	@override String get buttonCreate => 'إنشاء';
	@override String get phoneInputHint => 'أدخل رقم الهاتف';
	@override String get buttonMore => 'المزيد';
	@override String get buttonRefresh => 'تحديث';
	@override String get buttonClose => 'إغلاق';
	@override String get buttonConfirm => 'تأكيد';
	@override String get buttonContinue => 'متابعة';
	@override String get buttonGotIt => 'حسنًا';
	@override String get buttonCopy => 'نسخ';
	@override String get buttonDelete => 'حذف';
	@override String get buttonLogout => 'تسجيل الخروج';
	@override String get buttonOk => 'حسناً';
	@override String get buttonRetry => 'إعادة المحاولة';
	@override String get buttonSave => 'حفظ';
	@override String get buttonSelectFromAlbum => 'اختيار من الألبوم';
	@override String get buttonSend => 'إرسال';
	@override String get buttonTakingPictures => 'التقاط صورة';
	@override String get cacheTips => 'الذاكرة المؤقتة هي بيانات مؤقتة تُنشأ أثناء استخدام التطبيق، مسح الذاكرة المؤقتة لن يؤثر على استخدامك العادي.';
	@override String get callDuration => 'مدة المكالمة';
	@override String get callEnded => 'انتهت المكالمة';
	@override String get calling => 'جارٍ الاتصال';
	@override String get returnToCall => 'العودة إلى المكالمة الحالية';
	@override String get callInProgressHint => 'هناك مكالمة جارية بالفعل';
	@override String get networkUnstable => 'الشبكة غير مستقرة';
	@override String get cancel => _root.common.buttonCancel;
	@override String get ok => _root.common.buttonOk;
	@override String get operationSuccessful => 'تمت العملية بنجاح';
	@override String get save => _root.common.buttonSave;
	@override String get reset => 'إعادة تعيين';
	@override String get clear => 'مسح';
	@override String saveTag({required Object count}) => 'حفظ العلامة (${count})';
	@override String get cancelLogoutBody => 'هذا الحساب في فترة السحب لإلغاء الحساب، إذا تم تسجيل الدخول بنجاح فسيُعتبر إنهاءً لعملية إلغاء الحساب. لمتابعة إلغاء الحساب، لا تسجل الدخول إلى IMBoy خلال 15 يوماً بعد تقديم طلب إلغاء الحساب.';
	@override String get cancelLogoutTitle => 'هل تريد إنهاء عملية إلغاء الحساب؟';
	@override String get cancelled => 'تم الإلغاء';
	@override String get chatSettingBackground => 'خلفية الدردشة';
	@override String get chatSettingPinnedSuccess => 'تم التثبيت بنجاح';
	@override String get chatSettingUnpinnedSuccess => 'تم إلغاء التثبيت';
	@override String get chatSettings => 'إعدادات الدردشة';
	@override String get chatStatusFailed => 'فشل الإرسال';
	@override String get chatErrorInDenylist => 'أنت في القائمة السوداء';
	@override String get checkForUpdates => 'التحقق من التحديثات';
	@override String get clearAll => 'مسح الكل';
	@override String get clearChatRecord => 'مسح سجل الدردشة';
	@override String get complaintSuccess => 'تم إرسال الشكوى';
	@override String get complaintFailed => 'تعذّر إرسال الشكوى، حاول لاحقاً';
	@override String get confirmDeleteChatRecord => 'هل أنت متأكد من حذف سجل الدردشة؟';
	@override String get confirmRecoverSuccess => 'تم تعديل كلمة المرور بنجاح.';
	@override String get contactSetting => 'إعدادات جهات الاتصال';
	@override String get contactTags => 'علامات جهات الاتصال';
	@override String get contactInfoNotSynced => 'جهات الاتصال غير متزامنة';
	@override String get continueDownloading => 'متابعة التنزيل';
	@override String get copy => 'نسخ';
	@override String get createGroupF2fConfirmTips => 'هؤلاء الأصدقاء سينضمون أيضاً إلى المجموعة';
	@override String get createGroupF2fTips => 'أدخل نفس الأربعة أرقام مع الأصدقاء من حولك للانضمام إلى نفس المجموعة';
	@override String get delete => _root.common.buttonDelete;
	@override String get deleteCollectConfirmDesc => 'لا يمكن التراجع عن الحذف، هل أنت متأكد من حذف هذه المفضلة؟';
	@override String get deleteContact => 'حذف جهة الاتصال';
	@override String get deleteForEveryone => 'حذف الرسالة للجميع';
	@override String get deleteForMe => 'حذف لدي';
	@override String get deleteTagTips => 'بعد حذف العلامة، لن يتم حذف جهات الاتصال الموجودة في العلامة';
	@override String get deleteThisDevice => 'حذف هذا الجهاز';
	@override String get deleteThisDeviceTips => 'بعد الحذف، ستحتاج إلى التحقق الأمني عند تسجيل الدخول التالي على هذا الجهاز.';
	@override String get denylistNoteDesc => 'المستخدمون المحظورون لا يمكنهم إرسال رسائل إليك ولا يمكنهم رؤية نشاطك. انقر على المستخدم لعرض التفاصيل.';
	@override String get denylistNoteTitle => 'شرح القائمة السوداء';
	@override String get details => 'التفاصيل';
	@override String get deviceDetails => 'تفاصيل الجهاز';
	@override String get downloaded => 'تم التنزيل';
	@override String get edit => 'تعديل';
	@override String get editTag => 'تعديل العلامة';
	@override String errorEmptyDirectory({required Object param}) => '${param} فارغ';
	@override String get errorFailedConnectServer => _root.common.error;
	@override String get errorHttpNotSupported => _root.common.error;
	@override String get errorInternalServer => _root.common.error;
	@override String errorInvalid({required Object param}) => '${param} غير صالح';
	@override String get errorInvalidRequest => _root.common.error;
	@override String errorLengthBetween({required Object param, required Object min, required Object max}) => 'يجب أن يكون طول ${param} بين ${min} و ${max}';
	@override String get errorManyRequest => _root.common.error;
	@override String get errorPassword => 'كلمة المرور غير صحيحة';
	@override String get errorRequestForbidden => _root.common.error;
	@override String get errorRequestSyntax => _root.common.error;
	@override String errorRequired({required Object param}) => '${param} مطلوب';
	@override String get errorRetypePassword => _root.common.error;
	@override String get errorServerDown => _root.common.error;
	@override String get errorServerRefused => _root.common.error;
	@override String get errorUnexpected => _root.common.error;
	@override String get failedGetLatLong => _root.common.errorNetwork;
	@override String get failedGetMapTryAgain => _root.common.errorNetwork;
	@override String get failedRequestPleaseCheckNetwork => _root.common.errorNetwork;
	@override String get feedback => 'الاقتراحات والملاحظات';
	@override String get feedbackContentRequired => 'لا يمكن أن يكون محتوى الملاحظات فارغاً';
	@override String get feedbackDetails => 'تفاصيل الاقتراحات والملاحظات';
	@override String get feedbackSuccessMsg => 'لقد تلقينا مشكلتك، وسنقوم بمعالجتها في أسرع وقت ممكن!';
	@override String get followSystemTips => 'عند التمكين، سيتم تشغيل أو إيقاف الوضع الداكن وفقاً لإعدادات النظام';
	@override String get themeBrowserLocalOnly => 'تُحفظ إعدادات المظهر في هذا المتصفح فقط، ولا تتم مزامنتها مع الأجهزة الأخرى.';
	@override String get genderUpdateFailed => 'فشل تعيين الجنس، يرجى المحاولة مرة أخرى';
	@override String get groupAnnouncement => 'إعلان المجموعة';
	@override String get groupFileUploadSuccess => 'تم رفع الملف';
	@override String get groupFileUploadFailed => 'تعذّر رفع الملف، حاول لاحقاً';
	@override String groupFileUploadRetry({required Object name}) => 'إعادة محاولة رفع «${name}»';
	@override String get groupFileDeleteSuccess => 'تم حذف الملف';
	@override String get groupFileDeleteFailed => 'تعذّر الحذف، حاول لاحقاً';
	@override String get groupFileUploadTooltip => 'رفع ملف';
	@override String get groupFileSearch => 'البحث في ملفات المجموعة';
	@override String get groupFileReadFailed => 'تعذّرت قراءة الملف، أعد المحاولة';
	@override String get groupFileDeleteTitle => 'حذف ملف المجموعة';
	@override String groupFileDeleteConfirm({required Object name}) => 'حذف الملف «${name}»؟';
	@override String get groupFileImageLoadFailed => 'تعذّر تحميل الصورة';
	@override String get groupFileOpenFailed => 'تعذّر فتح رابط الملف';
	@override String get groupFileCategoryAll => 'الكل';
	@override String get groupFileSearchEmpty => 'لا توجد ملفات مطابقة';
	@override String get groupFileAudioLoadFailed => 'تعذّر تحميل الصوت';
	@override String get groupFileAudioLoading => 'جارٍ تحميل الصوت...';
	@override String groupQrcodeTips({required Object days, required Object date}) => 'رمز QR صالح لمدة ${days} يوماً (قبل ${date})، وسيتم تحديثه عند إعادة الدخول';
	@override String get helpDocument => 'مستند المساعدة';
	@override String incomingCall({required Object param}) => 'مكالمة واردة من ${param}';
	@override String get installNow => 'التثبيت الآن';
	@override String iosAppIdUnknown({required Object param}) => 'لم يتم إصدار التطبيق في AppStore أو AppID[${param}] غير موجود';
	@override String get koKr => 'الكورية (كوريا)';
	@override String get languageSetting => 'إعدادات اللغة';
	@override String get lastActiveTips => 'عندما يكون الجهاز في حالة آمنة، سيتم تمديد وقت تسجيل الدخول تلقائياً للحفاظ على استلام رسائل الأصدقاء في الوقت المناسب، وسيتم تحديث وقت النشاط الأخير في هذا الوقت.';
	@override String get lastSeenJustNow => 'تم تسجيل الدخول للتو';
	@override String get lastSeenLongTimeAgo => 'تم تسجيل الدخول منذ فترة طويلة';
	@override String lastSeenMonthsAgo({required Object param}) => 'منذ ${param} شهر';
	@override String get loadError => 'فشل التحميل، يرجى المحاولة مرة أخرى';
	@override String get loadMore => 'تحميل المزيد';
	@override String get loading => 'جارٍ التحميل';
	@override String get locationMessage => 'رسالة موقع';
	@override String get loginDeviceManagementTips => 'تم تسجيل الدخول إلى حسابك على الأجهزة التالية، يمكنك حذف الأجهزة، وستحتاج إلى التحقق الأمني عند تسجيل الدخول التالي على هذه الأجهزة بعد الحذف.';
	@override String get logoutFailed => 'تعذّر تسجيل الخروج';
	@override String get messageCall => 'إرسال رسالة';
	@override String get messageContent => 'محتوى الرسالة';
	@override String get messageRevoked => 'تم سحب الرسالة';
	@override String get quoteMessageNotAvailable => 'الرسالة المشار إليها غير متاحة';
	@override String get quoteMessageUnavailable => 'قد تكون الرسالة المشار إليها منتهية الصلاحية أو خارج السجل المتاح لك. أعد المحاولة أو تحقق مع المرسل.';
	@override String get quoteMessageAuthorizationUnavailable => 'تعذر التحقق من صلاحية الوصول إلى هذه الرسالة القديمة الآن. حاول لاحقًا أو تواصل مع مسؤول المحادثة.';
	@override String get quoteMessageExpired => 'انتهت صلاحية الرسالة المشار إليها ولا يمكن استعادتها. اطلب من المرسل تأكيد محتواها.';
	@override String get quoteMessageForbidden => 'ليس لديك إذن لعرض هذه الرسالة. تواصل مع مسؤول المحادثة للتحقق من صلاحياتك.';
	@override String get quoteMessageLoadFailed => 'تعذر تحميل الرسالة. تحقق من اتصالك ثم اضغط مجددًا للمحاولة.';
	@override String get quoteMessageUndecryptable => 'لا يستطيع هذا الجهاز فك تشفير الرسالة المشار إليها. أعد المحاولة أو اطلب من المرسل إعادة إرسالها.';
	@override String get microphone => 'ميكروفون';
	@override String get microphonePermissionNotObtained => 'لم يتم الحصول على إذن الميكروفون';
	@override String get moreInfo => 'المزيد من المعلومات';
	@override String get nearbyPeopleTips => 'تبادل معلومات الاتصال مع الأشخاص القريبين واصنع أصدقاء جدد';
	@override String get needContinueWorkHard => 'بحاجة إلى الاستمرار في العمل الجاد';
	@override String networkErrorWithAction({required Object param}) => 'فشل ${param}، يرجى التحقق من اتصال الشبكة';
	@override String get networkException => 'استثناء في اتصال الشبكة';
	@override String get errorNetwork => 'خطأ في الشبكة';
	@override String get networkExceptionPlaseNeedNetworkToViewData => 'حالة الشبكة غير طبيعية، تحتاج إلى تشغيل الشبكة لعرض البيانات';
	@override String get newVersionDetected => 'تم اكتشاف إصدار جديد';
	@override String newVersionDetectedWithVersion({required Object param}) => 'تم اكتشاف إصدار جديد ${param}';
	@override String get nextStep => 'الخطوة التالية';
	@override String get nicknameEmojiOnlyError => 'لا يمكن أن يحتوي اللقب على رموز تعبيرية فقط';
	@override String get nicknameEmptyError => 'لا يمكن أن يكون اللقب فارغاً';
	@override String get nicknameLengthError => 'يجب أن يكون طول اللقب بين 2-24 حرفاً';
	@override String get nicknameSensitiveWordError => 'اللقب يحتوي على كلمات حساسة، يرجى إعادة الإدخال';
	@override String get nicknameUpdateFailed => 'فشل تعديل اللقب، يرجى المحاولة مرة أخرى';
	@override String get nicknameWhitespaceError => 'لا يمكن أن يحتوي اللقب على مسافات فقط';
	@override String get noAvatar => 'بدون صورة رمزية';
	@override String get noBarcodeFound => 'لم يتم العثور على الباركود!';
	@override String get noContacts => 'لا توجد جهات اتصال';
	@override String get noConversationMessages => 'لا توجد رسائل محادثة';
	@override String get noData => 'لا توجد بيانات';
	@override String get noMembersInCurrentTag => 'لا يوجد أعضاء في العلامة الحالية';
	@override String get noNewFriends => 'لا يوجد أصدقاء جدد';
	@override String get noPermission => 'لا يوجد إذن';
	@override String get noReply => 'لا يوجد رد';
	@override String get noUpdateDescription => 'لا يوجد وصف للتحديث';
	@override String get notAuthorizedLatLong => 'لم تقم بتفويض الحصول على خطوط الطول والعرض';
	@override String get notLoggedIn => 'لم تسجّل الدخول';
	@override String get notBad => 'ليس سيئاً';
	@override String get notBound => 'غير مرتبط';
	@override String get notFilled => 'غير مملوء';
	@override String get notInstallAnyMapApp => 'لم تقم بتثبيت أي تطبيق خريطة';
	@override String get notReceiveCoeQ => 'لم تستلم رمز التحقق؟';
	@override String get notSet => 'لم يتم التعيين';
	@override String get notTurnedLocationService => 'لم تقم بتشغيل خدمة الموقع';
	@override String get nowNewVersion => 'لم يتم اكتشاف إصدار جديد';
	@override String get offlineNotification => 'إشعار عدم الاتصال';
	@override String get operationFailedAgainLater => 'فشلت العملية، يرجى المحاولة مرة أخرى لاحقاً';
	@override String get pauseDownloading => 'إيقاف التنزيل مؤقتاً';
	@override String get peerNoResponse => 'لا يوجد رد من الطرف الآخر...';
	@override String get permissionAcquisitionFailed => 'فشل الحصول على الإذن';
	@override String get personalCard => 'بطاقة شخصية';
	@override String get personalInformation => 'معلومات شخصية';
	@override String get pinCodeFillTips => 'يرجى ملء جميع المربعات';
	@override String get profileSettings => 'إعدادات الملف الشخصي';
	@override String get reEdit => 'إعادة التعديل';
	@override String get regionSearchHint => 'البحث باسم المنطقة';
	@override String regionSelectedLevelHint({required Object region, required Object level}) => 'المحدد: ${region} (المستوى ${level}). يمكنك الإنهاء الآن أو متابعة التحديد لمستوى أدق.';
	@override String get releaseFingerCancelSending => 'اترك إصبعك لإلغاء الإرسال';
	@override String get removeContactFromTag => 'إزالة جهة الاتصال من العلامة';
	@override String get removeMember => 'إزالة العضو';
	@override String get atMentionYouTag => '[@أنت] ';
	@override String get atMentionLeftMember => '@عضو غادر';
	@override String get muteNotifications => 'كتم الإشعارات';
	@override String get muteNotificationsHint => 'عند التفعيل لن تصلك تنبيهات الرسائل الجديدة، لكن يمكنك رؤية غير المقروء في قائمة المحادثات';
	@override String get revokeExpired => 'مرّت أكثر من دقيقتين، لا يمكن السحب';
	@override String get quickReplyAddTitle => 'رد سريع جديد';
	@override String get quickReplyEditTitle => 'تعديل رد سريع';
	@override String get removeAdmin => 'إزالة الإشراف';
	@override String get setAdminConfirm => 'هل تريد تعيين هذا العضو مشرفًا؟';
	@override String get removeAdminConfirm => 'هل تريد إزالة الإشراف من هذا العضو؟';
	@override String get unmuteMemberConfirm => 'هل تريد إلغاء كتم هذا العضو؟';
	@override String get kickMemberConfirm => 'إزالة هذا العضو من المجموعة؟';
	@override String get setAdminSuccess => 'تم تعيين المشرف';
	@override String get setAdminFailed => 'تعذّر تعيين المشرف';
	@override String get removeAdminSuccess => 'تمت إزالة الإشراف';
	@override String get removeAdminFailed => 'تعذّرت إزالة الإشراف';
	@override String get muteMemberSuccess => 'تم كتم العضو';
	@override String get muteMemberFailed => 'تعذّر كتم العضو';
	@override String get unmuteMemberSuccess => 'تم إلغاء الكتم';
	@override String get unmuteMemberFailed => 'تعذّر إلغاء الكتم';
	@override String get kickMemberSuccess => 'تمت إزالة العضو';
	@override String get kickMemberFailed => 'تعذّرت إزالة العضو';
	@override String get notMuted => 'غير مكتوم';
	@override String get muteDuration => 'مدة الكتم';
	@override String get muteDuration1hour => 'ساعة واحدة';
	@override String get muteDuration1day => 'يوم واحد';
	@override String get muteDuration7days => '7 أيام';
	@override String get muteDuration5min => '5 دقائق';
	@override String get muteDuration10min => '10 دقائق';
	@override String get muteDuration30min => '30 دقيقة';
	@override String get muteDuration30days => '30 يوماً';
	@override String muteUnitSeconds({required Object count}) => '${count} ثانية';
	@override String get throttleWarning => 'محاولات كثيرة جداً، حاول لاحقاً';
	@override String throttleRetryAfter({required Object seconds}) => 'محاولات كثيرة جداً، حاول بعد ${seconds} ثانية';
	@override String get mutedCannotSend => 'لا يمكن إرسال الرسائل أثناء الكتم';
	@override String get resetFilters => 'إعادة تعيين التصفية';
	@override String get saveQrCode => 'حفظ رمز QR';
	@override String get saveSuccess => 'تم الحفظ بنجاح';
	@override String get scanQrcodeAddFriend => 'امسح رمز QR أعلاه لإضافتني كصديق';
	@override String get search => 'بحث';
	@override String get searchScope => 'نطاق البحث';
	@override String get searchAll => 'كل الرسائل';
	@override String get searchChatContent => 'البحث في محتوى الدردشة';
	@override String get searchChatRecord => 'البحث في سجل الدردشة';
	@override String get searchError => 'خطأ في البحث';
	@override String get searchHint => 'أدخل كلمات مفتاحية للبحث عن الرسائل';
	@override String get searchHistory => 'سجل البحث';
	@override String get searchLocation => 'البحث عن موقع';
	@override String get searchMessagesHint => 'ابحث في محتوى الدردشة';
	@override String get searchNoFound => 'نتائج البحث فارغة :(';
	@override String get searchNoResults => 'لا توجد نتائج بحث';
	@override String get noSearchHistory => 'لا يوجد سجل بحث';
	@override String get searchResults => 'نتائج البحث';
	@override String get selectAll => 'تحديد الكل';
	@override String get selectContacts => 'اختيار جهات الاتصال';
	@override String get selectedRegion => 'المنطقة المحددة';
	@override String get sendMsgNotFriendTips => 'قام الطرف الآخر بتمكين التحقق من الصداقة، لست صديقاً له بعد. يرجى إرسال طلب التحقق من الصداقة أولاً، وبعد أن يوافق الطرف الآخر، يمكنك الدردشة.';
	@override String get share => 'مشاركة';
	@override String get slideUpCancelSending => 'اسحب إصبعك للأعلى لإلغاء الإرسال';
	@override String get storagePermissionNotObtained => 'لم يتم الحصول على إذن التخزين';
	@override String get submittedAt => 'تم الإرسال في';
	@override String get sureDeleteData => 'هل أنت متأكد من الحذف؟ لا يمكن التراجع عن الحذف.';
	@override String get sureDeleteGroupChatRecord => 'هل أنت متأكد من حذف سجل المجموعة؟';
	@override String get switchEnvironment => 'تبديل البيئة';
	@override String timeDaysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n,
		one: 'منذ يوم واحد',
		two: 'منذ يومين',
		few: 'منذ ${n} أيام',
		many: 'منذ ${n} يومًا',
		other: 'منذ ${n} يوم',
	);
	@override String timeHoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n,
		one: 'منذ ساعة واحدة',
		two: 'منذ ساعتين',
		few: 'منذ ${n} ساعات',
		many: 'منذ ${n} ساعةً',
		other: 'منذ ${n} ساعة',
	);
	@override String get timeJustNow => 'الآن';
	@override String timeMinutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n,
		one: 'منذ دقيقة واحدة',
		two: 'منذ دقيقتين',
		few: 'منذ ${n} دقائق',
		many: 'منذ ${n} دقيقةً',
		other: 'منذ ${n} دقيقة',
	);
	@override String get tipConnectDesc => 'لا يوجد اتصال بالشبكة';
	@override String tipConnectDescWithParen({required Object param}) => '(${param})';
	@override String tipDeleteContact({required Object param}) => 'حذف جهة الاتصال "${param}"، وحذف سجل الدردشة مع جهة الاتصال هذه في نفس الوقت';
	@override String tipDeviceSpace({required Object param1, required Object param2}) => 'تحتل ${param1}% من مساحة تخزين الجهاز (${param2})';
	@override String get tipDraft => 'مسودة';
	@override String get tipFailed => 'فشلت العملية!';
	@override String get tipSuccess => 'تمت العملية بنجاح!';
	@override String get tipTips => 'تلميح';
	@override String get titleContact => 'جهات الاتصال';
	@override String get today => 'اليوم';
	@override String get unknown => 'غير معروف';
	@override String get unknownMessage => 'رسالة غير معروفة';
	@override String get updateLog => 'سجل التحديث';
	@override String get updateNow => 'التحديث الآن';
	@override String get uploading => 'جارٍ الرفع';
	@override String get uploadSuccess => 'تم الرفع';
	@override String get uploadFailed => 'تعذّر الرفع';
	@override String get userDataTips => 'يحتوي على الملفات الضرورية لتشغيل التطبيق، وجميع بيانات السجل مثل رسائل الدردشة وعلاقات الأصدقاء.';
	@override String get userDisabledOrDeleted => 'تم تعطيل المستخدم أو حذفه';
	@override String get userNotExist => 'المستخدم غير موجود';
	@override String get version => 'الإصدار';
	@override String get videoCall => 'مكالمة فيديو';
	@override String get viewAllGroupMember => 'عرض جميع أعضاء المجموعة';
	@override String get voiceCall => 'مكالمة صوتية';
	@override String get groupCall => 'مكالمة جماعية';
	@override String get callDisconnected => 'انقطعت المكالمة';
	@override String get connecting => 'جارٍ الاتصال…';
	@override String get voiceInputNotImplemented => 'ميزة الإدخال الصوتي غير متاحة بعد';
	@override String get waitingDownload => 'في انتظار التنزيل';
	@override String get waitingPeerAccept => 'في انتظار قبول الطرف الآخر...';
	@override String get warning => 'تحذير:';
	@override String get webpageLoading => 'جارٍ تحميل صفحة الويب...';
	@override String get yesterday => 'أمس';
	@override String get confirmRemoveFromDenylist => 'هل أنت متأكد من إزالة هذا المستخدم من القائمة السوداء؟';
	@override String get buttonRemove => 'إزالة';
	@override String get removedFromDenylist => 'تمت الإزالة من القائمة السوداء';
	@override String get newEmailAddress => 'عنوان بريد إلكتروني جديد';
	@override String get emailAddress => 'عنوان البريد الإلكتروني';
	@override String get enterEmailAddress => 'يرجى إدخال عنوان البريد الإلكتروني';
	@override String get getVerificationCode => 'الحصول على رمز التحقق';
	@override String get confirmChange => 'تأكيد التغيير';
	@override String get verificationCodeSentToEmail => 'سيتم إرسال رمز التحقق إلى هذا البريد الإلكتروني، يرجى إكمال التحقق خلال فترة الصلاحية';
	@override String get verificationCodeSentToMobile => 'سيتم إرسال رمز التحقق إلى هذا الهاتف، يرجى إكمال التحقق خلال فترة الصلاحية';
	@override String get sendFailed => 'فشل الإرسال';
	@override String get forceOffline => 'إيقاف الاتصال';
	@override String get forceDeviceOffline => 'إيقاف اتصال هذا الجهاز';
	@override String get forceDeviceOfflineConfirm => 'سيتم إرسال أمر إيقاف الاتصال إلى هذا الجهاز، هل تريد المتابعة؟';
	@override String get confirmForceOffline => 'تأكيد إيقاف الاتصال';
	@override String get forceOfflineCommandSent => 'تم إرسال أمر إيقاف الاتصال';
	@override String get feedbackSlogan => 'اقتراحاتك هي الدافع لتحسيناتنا';
	@override String get newFeedback => 'ملاحظة جديدة';
	@override String get feedbackHistory => 'سجل الملاحظات';
	@override String get confirmDelete => 'تأكيد الحذف';
	@override String get verificationCode => 'رمز التحقق';
	@override String get feedbackContent => 'محتوى الملاحظات';
	@override String get officialReply => 'الرد الرسمي';
	@override String get setPasswordSecurityTips => 'لتحسين أمان الحساب ومنع عدم القدرة على تسجيل الدخول بسبب عدم القدرة على الحصول على رمز التحقق، يرجى تعيين كلمة مرور تسجيل الدخول.';
	@override String get locationHidden => 'تم إخفاء موقعك';
	@override String get locationVisible => 'تم عرض موقعك';
	@override String get noNearbyPeople => 'لا يوجد أشخاص قريبون';
	@override String get clickSearchButtonToFind => 'انقر على زر البحث أعلاه للعثور على أشخاص قريبين';
	@override String get operationFailed => _root.common.error;
	@override String get featureInDevelopment => 'الميزة قيد التطوير...';
	@override String get addedToDenylist => 'تمت الإضافة إلى القائمة السوداء';
	@override String get groupAnnouncementPublish => 'نشر إعلان';
	@override String get pleaseEnterAnnouncementContent => 'يرجى إدخال محتوى الإعلان';
	@override String get selectExpirationDateOptional => 'اختيار تاريخ انتهاء الصلاحية (اختياري)';
	@override String get groupAnnouncementDeleteConfirm => 'هل أنت متأكد من حذف هذا الإعلان؟';
	@override String get groupAnnouncementDelete => 'حذف';
	@override String get groupAnnouncementLoadFailed => 'تعذّر تحميل الإعلان، حاول لاحقاً';
	@override String get groupAnnouncementPublishFailed => 'تعذّر نشر الإعلان';
	@override String get groupAnnouncementPublishSuccess => 'تم نشر الإعلان';
	@override String get groupAnnouncementDeleteFailed => 'تعذّر حذف الإعلان';
	@override String get groupAnnouncementDeleteSuccess => 'تم حذف الإعلان';
	@override String get privacyClearChatHistory => 'مسح سجل الدردشة';
	@override String get privacyClearChatHistoryConfirm => 'هل أنت متأكد من مسح جميع سجلات الدردشة؟ هذا الإجراء لا يمكن التراجع عنه.';
	@override String get privacyLogoutAccountConfirm => 'هل أنت متأكد من إلغاء الحساب؟ سيتم حذف حسابك وجميع بياناتك بشكل دائم، ولا يمكن التراجع عن هذا الإجراء.';
	@override String get privacySettings => 'إعدادات الخصوصية';
	@override String get searchSettings => 'إعدادات البحث';
	@override String get allowSearchByAccount => 'السماح بالبحث عبر الحساب';
	@override String get allowSearchByAccountDesc => 'يمكن للمستخدمين الآخرين العثور عليك من خلال حسابك';
	@override String get allowAddByPhone => 'السماح بالإضافة عبر رقم الهاتف';
	@override String get allowAddByPhoneDesc => 'يمكن للمستخدمين الآخرين إضافتك كصديق من خلال رقم هاتفك';
	@override String get allowAddByQR => 'السماح بالإضافة عبر رمز QR';
	@override String get allowAddByQRDesc => 'يمكن للمستخدمين الآخرين إضافتك كصديق من خلال مسح رمز QR الخاص بك';
	@override String get statusSettings => 'إعدادات الحالة';
	@override String get showOnlineStatus => 'عرض الحالة عبر الإنترنت';
	@override String get showOnlineStatusDesc => 'عند الإيقاف، لا يمكن للأصدقاء رؤية حالتك عبر الإنترنت أو آخر وقت ظهور؛ توصيل الرسائل لا يتأثر';
	@override String get allowNearbyVisible => 'مرئي للأشخاص القريبين';
	@override String get dataSettings => 'إعدادات البيانات';
	@override String get clearChatRecords => 'مسح سجلات الدردشة';
	@override String get clearChatRecordsDesc => 'مسح جميع سجلات الدردشة، هذا الإجراء لا يمكن التراجع عنه';
	@override String get deleteAccountAction => 'إلغاء الحساب';
	@override String get deleteAccountActionDesc => 'حذف الحساب وجميع البيانات بشكل دائم، هذا الإجراء لا يمكن التراجع عنه';
	@override String get chatHistoryCleared => 'تم مسح سجل الدردشة';
	@override String get chatDeleteMessage => 'حذف الرسالة';
	@override String get chatCopy => 'نسخ';
	@override String get chatSaveImage => 'حفظ الصورة';
	@override String get chatDeleteLocalOnly => 'حذف محلي فقط';
	@override String get chatDeleteFailed => 'فشل الحذف';
	@override String get chatNetworkErrorDeleteLocal => 'فشل الاتصال بالشبكة، هل تريد حذف الرسائل المحلية فقط؟';
	@override String get chatDeleteConfirm => 'هل أنت متأكد من حذف هذه الرسالة؟ لا يمكن التراجع عن هذا الإجراء.';
	@override String get chatDeleteOnlyLocal => 'حذف من جانبك فقط، لا يزال مرئياً للطرف الآخر';
	@override String get chatDeleteAll => 'حذف من محادثات الجميع، لا يمكن التراجع';
	@override String get chatInitFailed => 'فشل تهيئة الدردشة';
	@override String get cameraShootFailed => 'فشل التقاط الصورة';
	@override String get cameraCapture => 'الكاميرا';
	@override String get cameraModePhoto => 'صورة';
	@override String get cameraModeVideo => 'فيديو';
	@override String get cameraRetake => 'إعادة التصوير';
	@override String get cameraUse => 'استخدام';
	@override String get cameraNoDevice => 'لا توجد كاميرا متاحة';
	@override String get avatarEditAvatar => 'تعديل الصورة الرمزية';
	@override String get backgroundUseCustomColor => 'استخدام لون مخصص';
	@override String get backgroundOnlySolidColor => 'ينطبق على الخلفية الصلبة فقط';
	@override String get backgroundSelectColor => 'اختيار اللون';
	@override String get profileShareProfile => 'مشاركة الملف الشخصي';
	@override String get tagClearAllConfirm => 'هل أنت متأكد من مسح جميع العلامات؟';
	@override String get tagClearAll => 'تأكيد المسح';
	@override String get audioPlayFailed => 'فشل التشغيل';
	@override String forcedOfflineByDevice({required Object device}) => 'تم تسجيل الخروج إجبارياً من الجهاز 【${device}】';
	@override String get loadingTagDataFailed => 'فشل تحميل بيانات العلامات';
	@override String get pleaseEnterContent => 'يرجى إدخال المحتوى';
	@override String get comingSoon => 'قريباً';
	@override String get backgroundTransparency => 'شفافية الخلفية';
	@override String get defaultBackground => 'الخلفية الافتراضية';
	@override String get solidColorBackground => 'خلفية صلبة';
	@override String get selectImageFailed => 'فشل اختيار الصورة';
	@override String get locationSelectNotImplemented => 'ميزة اختيار الموقع غير متاحة بعد';
	@override String get selectLocationFailed => 'فشل اختيار الموقع';
	@override String get sendCardNotImplemented => 'ميزة إرسال بطاقة العمل غير متاحة بعد';
	@override String get voiceSendFailed => 'فشل إرسال الصوت';
	@override String get featureNotImplemented => 'الميزة غير متاحة بعد';
	@override String get sendCollectionNotImplemented => 'ميزة إرسال المفضلة غير متاحة بعد';
	@override String get fileOpenNotImplemented => 'ميزة فتح الملف غير متاحة بعد';
	@override String get fileShareNotImplemented => 'ميزة مشاركة الملف غير متاحة بعد';
	@override String get retrySuccess => 'نجحت إعادة المحاولة';
	@override String get deleteSuccess => 'نجح الحذف';
	@override String get localDeleteSuccess => 'نجح الحذف المحلي';
	@override String get localDeleteFailed => 'فشل الحذف المحلي';
	@override String get revokeSuccess => 'نجح السحب';
	@override String get editContentCannotBeEmpty => 'لا يمكن أن يكون محتوى التعديل فارغاً';
	@override String get editSuccess => 'نجح التعديل';
	@override String get enabled => 'مُمكَّن';
	@override String get disabled => 'مُعطّل';
	@override String get fontSizeSettingUpdated => 'تم تحديث إعدادات حجم الخط';
	@override String get fontSizeSetting => 'إعدادات حجم الخط';
	@override String get fontTooSmallMayAffect => 'الخط صغير جداً، قد يؤثر على القراءة';
	@override String get dragSliderAdjustFontSize => 'اسحب شريط التمرير لضبط حجم الخط';
	@override String get personalInfo => 'معلومات شخصية';
	@override String get nicknameNotSet => 'لم يتم تعيين اللقب';
	@override String get basicInfo => 'معلومات أساسية';
	@override String get contactInfo => 'معلومات الاتصال';
	@override String get editTags => 'تعديل العلامات';
	@override String get quickActions => 'إجراءات سريعة';
	@override String get noNewFriendRequests => 'لا توجد طلبات صداقة جديدة';
	@override String get pleaseEnterVerificationMessage => 'يرجى إدخال رسالة التحقق';
	@override String get unknownRegion => 'منطقة غير معروفة';
	@override String get noCommonGroups => 'لا توجد مجموعات مشتركة';
	@override String get noMoreInfo => 'لا توجد معلومات إضافية';
	@override String get verificationMessage => 'رسالة التحقق';
	@override String burnEnabledMessage({required Object duration}) => 'عند التمكين: تُدمّر الرسالة تلقائياً بعد قراءتها ${duration}';
	@override String get burnDisabledMessage => 'عند التعطيل: لن تُدمّر الرسالة تلقائياً';
	@override String get noGroupAnnouncement => 'لا يوجد إعلان مجموعة';
	@override String get featureComingSoon => 'الميزة قادمة قريباً';
	@override String get understood => 'فهمت';
	@override String get noProblem => 'لا مشكلة';
	@override String get onMyWay => 'قادم الآن';
	@override String get operationOptions => 'خيارات العملية';
	@override String get copyTextContent => 'نسخ محتوى النص';
	@override String get shareWithOtherFriends => 'مشاركة مع أصدقاء آخرين';
	@override String get addTagsToFavorites => 'إضافة علامات للمفضلة';
	@override String get addRemarkToFavorites => 'إضافة ملاحظة للمفضلة';
	@override String get deleteThisCollection => 'حذف هذه المفضلة';
	@override String get changeSuccess => 'نجح التعديل';
	@override String get lengthOk => 'الطول صحيح';
	@override String get confirmNewPassword => 'تأكيد كلمة المرور الجديدة';
	@override String get validationPassed => 'نجح التحقق';
	@override String get momentsContentHint => 'شارك شيئاً...';
	@override String get momentsAddMedia => 'إضافة وسائط';
	@override String get momentsAllowUidsLabel => 'قائمة UID المسموح لهم (مفصولة بفواصل)';
	@override String get momentsNoData => 'لا توجد منشورات';
	@override String get momentsDeleteConfirm => 'حذف هذا المنشور؟';
	@override String get momentsDeleteCommentConfirm => 'حذف هذا التعليق؟';
	@override String get momentsNotFound => 'المنشور غير موجود أو لا يمكن عرضه';
	@override String get momentsContentOrMediaRequired => 'أدخل نصاً أو أضف وسائط';
	@override String get momentsPublishFailed => 'تعذّر النشر';
	@override String get momentsAllowComment => 'السماح بالتعليقات';
	@override String get momentsNoComments => 'لا تعليقات';
	@override String get momentsCommentFailed => 'تعذّر إضافة التعليق، حاول لاحقاً';
	@override String get momentsDeleteFailed => 'تعذّر الحذف، حاول لاحقاً';
	@override String get momentsReportSubmitted => 'تم إرسال الإبلاغ';
	@override String get momentsReportFailed => 'تعذّر الإبلاغ، حاول لاحقاً';
	@override String get momentReportReasonSpam => 'مزعج أو إعلانات';
	@override String get momentReportReasonHarassment => 'مضايقة';
	@override String get momentReportReasonPorn => 'محتوى إباحي';
	@override String get momentReportReasonFraud => 'احتيال';
	@override String get momentReportReasonInfringement => 'انتهاك حقوق النشر';
	@override String get momentReportReasonOther => 'أخرى';
	@override String get momentReportReasonPrompt => 'اختر السبب';
	@override String get momentsLoadMoreComments => 'المزيد من التعليقات';
	@override String get momentsUploadFailed => 'تعذّر رفع الوسائط، حاول لاحقاً';
	@override String get saveFailed => 'فشل الحفظ';
	@override String get confirm => 'تأكيد';
	@override String get success => 'نجح';
	@override String get personalDisplay => 'عرض شخصي';
	@override String get personalSignature => 'التوقيع الشخصي';
	@override String get personalBackground => 'الخلفية الشخصية';
	@override String get expression => 'رموز تعبيرية';
	@override String get extendedInfo => 'معلومات موسعة';
	@override String get profession => 'المهنة';
	@override String get shareFailed => 'تعذّرت المشاركة';
	@override String exportSuccessThenCopiedToClipboard({required Object param}) => 'تم تصدير الملف الشخصي بتنسيق ${param} ونسخه إلى الحافظة';
	@override String get setRegion => 'تعيين المنطقة';
	@override String get deleteOperationAbnormal => 'استثناء في عملية الحذف، يرجى المحاولة مرة أخرى';
	@override String get revoking => 'جارٍ السحب...';
	@override String get editing => 'جارٍ التعديل...';
	@override String get messageIdCannotBeEmpty => 'معرف الرسالة فارغ، لا يمكن العمل';
	@override String get startRevokeMessageFlow => 'بدء عملية سحب الرسالة';
	@override String get revokeMessageTracking => 'تتبع سحب الرسالة';
	@override String get useNewActionMechanism => 'استخدام آلية action الجديدة';
	@override String get revokeMessageSendResult => 'نتيجة إرسال سحب الرسالة';
	@override String get revokeRequestSendComplete => 'تم إرسال طلب السحب';
	@override String get revokeFailed => 'فشل السحب';
	@override String get revokeMessageException => 'استثناء سحب الرسالة';
	@override String get revokeOperationAbnormal => 'استثناء في عملية السحب';
	@override String get startEditMessageFlow => 'بدء عملية تعديل الرسالة';
	@override String get editMessageTracking => 'تتبع تعديل الرسالة';
	@override String get newContent => 'محتوى جديد';
	@override String get editMessageSendResult => 'نتيجة إرسال تعديل الرسالة';
	@override String get editRequestSendComplete => 'تم إرسال طلب التعديل';
	@override String get editFailed => 'فشل التعديل';
	@override String get editMessageException => 'استثناء تعديل الرسالة';
	@override String get editOperationAbnormal => 'استثناء في عملية التعديل';
	@override String get error => 'خطأ';
	@override String get cannotOpenWebpage => 'لا يمكن فتح صفحة الويب';
	@override String get selectImageFailedWithError => 'فشل اختيار الصورة';
	@override String get reactionAdded => 'تمت إضافة رد فعل';
	@override String get reactionCancelled => 'تم إلغاء رد الفعل';
	@override String get retryFailedPleaseCheckNetwork => 'فشلت إعادة المحاولة، يرجى التحقق من اتصال الشبكة';
	@override String get retryAbnormal => 'استثناء في إعادة المحاولة';
	@override String get deleteFailedPleaseTryAgain => 'فشل الحذف، يرجى المحاولة مرة أخرى';
	@override String get deleteFailedPleaseCheckNetwork => 'فشل الحذف، يرجى التحقق من اتصال الشبكة';
	@override String get seconds => 'ثانية';
	@override String get settingFailedPleaseTryAgain => 'فشل التعيين، يرجى المحاولة مرة أخرى';
	@override String partialDeleteSuccess({required Object success, required Object fail}) => 'نجح الحذف الجزئي: ${success} نجح، ${fail} فشل';
	@override String get recordingCancelled => 'تم إلغاء التسجيل';
	@override String get pullOfflineMessagesFailed => 'فشل سحب الرسائل غير المتصلة';
	@override String get pullOfflineMessagesAbnormal => 'استثناء سحب الرسائل غير المتصلة';
	@override String get logoutRequestFailedPleaseCheckNetwork => 'فشل طلب تسجيل الخروج، يرجى التحقق من اتصال الشبكة';
	@override String get permissionOnlySupportAndroidAndIos => 'Permission يدعم Android و IOS فقط';
	@override String get retryingSend => 'جارٍ إعادة الإرسال...';
	@override String get quickReplyOk => 'حسناً';
	@override String get quickReplyOkThanks => 'حسناً، شكراً';
	@override String get noDetailedInfo => 'لم يقم هذا المستخدم بتعيين توقيع شخصي أو تفاصيل أخرى';
	@override String get noNewRegisteredUsers => 'لا يوجد مستخدمون جدد مسجلون حالياً يرجى العودة لاحقاً للعرض';
	@override String get newRegisteredUsersTip => 'يعرض هذا المستخدمون المسجلون مؤخراً، يمكنك إضافتهم كأصدقاء بنشاط';
	@override String get notificationFriendRequest => 'طلب صداقة';
	@override String notificationFriendRequestBody({required Object requesterName}) => '${requesterName} يريد إضافتك صديقاً';
	@override String get notificationGroupInvite => 'دعوة لمجموعة';
	@override String notificationGroupInviteBody({required Object inviterName, required Object groupName}) => '${inviterName} يدعوك للانضمام إلى مجموعة ${groupName}';
	@override String get youRevokedMessage => 'قمت بسحب رسالة';
	@override String get otherRevokedMessage => 'قام الطرف الآخر بسحب رسالة';
	@override String get networkFailureTryAgain => 'فشل الشبكة، يرجى المحاولة مرة أخرى!';
	@override String get networkNotAvailable => 'الشبكة غير متاحة حالياً.';
	@override String get pleaseCheckNetworkConnection => 'يرجى التحقق من اتصال الشبكة الخاص بك.';
	@override String lastSeenMinutesAgo({required num n}) => _root.common.timeMinutesAgo(n: n);
	@override String lastSeenHoursAgo({required num n}) => _root.common.timeHoursAgo(n: n);
	@override String lastSeenDaysAgo({required num n}) => _root.common.timeDaysAgo(n: n);
	@override String get fontSettings => _root.common.fontSizeSetting;
	@override String get noFavoritesYet => 'لا توجد مفضلات بعد، اذهب لإضافة بعض الرسائل المثيرة للاهتمام إلى المفضلة';
	@override String get fontPreviewText => 'هذا محتوى النص الرئيسي، يمكنك هنا رؤية تأثير أحجام الخطوط المختلفة.';
	@override String get smaller => 'أصغر';
	@override String currentFontScale({required Object param1, required Object param2}) => 'الحالي: ${param1} ${param2}%';
	@override String groupAnnouncementExpiry({required Object time}) => 'صالح حتى: ${time}';
	@override String get groupAlbumCreateFailed => 'تعذّر الإنشاء، حاول لاحقاً';
	@override String get groupAlbumDeleteTitle => 'حذف ألبوم المجموعة';
	@override String groupAlbumDeleteConfirm({required Object name}) => 'حذف الألبوم «${name}»؟';
	@override String get groupAlbumDeleted => 'تم حذف الألبوم';
	@override String get groupAlbumDeleteFailed => 'تعذّر الحذف، حاول لاحقاً';
	@override String get groupAlbumRenameFailed => 'تعذّر التحديث، حاول لاحقاً';
	@override String get groupAlbumUploadTooltip => 'رفع صورة';
	@override String get groupAlbumDeleteTooltip => 'حذف الألبوم';
	@override String get groupAlbumNoAlbum => 'لا توجد ألبومات';
	@override String get groupAlbumPhotoReadFailed => 'تعذّرت قراءة الصورة، أعد المحاولة';
	@override String get groupAlbumPhotoUploaded => 'تم رفع الصورة';
	@override String get groupAlbumPhotoUploadFailed => 'تعذّر رفع الصورة، حاول لاحقاً';
	@override String groupAlbumUploadRetryFailed({required Object count}) => 'إعادة محاولة رفع ${count} صورة فشلت';
	@override String groupAlbumPhotoUploadedPartial({required Object success, required Object fail}) => 'تم رفع ${success}، فشل ${fail}';
	@override String get groupAlbumCreateTooltip => 'إنشاء ألبوم';
	@override String get groupAlbumPhotoBatchDeleteTitle => 'حذف الصور';
	@override String groupAlbumPhotoBatchDeleteConfirm({required Object count}) => 'حذف الصور المحددة (${count})؟';
	@override String get groupAlbumPhotoDeleteFailed => 'تعذّر الحذف، حاول لاحقاً';
	@override String groupAlbumPhotoDeletedAll({required Object count}) => 'تم حذف ${count} صورة';
	@override String groupAlbumPhotoDeletedPartial({required Object success, required Object fail}) => 'تم حذف ${success}، تعذّر حذف ${fail}';
	@override String get groupAlbumPhotoDeleteTitle => 'حذف صورة';
	@override String get groupAlbumPhotoDeleteConfirm => 'حذف هذه الصورة؟';
	@override String get groupAlbumPhotoDeleted => 'تم حذف الصورة';
	@override String get groupAlbumPhotoBatchDeleteTooltip => 'حذف المحدد';
	@override String get groupAlbumPhotoExitSelection => 'إنهاء التحديد';
	@override String get groupAlbumPhotoOpenFailed => 'تعذّر فتح رابط الصورة';
	@override String get groupAlbumPhotoNotFound => 'الصورة غير موجودة أو محذوفة';
	@override String get groupAlbumPhotoOpenExternal => 'فتح داخل التطبيق';
	@override String get groupAlbumPhotoCoverUpdated => 'تم تعيينها كغلاف للألبوم';
	@override String get groupAlbumPhotoCoverFailed => 'تعذّر تعيين الغلاف، حاول لاحقاً';
	@override String get groupAlbumPhotoNext => 'التالي';
	@override String get groupAlbumPhotoResolution => 'الدقة';
	@override String get groupAlbumPhotoUploader => 'رفعها';
	@override String get sectionDisplay => 'العرض';
	@override String get sectionTheme => 'السمة';
	@override String get selectLanguage => 'اختيار اللغة';
	@override String get completionSuggestions => 'اقتراحات التحسين:';
	@override String get sectionGeneral => 'عام';
	@override String get sectionPrivacySecurity => 'الخصوصية والأمان';
	@override String get sectionHelpAbout => 'مساعدة وحول';
	@override String get msgOnlyVisibleToParties => 'الرسائل مرئية للمرسل والمستلم فقط';
	@override String get msgNotEncrypted => 'تُرسل الرسائل دون تشفير';
	@override String unreadCount({required Object count}) => '${count} غير مقروءة';
	@override String durationMinutes({required Object count}) => '${count} دقيقة';
	@override String durationSeconds({required Object count}) => '${count} ثانية';
	@override String get rechargeAmountError => 'أدخل مبلغاً بين 0.01 و10000 يوان';
	@override String get rechargeSuccess => 'تم الشحن';
	@override String get rechargeConfirm => 'تأكيد الشحن';
	@override String get transactionHistory2 => 'سجل العمليات';
	@override String get noTransactionHistory => 'لا توجد عمليات';
	@override String get transactionTypeIncome => 'شحن';
	@override String get transactionTypeExpense => 'مصروفات';
	@override String get sectionLoginCredentials => 'بيانات الدخول';
	@override String get channelInvitations => 'دعوات القناة';
	@override String get acceptInvitationFailed => 'تعذّر قبول الدعوة';
	@override String get rejectInvitationFailed => 'تعذّر رفض الدعوة';
	@override String get invitationAccepted => 'تم قبول الدعوة';
	@override String get invitationRejected => 'تم رفض الدعوة';
	@override String get invitationStatusPending => 'قيد الانتظار';
	@override String get invitationStatusAccepted => 'مقبولة';
	@override String get invitationStatusRejected => 'مرفوضة';
	@override String get invitationStatusExpired => 'منتهية';
	@override String get invitationStatusCancelled => 'ملغاة';
	@override String get invitationStatusUnknown => 'غير معروف';
	@override String get noReceivedInvitations => 'لا توجد دعوات مستلمة';
	@override String get noSentInvitations => 'لا توجد دعوات مرسلة';
	@override String get processingDots => 'جارٍ المعالجة...';
	@override String get purchaseFailed => 'تعذّر الشراء، حاول لاحقاً';
	@override String get purchaseSuccess => 'تم الشراء';
	@override String get insufficientBalanceTitle => 'رصيد غير كافٍ';
	@override String insufficientBalanceContent({required Object currency, required Object balance, required Object price}) => 'رصيدك الحالي ${currency} ${balance}، المطلوب ${currency} ${price}. اشحن رصيدك أولاً.';
	@override String get goRecharge => 'اشحن الرصيد';
	@override String get noOrders => 'لا توجد طلبات';
	@override String get orderDetailLoadFailed => 'تعذّر تحميل الطلب';
	@override String orderNoLabel({required Object no}) => 'رقم الطلب: ${no}';
	@override String get orderStatusCancelled => 'ملغى';
	@override String get orderStatusUnknown => 'غير معروف';
	@override String get fileOpenFailed => 'تعذّر فتح هذا الملف';
	@override String get e2eeLocalBackup => 'نسخة محلية احتياطية';
	@override String get e2eeLocalBackupDesc => 'تصدير نسخة مشفّرة إلى الجهاز أو السحابة';
	@override String get e2eeDeleteKey => 'حذف المفتاح';
	@override String get e2eeDeleteKeyDesc => 'حذف المفتاح من الجهاز (لا يمكن استعادته)';
	@override String get e2eeCurrentKeyInfo => 'المفتاح الحالي';
	@override String get e2eeE2EEEnabled => 'التشفير من طرف إلى طرف مفعّل';
	@override String get e2eeNoKeyDetected => 'لم يُعثر على مفتاح E2EE';
	@override String get e2eeNoKeyDesc => 'عليك أولاً إنشاء زوج مفاتيح أو الاستعادة من نسخة احتياطية';
	@override String get e2eeAboutTitle => 'حول التشفير من طرف إلى طرف';
	@override String get e2eeInfoPoint1 => '• تُشفّر رسائلك قبل الإرسال، ولا يمكن للخادم رؤية المحتوى';
	@override String get e2eeInfoPoint2 => '• عند تغيير الجهاز أو حذف المفتاح قد لا يمكن فك الرسائل القديمة';
	@override String get e2eeInfoPoint3 => '• احرص على نسخ المفتاح احتياطياً بانتظام لتجنب فقدان البيانات';
	@override String get e2eeExportBackup => 'تصدير النسخة';
	@override String get e2eeExportBackupDesc => 'إنشاء نسخة احتياطية مشفّرة';
	@override String get e2eeImportBackup => 'استيراد النسخة';
	@override String get e2eeImportBackupDesc => 'استعادة المفتاح من نسخة احتياطية';
	@override String get e2eeGenerateKeyConfirm => 'إنشاء زوج مفاتيح E2EE جديد؟';
	@override String get e2eeWarnOldMessagesLost => '• لن يمكن فك الرسائل القديمة';
	@override String get e2eeWarnNeedNewBackup => '• ستحتاج إلى إنشاء نسخة احتياطية جديدة';
	@override String get e2eeConfirmGenerate => 'إنشاء';
	@override String get aiPlaintextConfirmTitle => 'محادثة غير مشفرة مع المساعد الذكي';
	@override String get aiPlaintextConfirmBody => 'الرسائل والمرفقات في هذه المحادثة ليست مشفرة طرفًا إلى طرف؛ يمكن للخادم قراءتها.';
	@override String get aiPlaintextConfirmNote => 'سيتذكر هذا الجهاز تأكيدك وسيعيد السؤال إذا تغيّرت هوية الطرف الآخر أو مفتاحه.';
	@override String get aiPlaintextConfirmOk => 'فهمت، إرسال';
	@override String get aiPlaintextConfirmCancel => 'إلغاء';
	@override String get e2eeDeleteKeyConfirm => 'حذف المفتاح الحالي؟';
	@override String get e2eeWarnCannotRestore => '• لا يمكن الاستعادة بعد الحذف';
	@override String get e2eeWarnAllMsgsLost => '• لن يمكن فك جميع رسائل E2EE';
	@override String get e2eeConfirmDelete => 'حذف';
	@override String get e2eeKeyGeneratedSuccess => 'تم إنشاء المفتاح';
	@override String e2eeDeviceIdInfo({required Object id}) => 'معرّف الجهاز: ${id}';
	@override String e2eeKeyIdInfo({required Object id}) => 'معرّف المفتاح: ${id}';
	@override String e2eeCreatedAtInfo({required Object time}) => 'تاريخ الإنشاء: ${time}';
	@override String get e2eeImportantNote => 'ملاحظة مهمة';
	@override String get e2eeWarnOldMayNotDecrypt => '• قد لا يمكن فك الرسائل القديمة';
	@override String get e2eeSuggestBackupNow => '• ننصح بتصدير النسخة فوراً';
	@override String get e2eeGoBackup => 'إنشاء نسخة';
	@override String get e2eeKeyGenerateFailed => 'تعذّر إنشاء المفتاح، أعد المحاولة';
	@override String get e2eeKeyDeleted => 'تم حذف المفتاح';
	@override String get e2eeDeleteFailed => 'تعذّر الحذف، أعد المحاولة';
	@override String get webFeatureNotification => 'إشعارات سطح المكتب';
	@override String get webFeatureNotificationDesc => 'تصلك تنبيهات الرسائل الجديدة حتى مع إغلاق الصفحة';
	@override String get webQRConfirmOnPhone => 'أكّد الدخول على هاتفك';
	@override String get webQRLoginFailed => 'تعذّر الدخول';
	@override String get webQRLoginSuccess => 'تم الدخول';
	@override String webQRExpiresIn({required Object seconds}) => 'ينتهي خلال ${seconds} ثانية';
	@override String get webQRStatusFailed => 'تعذّر الدخول، أعد المحاولة';
	@override String get webQRStatusSuccess => 'جارٍ التحويل...';
	@override String get webLoginEmptyError => 'أدخل الحساب وكلمة المرور';
	@override String get webQRGenerateFailed => 'تعذّر إنشاء رمز QR';
	@override String get webQRTokenInvalid => 'رمز الدخول غير صالح';
	@override String get e2eeErrNoRecipientKey => 'تعذّر الحصول على مفتاح جهاز الطرف الآخر، لم تُرسل الرسالة';
	@override String get e2eeDecryptFailed => 'تعذّر فك تشفير الرسالة';
	@override String get e2eeDecryptFailedReasons => 'لا يمكن فك تشفير هذه الرسالة. الأسباب المحتملة:';
	@override String get e2eeDecryptReasonOtherDevice => '• سجّلت الدخول على جهاز آخر';
	@override String get e2eeDecryptReasonKeyExpired => '• انتهت صلاحية مفتاح الجهاز';
	@override String get e2eeDecryptReasonDataCorrupt => '• تلف بيانات التطبيق';
	@override String get e2eeDecryptChooseSolution => 'اختر حلاً:';
	@override String get e2eeDecryptRecreateHint => 'ملاحظة: بعد إعادة الإنشاء، يحتاج الطرف الآخر إلى جلب مفتاحك الجديد؛ وقد لا يُعاد إرسال الرسائل المشفّرة التي لم تُسلَّم أثناء التغيير تلقائيًا. لا يتأثّر سجل الرسائل.';
	@override String get e2eePeerKeyChanged => 'تغيّر رمز الأمان لجهة الاتصال هذه (ربما أعاد تثبيت التطبيق أو غيّر الجهاز). إذا كان الأمان يهمّك، فتحقّق من هويته عبر قناة أخرى.';
	@override String get e2eeDecryptActionRecreateKey => 'إنشاء المفتاح من جديد (موصى به)';
	@override String get e2eeDecryptActionRelogin => 'إعادة تسجيل الدخول';
	@override String get e2eeDecryptActionRemindLater => 'ذكّرني لاحقاً';
	@override String get e2eeBackupExportTitle => 'تصدير نسخة E2EE';
	@override String get e2eeBackupPwdCantRecover => '• لا يمكن استرداد كلمة مرور النسخة، احفظها جيداً!';
	@override String get e2eeBackupStoreMultipleNote => '• يُفضّل حفظ النسخة في عدة أماكن آمنة (بريد، سحابة، فلاش)';
	@override String get e2eeBackupPwdLabel => 'كلمة مرور النسخة *';
	@override String get e2eeBackupPwdHint => '12 حرفاً على الأقل، أحرف كبيرة وصغيرة وأرقام ورموز';
	@override String get e2eeBackupConfirmPwdLabel => 'تأكيد كلمة المرور *';
	@override String get e2eeBackupConfirmPwdHint => 'أعد إدخال كلمة المرور';
	@override String get e2eeBackupNoteLabel => 'ملاحظة (اختياري)';
	@override String get e2eeBackupNoteHint => 'مثال: نسخة الهاتف الأساسي - يناير 2026';
	@override String get e2eeBackupPwdStrengthLabel => 'قوة كلمة المرور';
	@override String get e2eeBackupPwdWeak => 'ضعيفة - زِد التعقيد';
	@override String get e2eeBackupPwdMedium => 'متوسطة - زِد الطول أو التعقيد';
	@override String get e2eeBackupPwdStrong => 'قوية - مناسبة';
	@override String get e2eeBackupPwdVeryStrong => 'قوية جداً - آمنة';
	@override String get e2eeBackupGenerateBtn => 'إنشاء ملف النسخة';
	@override String get e2eeBackupFileGenerated => 'تم إنشاء ملف النسخة الاحتياطية!';
	@override String get e2eeBackupShareBtn => 'مشاركة عبر بريد/سحابة';
	@override String get e2eeBackupShareContent => 'هذا ملف نسخة احتياطية لمفاتيح Imboy E2EE. احفظه بأمان ولا تُطلع عليه أحداً.';
	@override String get e2eeBackupErrPwdMismatch => 'كلمتا المرور غير متطابقتين';
	@override String get e2eeBackupErrNoKeyData => 'تعذّر الحصول على بيانات المفتاح';
	@override String get e2eeBackupErrExportFailed => 'تعذّر التصدير، أعد المحاولة';
	@override String get e2eeBackupErrShareFailed => 'تعذّرت المشاركة، أعد المحاولة';
	@override String get e2eeBackupExportSuccessTitle => 'تم تصدير النسخة';
	@override String get e2eeBackupExportSuccessBody => 'تم إنشاء نسخة مفتاح E2EE بنجاح.';
	@override String get e2eeBackupImportantNoteColon => 'ملاحظة مهمة:';
	@override String get e2eeBackupKeepSafe => '• احفظ ملف النسخة وكلمة المرور بأمان';
	@override String get e2eeBackupStoreMultipleLoc => '• يُفضّل حفظ الملف في عدة أماكن آمنة';
	@override String get e2eeBackupPwdCantRecoverNote => '• لا يمكن استرداد كلمة المرور، احفظها جيداً';
	@override String get e2eeBackupImportTitle => 'استيراد نسخة E2EE';
	@override String get e2eeBackupImportGuide => 'تعليمات الاستيراد';
	@override String get e2eeBackupImportReplaceKey => '• بعد الاستيراد سيُستبدل مفتاح E2EE الحالي';
	@override String get e2eeBackupImportTrustedSource => '• تأكد أن الملف من مصدر موثوق';
	@override String get e2eeBackupSelectFile => 'اختيار ملف النسخة';
	@override String get e2eeBackupSelectFileHint => 'اختر ملف النسخة (.enc)';
	@override String get e2eeBackupInfoTitle => 'معلومات النسخة';
	@override String get e2eeBackupVersionLabel => 'الإصدار';
	@override String get e2eeBackupAlgorithmLabel => 'الخوارزمية';
	@override String get e2eeBackupFileSizeLabel => 'حجم الملف';
	@override String e2eeBackupFileBytes({required Object bytes}) => '${bytes} بايت';
	@override String e2eeBackupGeneratedFile({required Object name}) => 'الملف: ${name}';
	@override String get e2eeBackupFileValid => '✓ تنسيق الملف صالح';
	@override String get e2eeBackupImportPwdHint => 'أدخل كلمة المرور المحددة عند الإنشاء';
	@override String get e2eeBackupImportBtn => 'استيراد المفتاح';
	@override String get e2eeBackupErrSelectFile => 'تعذّر اختيار الملف، أعد المحاولة';
	@override String get e2eeBackupErrValidateFailed => 'فشل التحقق من الملف، تحقق من التنسيق';
	@override String get e2eeBackupErrImportFailed => 'تعذّر الاستيراد، تحقق من كلمة المرور';
	@override String get e2eeBackupImportSuccessTitle => 'تم الاستيراد';
	@override String get e2eeBackupImportSuccessBody => 'تمت استعادة مفتاح E2EE!';
	@override String get e2eeBackupImportSuccessNote => 'ملاحظة: لا يمكن قراءة السجل المقابل إلا عبر جلسات المجموعة المضمّنة في هذه النسخة الاحتياطية والمحفوظة بنجاح. لا يمكن استعادة سجل المحادثات الفردية لأن مفاتيح 1:1 لا تُنسخ احتياطيًا بين الأجهزة.';
	@override String get e2eeBackupHistoryGrantTitle => 'استعادة مفاتيح المجموعة التاريخية';
	@override String e2eeBackupHistoryGrantBody({required Object count}) => 'يمنح هذا الجهاز تفويضًا منفصلًا لاستعادة ${count} من مفاتيح المجموعة وفك سجل الرسائل ضمن جيل العضوية ونطاق تسلسل الرسائل الخاص بكل مفتاح فقط. تمت استعادة مفاتيح الهوية بالفعل؛ الإلغاء يتجاوز مفاتيح المجموعة هذه.';
	@override String e2eeBackupHistoryRestoreResult({required Object restored, required Object omitted}) => 'مفاتيح المجموعة التاريخية: تم تفويض واستعادة ${restored}، وتم تجاوز ${omitted}';
	@override String get e2eeBackupErrAccountMismatch => 'هذه النسخة الاحتياطية تنتمي إلى حساب آخر؛ تم رفض الاستعادة';
	@override String get e2eeBackupErrStaleBackup => 'هذه النسخة الاحتياطية أقدم من آخر استعادة ناجحة على هذا الجهاز (احتمال إعادة استخدام)؛ تم الرفض';
	@override String get e2eeBackupRestorePartialTitle => 'مكتمل جزئيًا';
	@override String e2eeBackupRestorePartialBody({required Object written, required Object total}) => 'تمت استعادة مفاتيح E2EE؛ انقطعت كتابة مفاتيح المجموعة (${written}/${total} عنصرًا). أعد استيراد النسخة نفسها للمتابعة — الكتابة المتكررة آمنة';
	@override String get e2eeBackupSafetyNumberChangedNote => 'تغيّر مفتاح هوية هذا الجهاز، لذلك ستتغير أرقام الأمان مع جهات اتصالك. يرجى التحقق مجددًا';
	@override String get e2eeBackupCreatedAtRow => 'تاريخ الإنشاء';
	@override String get e2eeBackupCloudUploadBtn => 'النسخ الاحتياطي إلى السحابة';
	@override String e2eeBackupCloudUploadSuccess({required Object version}) => 'تم النسخ إلى السحابة (الإصدار ${version})';
	@override String get e2eeBackupErrCloudUploadFailed => 'فشل النسخ السحابي، يرجى المحاولة مرة أخرى';
	@override String get e2eeBackupCloudRestoreTitle => 'الاستعادة من النسخة السحابية';
	@override String e2eeBackupCloudRestoreHint({required Object version}) => 'تم العثور على نسخة سحابية (الإصدار ${version})';
	@override String get e2eeBackupCloudRestoreBtn => 'الاستعادة من السحابة';
	@override String get e2eeBackupCloudRestoreConfirmNote => 'ستؤدي الاستعادة إلى استبدال مفاتيح E2EE الحالية على هذا الجهاز';
	@override String get e2eeBackupCloudPwdHint => 'أدخل عبارة مرور النسخة الاحتياطية';
	@override String get e2eeBackupErrNoCloudBackup => 'لا توجد نسخة سحابية';
	@override String get e2eeBackupErrCloudPwd => 'عبارة المرور خاطئة أو النسخة تالفة';
	@override String get e2eeBackupErrCloudRestoreFailed => 'فشلت الاستعادة من السحابة، يرجى المحاولة مرة أخرى';
	@override String get e2eeBackupUrlImportTitle => 'أو الاستيراد من رابط';
	@override String get e2eeBackupUrlImportHint => 'الصق رابط ملف النسخة الاحتياطية (HTTPS فقط)؛ سيتم تنزيله والتحقق منه تلقائيًا';
	@override String get e2eeBackupUrlFieldLabel => 'رابط ملف النسخة الاحتياطية';
	@override String get e2eeBackupUrlFieldHint => 'https://...';
	@override String get e2eeBackupUrlImportBtn => 'تنزيل وتحقق';
	@override String get e2eeBackupUrlDownloading => 'جارٍ التنزيل…';
	@override String get e2eeBackupErrUrlInvalid => 'رابط غير صالح، HTTPS فقط';
	@override String get e2eeBackupErrUrlDownload => 'فشل التنزيل، تحقق من الرابط والشبكة';
	@override String get e2eeBackupErrUrlTimeout => 'انتهت مهلة التنزيل، أعد المحاولة';
	@override String get e2eeBackupErrUrlTls => 'فشل الاتصال الآمن، تعذر التحقق من شهادة الخادم';
	@override String get e2eeBackupErrUrlHttp => 'أرجع الخادم خطأ';
	@override String get e2eeBackupErrUrlEmpty => 'أرجع الخادم محتوى فارغًا';
	@override String get e2eeBackupErrUrlTooLarge => 'الملف كبير جدًا (يتجاوز حد 10 ميجابايت)';
	@override String get passwordEncryptFailed => 'تعذّر تشفير كلمة المرور';
	@override String get initConfigTimeout => 'انتهت مهلة تحميل الإعدادات: تحقق من الشبكة أو حالة الخادم';
	@override String initConfigNetworkError({required Object code}) => 'عطل شبكة أو عطل خادم (HTTP ${code})';
	@override String get initConfigProtocolError => 'خطأ في بروتوكول استجابة الخادم';
	@override String get initConfigFetchFailed => 'تعذّر تحميل الإعدادات، تحقق من الشبكة';
	@override String get saveFailedRetry => 'تعذّر الحفظ، أعد المحاولة';
	@override String get downloadFileNotFound => 'ملف التنزيل غير موجود، أعد المحاولة';
	@override String downloadHashRetrying({required Object retry, required Object max}) => 'فشل التحقق من الملف، إعادة التنزيل (${retry}/${max})';
	@override String get downloadHashFailed => 'فشل التحقق من الملف عدة مرات، تحقق من الشبكة وأعد المحاولة';
	@override String get buttonBackHome => 'الرئيسية';
	@override String get featureNotEnabled => 'هذه الميزة غير مفعّلة';
	@override String featureDisabledName({required Object name}) => 'ميزة ${name} غير مفعّلة وغير متاحة مؤقتاً';
	@override String get imageLoadFailed => 'تعذّر التحميل';
	@override String loadFailedWithError({required Object error}) => 'تعذّر التحميل: ${error}';
	@override String get webAudioNotSupported => 'لا يدعم الويب تشغيل الرسائل الصوتية';
	@override String e2eeKeyRecreationFailed({required Object error}) => 'تعذّر إنشاء المفتاح: ${error}';
	@override String get redPacket => 'مغلف أحمر';
	@override String get transfer => 'تحويل';
	@override String get withdraw => 'سحب';
	@override String get redPacketSend => 'إرسال مغلف';
	@override String get redPacketDetail => 'تفاصيل المغلف';
	@override String get transferSend => 'تحويل أموال';
	@override String get greetingDefault => 'كل عام وأنتم بخير وازدهار';
	@override String transferAmountYuan({required Object amount}) => 'مبلغ التحويل: ${amount} يوان';
	@override String get insufficientBalance => 'رصيد غير كافٍ';
	@override String get withdrawSuccess => 'تم السحب';
	@override String get withdrawConfirm => 'تأكيد السحب';
	@override String get withdrawFeeNotice => 'تُحدَّد الرسوم ووقت الوصول وفقاً للتسوية الفعلية';
	@override String get withdrawAmountError => 'أدخل مبلغاً لا يقل عن 0.01 يوان';
	@override String get withdrawAccountEmpty => 'أدخل حساب السحب';
	@override String get withdrawMethod => 'طريقة السحب';
	@override String get withdrawAmountLabel => 'مبلغ السحب';
	@override String get withdrawAlipay => 'Alipay';
	@override String get withdrawWechat => 'WeChat';
	@override String walletBalanceLabel({required Object balance}) => 'رصيد المحفظة ￥${balance}';
	@override String get withdrawAccountHintAlipay => 'حساب السحب (البريد الإلكتروني أو رقم الهاتف)';
	@override String get withdrawAccountHintWechat => 'حساب السحب (معرّف WeChat)';
	@override String get withdrawAlipayFormatError => 'يرجى إدخال بريد إلكتروني أو رقم هاتف صحيح لـ Alipay';
	@override String get withdrawWechatFormatError => 'يرجى إدخال معرّف WeChat صحيح (6-20 حرفًا، يبدأ بحرف)';
	@override String withdrawConfirmAmount({required Object amount}) => 'مبلغ السحب: ￥${amount}';
	@override String withdrawConfirmMethod({required Object method}) => 'طريقة السحب: ${method}';
	@override String withdrawConfirmAccount({required Object account}) => 'حساب السحب: ${account}';
	@override String get showPassword => 'إظهار كلمة المرور';
	@override String get hidePassword => 'إخفاء كلمة المرور';
	@override String get turnOnFlashlight => 'تشغيل الفلاش';
	@override String get turnOffFlashlight => 'إيقاف الفلاش';
	@override String get pauseScan => 'إيقاف المسح مؤقتًا';
	@override String get resumeScan => 'استئناف المسح';
	@override String get enterFullscreen => 'الدخول لوضع ملء الشاشة';
	@override String get exitFullscreen => 'الخروج من وضع ملء الشاشة';
	@override String get developer => 'مطوّر';
	@override String get fontSizeOptionSmall => 'صغير';
	@override String get fontSizeOptionNormal => 'قياسي';
	@override String get fontSizeOptionMedium => 'متوسط';
	@override String get fontSizeOptionLarge => 'كبير';
	@override String get fontSizeOptionExtraLarge => 'كبير جدًا';
	@override String get fontSizeOptionHuge => 'ضخم';
	@override String get searchFailedRetry => 'فشل البحث، يرجى المحاولة مرة أخرى';
	@override String get searchDisabledTitle => 'بحث الرسائل غير متاح';
	@override String get searchDisabledByEncryption => 'التشفير التام مُفعّل، لذا لا يستطيع الخادم قراءة رسائلك ولا يتوفر البحث في النص الكامل';
	@override String get collectedVideoFormatIncorrectCannotFindVideoUri => 'تنسيق الفيديو غير مدعوم، لا يمكن العثور على مقطع الفيديو';
	@override String get amountMustPositive => 'يجب أن يكون المبلغ أكبر من 0';
	@override String get enterAmount => 'يرجى إدخال المبلغ';
	@override String get answer => 'قبول';
	@override String get declineCall => 'رفض';
	@override String get collapse => 'طي';
	@override String get expandFull => 'توسيع';
	@override String get minimize => 'تصغير';
	@override String get me => 'أنا';
	@override String get justNow => 'الآن';
	@override String get minutesAgo => 'دقائق مضت';
	@override String get hoursAgo => 'ساعات مضت';
	@override String timeDaysShort({required Object count}) => '${count}ي';
	@override String timeHoursShort({required Object count}) => '${count}س';
	@override String timeMinutesShort({required Object count}) => '${count}د';
	@override String get timeNowShort => 'الآن';
	@override String get reconnecting => 'الشبكة ضعيفة، جارٍ إعادة الاتصال…';
	@override String get switchCamera => 'تبديل الكاميرا';
	@override String get noHistory => 'لا يوجد سجل';
	@override String get noNewRegisteredUsersTitle => 'لا يوجد مستخدمون مسجلون جدد';
	@override String get payReceiveSuccess => 'تم استلام المبلغ بنجاح!';
	@override String get purchaseConfirming => 'جارٍ تأكيد الدفع، تحقق من حالة الطلب لاحقاً';
	@override String uploadPartialFailed({required Object count}) => 'فشل رفع ${count} عنصراً';
	@override String get momentsHasFailedUploads => 'فشل رفع بعض الوسائط، أعد المحاولة أو أزلها ثم انشر';
	@override String f2fEnteringGroup({required Object count}) => 'انضم ${count} أشخاص إلى الدردشة الجماعية';
	@override String get f2fSecretCode => 'الرمز السري';
	@override String get complianceKeyChangedTitle => 'تم تغيير مفتاح تدقيق الامتثال';
	@override String get complianceKeyChangedActionConfirm => 'تأكيد التدوير';
	@override String get complianceKeyChangedActionKeep => 'تأكيد لاحقاً';
	@override String get complianceKeyChangedBody => 'المفتاح العام لتدقيق الامتثال الصادر من الخادم لا يطابق القيمة المثبتة محلياً. إذا كان هذا تدويراً مقصوداً للمفتاح من المسؤول، فانقر على «تأكيد التدوير»؛ وإلا فلا تُكمل إرسال الرسائل المشفّرة، واتصل بالمسؤول للتحقق.';
	@override String get e2eeErrPeerNotOnboarded => 'لم يسجّل الطرف الآخر الدخول على أي جهاز بعد، فلا يمكن الإرسال المشفّر مؤقتاً؛ انتظر تسجيل دخوله ثم أعد المحاولة';
	@override String get e2eeRecoveryKeyTitle => 'مفتاح الاستعادة';
	@override String e2eeRecoveryKeyCopiedAutoClear({required Object seconds}) => 'تم نسخ مفتاح الاستعادة، وسيُمسَح الحافظة تلقائياً بعد ${seconds} ثانية، يرجى حفظه سريعاً';
	@override String get e2eeErrAttachmentSeal => 'فشل تغليف المرفق المشفّر، ولم يتم تحميل الملف. حاول مرة أخرى لاحقاً';
	@override String get e2eeErrForwardPlaintextTarget => 'المحادثة الهدف ليست مشفرة من الطرف إلى الطرف، لا يمكن إعادة توجيه المرفق المشفر';
	@override String get e2eeErrForwardUndecryptable => 'تعذر فك تشفير المرفق المشفر الأصلي على هذا الجهاز، فشلت إعادة التوجيه';
	@override String get e2eeRetryFailedMessages => 'إعادة محاولة الرسائل التي فشل فك تشفيرها';
	@override String e2eeRetryFailedDone({required Object count}) => 'تمت إعادة محاولة ${count} رسالة فشل فك تشفيرها';
	@override String get e2eeRetryFailedNone => 'لا توجد رسائل لإعادة المحاولة';
	@override String get e2eeModeStandard => 'الوضع القياسي';
	@override String get e2eeModeCompliance => 'تشفير الامتثال';
	@override String get e2eeModeStrict => 'التشفير من الطرف إلى الطرف';
	@override String get e2eeRecoveryKeySaveNote => 'احفظ مفتاح الاستعادة هذا فوراً (بلقطة شاشة أو في مدير كلمات المرور). عند نسيان عبارة المرور، فهو الدليل الوحيد لفك تشفير النسخة الاحتياطية؛ وإذا فُقد فلن يمكن استعادة النسخة الاحتياطية أبداً.';
	@override String get e2eeUseRecoveryKey => 'إنشاء مفتاح استعادة (دليل احتياطي عند نسيان عبارة المرور)';
	@override String get initConfigDecryptFailed => 'فشل فك تشفير الإعدادات: مفتاح الأمان في التطبيق لا يطابق الخادم، يرجى تحديث إصدار التطبيق أو الاتصال بالمسؤول';
	@override String get voiceSttConverting => 'جارٍ التعرف على الصوت...';
	@override String get voiceSttNotConfigured => 'ميزة التحويل إلى نص غير مهيأة بعد';
	@override String get voiceSttPreviewTitle => 'معاينة تحويل الصوت إلى نص';
	@override String get redPacketBrand => 'مغلف IMBoy الأحمر';
	@override String get redPacketDialogTitle => 'أرسلنا لك مغلفاً أحمر';
	@override String get redPacketDialogSubtitle => 'أطيب التمنيات، وكل عام وأنتم بخير';
	@override String get redPacketView => 'عرض المغلف';
	@override String get redPacketTotalAmount => 'المبلغ الإجمالي';
	@override String get redPacketSingleAmount => 'مبلغ المغلف الواحد';
	@override String get redPacketCount => 'عدد المغلفات';
	@override String get redPacketCountUnit => 'مغلف';
	@override String get redPacketCountEmpty => 'يرجى إدخال عدد المغلفات';
	@override String get redPacketCountMin => 'يجب أن يكون عدد المغلفات 1 على الأقل';
	@override String get redPacketAmountTooSmall => 'يجب أن يكون المبلغ الإجمالي على الأقل عدد المغلفات × 0.01 يوان';
	@override String get redPacketGreetingLabel => 'رسالة / تهنئة';
	@override String get redPacketCurrentLucky => 'الوضع الحالي: مغلف الحظ';
	@override String get redPacketCurrentNormal => 'الوضع الحالي: مغلف عادي';
	@override String get redPacketSwitchToLucky => 'التحويل إلى مغلف حظ';
	@override String get redPacketSwitchToNormal => 'التحويل إلى مغلف عادي';
	@override String get redPacketStuffLucky => 'إرسال مغلف حظ';
	@override String get redPacketStuffNormal => 'إرسال من المحفظة';
	@override String get redPacketFetchError => 'خطأ في جلب تفاصيل المغلف';
	@override String get redPacketFetchFailed => 'تعذّر جلب تفاصيل المغلف';
	@override String get redPacketNotFound => 'المغلف غير موجود أو محذوف';
	@override String redPacketReceiverLabel({required Object uid}) => 'المستخدم: ${uid}';
	@override String get transferAmountLabel => 'مبلغ التحويل';
	@override String get transferRemarkLabel => 'ملاحظة التحويل';
	@override String get transferDefaultRemark => 'تحويل إلى صديق';
	@override String get transferConfirm => 'تأكيد التحويل';
	@override String get transferMinAmountError => 'الحد الأدنى لمبلغ التحويل هو 0.01 يوان';
	@override String get transferPending => 'في انتظار تأكيد الطرف الآخر';
	@override String get transferAccepted => 'تم الاستلام';
	@override String get transferReceiving => 'جارٍ استلام المبلغ...';
	@override String get transferRefunded => 'تمت الإعادة';
	@override String get transferTapToReceive => 'انقر للاستلام';
	@override String get retry => 'إعادة المحاولة';
	@override String get retrying => 'جارٍ إعادة المحاولة…';
	@override String get denylistResultUnknown => 'نتيجة العملية غير معروفة. تحقق أولاً من قائمة الحظر.';
	@override String get denylistLocalNotSynced => 'عالج الخادم الطلب، لكن الحالة المحلية غير متزامنة.';
	@override String get friendConfirmResultUnknown => 'نتيجة تأكيد الصداقة غير معروفة. تحقّق من حالة الصداقة أولاً.';
	@override String get legacyUploadRecoveryTitle => 'استعادة المرفق';
	@override String get legacyUploadRecoveryBody => 'سيبقى سجل الرفع الأصلي. تحقق من سجل المحادثة أولاً؛ إذا لم تُرسل الرسالة الأصلية فاختر ملفاً لإرسال رسالة جديدة.';
	@override String get legacyUploadSelectOriginal => 'اختيار ملف وإرسال رسالة جديدة';
	@override String get legacyUploadOutboxCheck => 'قد تكون الرسالة في قائمة الإرسال بالفعل. تحقق من سجل المحادثة قبل إعادة الإرسال.';
	@override String get legacyUploadRecoveryMismatch => 'الملف المحدد غير مطابق أو يتعذر الاستعادة.';
	@override String get legacyUploadRecoveryContinues => 'تمت استعادة المرفق؛ يجري استكمال الرسالة الأصلية.';
	@override String get legacyUploadReturnToOriginalPage => 'لم يكتمل الرفع. عُد إلى الصفحة الأصلية واختر الملف مجدداً ثم أرسله.';
	@override String get f2fLocationRequired => 'فعّل إذن الموقع وخدمات الموقع، ثم حاول مجددًا مع الأصدقاء القريبين.';
	@override String get f2fMemberHint => 'اضغط على صورة صديق لعرض ملفه الشخصي وإضافته.';
	@override String get pleaseSelectLocation => 'يرجى اختيار موقع';
	@override String get myLocation => 'موقعي';
	@override String get searchConversations => 'المحادثات';
	@override String get webpageLoadProblem => 'حدثت مشكلة أثناء تحميل محتوى الصفحة. يرجى إعادة المحاولة.';
	@override String get webReadOnlySettingsHint => 'للعرض فقط على الويب. يمكنك التعديل في التطبيق.';
	@override String get legacyUploadCheckLocal => 'التحقق من حالة الإرسال المحلية';
	@override String get textTooLarge => 'يتجاوز النص 64 KiB. عدّله وحاول مرة أخرى.';
	@override String get e2eeBackupDeviceKeySyncPending => 'تنبيه: لم يكتمل بعد مزامنة هوية الجهاز، وقد يتعذر على هذا الجهاز مؤقتًا فك تشفير الرسائل الجديدة؛ وستكتمل المزامنة تلقائيًا بعد تسجيل الدخول مجددًا';
	@override String get e2eeBackupSetupBlockedToast => 'أكمل إعداد النسخ الاحتياطي للمفاتيح أولًا';
	@override String get e2eeBackupSetupBody => 'فقط بعد تعيين عبارة الاسترداد ورفع النسخة الاحتياطية إلى السحابة يمكن استعادة سجل المحادثات المشفّر عند تغيير الجهاز أو إعادة التثبيت؛ وبدون نسخة احتياطية لن يمكن فك تشفير رسائل السجل على الجهاز الجديد.';
	@override String get e2eeBackupSetupBusyHint => 'جارٍ التشفير محليًا والرفع إلى السحابة، فانتظر قليلًا؛ وعند ضعف الشبكة يمكنك النقر على «لاحقًا» أدناه للتخطي';
	@override String get e2eeBackupSetupLater => 'لاحقًا (سيبقى التذكير عند التشغيل القادم)';
	@override String get e2eeBackupSetupLaterConfirmBody => 'بدون الإعداد، لن يمكن فك تشفير سجل المحادثات المشفّر هذا ولا استعادته بعد تغيير الجهاز أو إعادة التثبيت. وسيبقى التذكير عند التشغيل القادم.';
	@override String get e2eeBackupSetupLaterConfirmLeave => 'عدم الإعداد';
	@override String get e2eeBackupSetupLaterConfirmStay => 'متابعة الإعداد';
	@override String get e2eeBackupSetupLaterConfirmTitle => 'عدم إعداد النسخة الاحتياطية؟';
	@override String get e2eeBackupSetupPostponedToast => 'تم التأجيل، وسيتكرر التذكير عند التشغيل القادم';
	@override String get e2eeBackupSetupPwdHint => 'اختر عبارة الاسترداد بنفسك، أو انقر أدناه لتوليد مفتاح استرداد عشوائي';
	@override String get e2eeBackupSetupPwdTooShort => 'يجب ألا تقل العبارة عن 8 خانات';
	@override String get e2eeBackupSetupSavedNote => 'حُفظت عبارة الاسترداد في وحدة التخزين الآمنة على هذا الجهاز؛ وعند تغيّر المفاتيح لاحقًا سيُعاد رفع النسخة الاحتياطية بها تلقائيًا دون إعادة إدخال.';
	@override String get e2eeBackupSetupSubmit => 'إكمال ورفع النسخة الاحتياطية إلى السحابة';
	@override String get e2eeBackupSetupTimeoutToast => 'انتهت مهلة الرفع، فتحقق من الشبكة ثم أعد المحاولة أو أعد الإعداد لاحقًا';
	@override String get e2eeBackupSetupTitle => 'احمِ سجلّك المشفّر';
	@override String get e2eeBackupSetupUploading => 'جارٍ الرفع…';
	@override String get e2eeBackupSetupWeakHint => 'العبارة قصيرة، ويُنصح بـ 12 خانة فأكثر، أو انقر «توليد مفتاح استرداد» أدناه لاستخدام مفتاح عشوائي';
	@override String get attachmentRecoveryUnavailable => 'تعذرت استعادة المرفق الأصلي. تم الاحتفاظ بالمهمة.';
	@override String get attachmentRecoveryContinue => 'استعادة المرفق المحدد';
	@override String get attachmentRecoveryCheckSubmission => 'تحقق مما إذا كان قد تم الإرسال في الصفحة الأصلية.';
	@override String get attachmentRecoveryReselect => 'اختر الملف مجددًا في الصفحة الأصلية.';
}

// Path: complaint
class _Translations$complaint$ar_SA extends Translations$complaint$zh_CN {
	_Translations$complaint$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get complaint => 'شكوى';
	@override String get e2eeConsentTitle => 'تقديم دليل مشفّر';
	@override String get e2eeConsentBody => 'هذه الرسالة مشفّرة من الطرف إلى الطرف ولا يمكن للخادم الاطلاع على محتواها. سيكشف تقديم مقتطف النص محتوى الرسالة المحدد للمشرفين لمراجعة البلاغ. هل توافق؟';
	@override String get e2eeConsentSubmit => 'أوافق وأرسل الدليل';
	@override String get e2eeConsentDecline => 'الإبلاغ فقط (بدون محتوى)';
}

// Path: complaintReason
class _Translations$complaintReason$ar_SA extends Translations$complaintReason$zh_CN {
	_Translations$complaintReason$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get spam => 'رسائل مزعجة';
	@override String get harassment => 'مضايقة';
	@override String get inappropriate => 'محتوى غير لائق';
	@override String get other => 'أخرى';
}

// Path: contact
class _Translations$contact$ar_SA extends Translations$contact$zh_CN {
	_Translations$contact$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get blocked => 'تم الحظر';
	@override String get applyChanges => 'يرجى إعادة تشغيل التطبيق لتطبيق التغييرات';
	@override String get inputNewTag => 'أدخل علامة جديدة...';
	@override String get denylist => 'القائمة السوداء';
	@override String get denylistEmpty => 'القائمة السوداء فارغة';
	@override String get favoriteGroupTagsEtc => 'الأسماء وأسماء المجموعات والعلامات المفضلة';
	@override String get newFriend => 'صديق جديد';
	@override String get recommendToFriend => 'التوصية به للأصدقاء';
	@override String get remark => 'ملاحظة';
	@override String get remarksTags => 'ملاحظات وعلامات';
	@override String get selectAGroup => 'اختيار مجموعة';
	@override String get selectFriends => 'اختيار الأصدقاء';
	@override String get tags => 'العلامات';
	@override String get suggestedTags => 'علامات مقترحة';
	@override String get pleaseEnterRemark => 'يرجى إدخال الملاحظة';
	@override String get enterRemark => 'يرجى إدخال الملاحظة';
	@override String get pleaseEnterTags => 'يرجى إدخال العلامات';
	@override String get momentsVisibilityFriends => 'الأصدقاء فقط';
	@override String tagLengthExceeded({required Object param}) => 'لا يمكن أن يتجاوز طول العلامة ${param} حرف';
	@override String maxTagsExceeded({required Object param}) => 'يمكنك إضافة ${param} علامات كحد أقصى';
	@override String selectedTags({required Object param, required Object max}) => 'العلامات المحددة (${param}/${max})';
	@override String get friendRequestSent => 'تم الإرسال';
	@override String get channelMaxTagsCount => 'يمكنك إضافة 8 وسوم كحد أقصى';
	@override String get tagInputHint => 'أدخل وسماً...';
}

// Path: customerService
class _Translations$customerService$ar_SA extends Translations$customerService$zh_CN {
	_Translations$customerService$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get entryTitle => 'مساحة عمل الدعم';
	@override String get entrySubtitle => 'استلم المحادثات المنتظرة وعالجها';
	@override String get title => 'مساحة عمل الدعم';
	@override String get tabQueued => 'منتظرة';
	@override String get tabActive => 'قيد المعالجة';
	@override String get tabClosed => 'مغلقة';
	@override String get countUnavailable => '--';
	@override String get orgSelectorLabel => 'المؤسسة';
	@override String get noSeatTitle => 'لا يوجد مقعد متاح';
	@override String get noSeatHint => 'ليس لديك مقعد دعم مُفعّل. تواصل مع مسؤول مؤسستك لتفعيله';
	@override String get waitingJustNow => 'الآن';
	@override String waitingMinutes({required Object n}) => '${n} د';
	@override String waitingHoursMinutes({required Object h, required Object m}) => '${h} س ${m} د';
	@override String waitingDaysHours({required Object d, required Object h}) => '${d} ي ${h} س';
	@override String get sourceWidget => 'الويب';
	@override String get sourceLabel => 'المصدر';
	@override String get queuedEmptyTitle => 'لا توجد محادثات منتظرة';
	@override String get queuedEmptyHint => 'اسحب للتحديث، وستظهر المحادثات الجديدة هنا';
	@override String get loadingMore => 'جارٍ تحميل المزيد…';
	@override String get loadMoreFailed => 'فشل تحميل المزيد. اسحب لأعلى لإعادة المحاولة';
	@override String get noMore => 'لا مزيد من المحادثات';
	@override String get claimAction => 'استلام';
	@override String get claimSuccess => 'تم الاستلام';
	@override String get claimConflict => 'قام مقعد آخر باستلام هذه المحادثة أو تغيّرت حالتها. تم تحديث قائمة الانتظار';
	@override String get claimOffboardingRequired => 'جارٍ تسليم المهام عند المغادرة؛ لا يمكن الاستلام حاليًا';
	@override String get claimForbidden => 'المقعد موقوف؛ لا يمكن الاستلام حاليًا';
	@override String get claimFailed => 'فشل الاستلام. حاول مجددًا لاحقًا';
	@override String get seatAtCapacity => 'بلغ المقعد حده الأقصى (وصل عدد المحادثات النشطة إلى الحد). أغلق محادثة نشطة أو اطلب من المسؤول رفع السعة';
	@override String get activeEmptyTitle => 'لا توجد محادثات قيد المعالجة';
	@override String get activeEmptyHint => 'استلم محادثة من قائمة الانتظار وستظهر هنا';
	@override String get closedEmptyTitle => 'لا توجد محادثات مغلقة';
	@override String get closedEmptyHint => 'تُؤرشف المحادثات المغلقة هنا';
	@override String get loadFailedTitle => 'فشل التحميل';
	@override String get offlineHint => 'الشبكة غير متاحة. تحقق من الاتصال ثم أعد المحاولة';
	@override String get seatSuspendedNotice => 'المقعد موقوف؛ قائمة الانتظار للعرض فقط';
	@override String get sessionTitle => 'محادثة الدعم';
	@override String get channelUnavailable => 'قناة الرسائل غير متاحة مؤقتًا، بانتظار اكتمال ربط الجلسة من الخادم';
	@override String get visitorLabel => 'العميل';
	@override String get seatLabel => 'المندوب';
	@override String get inputHint => 'اكتب الرد…';
	@override String get attachAction => 'مرفق';
	@override String get attachUploaded => 'تم رفع المرفق';
	@override String get attachPreviewTitle => 'معاينة المرفق (قناة المؤسسة الآمنة)';
	@override String get attachUnnamedFile => 'مرفق';
	@override String attachStatusUnavailable({required Object size}) => 'غير متاح · ${size}';
	@override String get attachUnsupportedType => 'نوع الملف غير مدعوم. اختر ملفًا آخر';
	@override String get attachBinaryNoPreview => 'محتوى ثنائي، المعاينة غير متاحة';
	@override String get transferAction => 'تحويل';
	@override String get transferTitle => 'تحويل إلى مندوب في نفس المؤسسة';
	@override String get transferEmpty => 'لا توجد مقاعد دعم قابلة للتحويل في المؤسسة';
	@override String get targetAvailable => 'متاح';
	@override String get targetBusy => 'مشغول';
	@override String get transferConfirmTitle => 'تأكيد التحويل';
	@override String transferConfirmBody({required Object name}) => 'تحويل المحادثة الحالية إلى ${name}؟ لن تتولاها بعد التحويل.';
	@override String get transferSuccess => 'تم التحويل';
	@override String get transferConflict => 'تغيّرت حالة المحادثة. حدّث وتحقق ثم أكّد من جديد.';
	@override String get transferFailed => 'فشل التحويل. حاول مجددًا لاحقًا';
	@override String get closeAction => 'إغلاق المحادثة';
	@override String get closeTitle => 'تأكيد الإغلاق';
	@override String get closeBody => 'بعد الإغلاق سيُدعى العميل إلى التقييم وتصبح المحادثة للقراءة فقط.';
	@override String get closeReasonLabel => 'السبب (اختياري)';
	@override String closeReasonTooLong({required Object max}) => 'لا يمكن أن يتجاوز السبب ${max} حرفًا';
	@override String get closeSuccess => 'أُغلقت المحادثة';
	@override String get closeConflict => 'تغيّرت حالة المحادثة. حدّث وتحقق ثم أكّد من جديد.';
	@override String get closeFailed => 'فشل الإغلاق. حاول مجددًا لاحقًا';
	@override String get waitingRatingTitle => 'مغلقة — بانتظار تقييم العميل';
	@override String get ratedTitle => 'أكمل العميل تقييم هذه المحادثة';
	@override String ratingScoreLabel({required Object score}) => 'تقييم العميل: ${score} نجوم';
	@override String get ratingUnknownTitle => 'حالة التقييم غير معروفة';
	@override String ratingTimeLabel({required Object time}) => 'وقت التقييم: ${time}';
	@override String get readOnlySuspended => 'المقعد موقوف؛ قناة الرسائل للقراءة فقط وتوقّف الاستلام والإرسال في الخلفية';
	@override String get offboardingRequired => 'جارٍ تسليم المهام عند المغادرة؛ حُوّلت المعالجة وهذه المحادثة للقراءة فقط';
	@override String get closedReadonly => 'المحادثة مغلقة، والمحتوى للعرض فقط';
	@override String get ratedReadonly => 'المحادثة مكتملة بالتقييم، والمحتوى للعرض فقط';
	@override String get sendFailed => 'فشل الإرسال. حاول مجددًا لاحقًا';
	@override String get sendConflict => 'تغيّرت حالة الجلسة؛ حُدّثت أحدث حالة لك';
	@override String get attachUploadFailed => 'فشل رفع المرفق. أعد المحاولة';
	@override String get transferredAway => 'حُوّلت هذه المحادثة إلى مندوب آخر وهي للقراءة فقط لديك';
	@override String get presenceMenuLabel => 'حالة المندوب';
	@override String get presenceUnavailable => 'الحالة غير متاحة';
	@override String get seatDisabledNotice => 'المقعد متوقف';
	@override String get presenceStatusOnline => 'متصل';
	@override String get presenceStatusAway => 'بعيد';
	@override String get presenceStatusBusy => 'مشغول';
	@override String get presenceStatusOffline => 'غير متصل';
	@override String get presenceAwayAction => 'تعيين كبعيد';
	@override String get presenceResumeAction => 'استئناف الوضع التلقائي';
	@override String presenceCapacityLabel({required Object active, required Object max}) => '${active}/${max} محادثة';
	@override String unreadBadgeLabel({required Object n}) => '${n} غير مقروءة';
	@override String get actionDraftWarning => 'توجد مسودة غير مُرسلة؛ تأكيد هذا الإجراء لا يرسلها.';
	@override String get actionSendingWarning => 'رسالة قيد الإرسال؛ انتظر الحالة النهائية وتحقق قبل التأكيد.';
	@override String get actionUploadingWarning => 'مرفق قيد الرفع؛ انتظر الحالة النهائية وتحقق قبل التأكيد.';
	@override String get actionUnconfirmedWarning => 'لا تزال هناك رسائل غير مؤكدة؛ تحقق من نتائجها أولًا، فلا يمكن تنفيذ إجراءات الجلسة حاليًا.';
	@override String get attachSave => 'حفظ الملف';
	@override String get attachSaved => 'تم حفظ الملف';
	@override String get attachSaveFailed => 'فشل الحفظ. يمكنك إعادة المحاولة.';
	@override String get attachPreparing => 'جارٍ تحضير المرفق';
	@override String get attachPresigning => 'جارٍ طلب إذن الرفع';
	@override String attachUploading({required Object sent, required Object total}) => 'جارٍ رفع البايتات: ${sent} / ${total}';
	@override String get attachConfirming => 'جارٍ تأكيد الملف المرفوع';
	@override String get attachCancelled => 'أُلغي المرفق قبل بدء الرفع';
	@override String get attachUnknown => 'نتيجة الرفع لم تُؤكد بالكامل. لم تُجرَ إعادة محاولة تلقائية ولم تُرسل أي رسالة.';
	@override String get attachRetry => 'إعادة محاولة رفع المرفق';
	@override String get attachCancel => 'إيقاف خطوات الرفع التالية';
	@override String get attachTooLarge => 'يجب ألا يكون المرفق فارغًا وألا يتجاوز 25 ميبيبايت.';
	@override String get attachPreviewTruncated => 'يُعرض جزء من النص فقط؛ ويحتفظ الملف المحفوظ بالمحتوى الكامل.';
	@override String get attachUploadedNotSent => 'رُفع المرفق لكن نتيجة إرسال الرسالة لم تُؤكد بعد. تحقق من نتيجة الإرسال ولا تُعد الرفع.';
	@override String get attachUploadStopped => 'لم يكتمل رفع المرفق وأُوقفت الخطوات التالية. تحقق من الأذونات وحالة الجلسة ثم اختر الملف من جديد.';
	@override String get newMessagesJump => 'رسائل جديدة · الانتقال إلى الأحدث';
	@override late final _Translations$customerService$governance$ar_SA governance = _Translations$customerService$governance$ar_SA._(_root);
}

// Path: discovery
class _Translations$discovery$ar_SA extends Translations$discovery$zh_CN {
	_Translations$discovery$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get findNearbyPeople => 'البحث عن أشخاص قريبين';
	@override String get moment => 'اللحظات';
	@override String get nearbyPeopleExplain => 'يمكن للمستخدمين القريبين عرض ملفك الشخصي وإرسال رسائل إليك. قد يساعدك هذا في العثور على أصدقاء جدد، لكنه قد يجذب أيضاً الكثير من الاهتمام. يمكنك إيقاف مشاركة ملفك الشخصي في أي وقت.\nرقم هاتفك سيتم إخفاؤه.';
	@override String get peopleNearby => 'أشخاص قريبون';
	@override String get scanResult => 'نتيجة المسح';
	@override String get myChannels => 'قنواتي';
	@override String get otherUsersCanFindMe => 'يمكن للمستخدمين الآخرين العثور علي من خلال البحث';
	@override String get momentsDenyUidsLabel => 'قائمة UID المخفي عنهم (مفصولة بفواصل)';
	@override String get moments => 'اللحظات';
	@override String get momentsWriteComment => 'اكتب تعليقاً...';
	@override String get momentsVisibility => 'الظهور';
	@override String get momentsVisibilityPublic => 'عام';
	@override String get momentsVisibilityPartial => 'بعض الأشخاص';
	@override String get momentsVisibilityExclude => 'إخفاء عن...';
	@override String get momentsDraftRestored => 'تمت استعادة المسودة الأخيرة';
	@override String get momentsFeedStale => 'خطأ في الشبكة، يتم عرض المحتوى المخزّن مؤقتاً';
	@override String get momentActionLike => 'إعجاب';
	@override String get momentActionCancelLike => 'إلغاء الإعجاب';
	@override String get momentActionComment => 'تعليق';
	@override String get momentActionDelete => 'حذف';
	@override String get momentActionReport => 'إبلاغ';
	@override String get momentActionCancel => 'إلغاء';
	@override String momentLikedBy({required Object names}) => 'أعجب ${names}';
	@override String momentAndOthersLiked({required Object names, required Object count}) => '${names} و${count} آخرون أعجبوا';
	@override String get momentContentPlaceholder => 'بماذا تفكر...';
	@override String get momentShowFull => 'عرض الكل';
	@override String get momentCollapse => 'طي';
	@override String get momentsDraftKeepTitle => 'حفظ المسودة؟';
	@override String get momentsDraftKeepMessage => 'يمكنك المتابعة في المرة القادمة';
	@override String get momentsDraftDiscard => 'عدم الحفظ';
	@override String get momentsDraftKeep => 'حفظ';
	@override String get openChannel => 'فتح القناة';
	@override String get paidChannelLocked => 'محتوى القناة المدفوعة مقفل';
	@override String get webQRScanned => 'تم المسح';
	@override String get momentActionMore => 'المزيد من الإجراءات';
	@override String momentLikesCountOnly({required Object count}) => '${count} أعجبوا';
	@override String get momentLocation => 'الموقع الحالي';
	@override String get momentLocationNone => 'عدم عرض الموقع';
	@override String get momentAtWho => 'من تريد تنبيهه؟';
	@override String momentAtReminded({required Object name}) => 'نبّهت ${name}';
	@override String momentAtRemindedMore({required Object name, required Object count}) => 'نبّهت ${name} و${count} آخرين';
	@override String momentAtCount({required Object count}) => '${count} أشخاص';
}

// Path: enterpriseAnnouncements
class _Translations$enterpriseAnnouncements$ar_SA extends Translations$enterpriseAnnouncements$zh_CN {
	_Translations$enterpriseAnnouncements$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'إعلانات المؤسسة';
	@override String get nextPage => 'الصفحة التالية';
}

// Path: enterpriseApp
class _Translations$enterpriseApp$ar_SA extends Translations$enterpriseApp$zh_CN {
	_Translations$enterpriseApp$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'تطبيق المؤسسة';
	@override String get badgeAppDelegated => 'أرسله التطبيق';
	@override String get badgeHumanDelegated => 'شخص عبر التطبيق';
	@override String get badgeSystemSent => 'إشعار النظام';
	@override String get originTitle => 'مصدر الرسالة';
	@override String get originSenderApplication => 'أرسله التطبيق (Application)';
	@override String get originSenderHuman => 'أُرسلت نيابة عن شخص (Human sender)';
	@override String get originSenderSystem => 'أرسله النظام (System)';
	@override String originApplicationId({required Object id}) => 'التطبيق المصدر ${id}';
	@override String originSystemId({required Object id}) => 'النظام المصدر ${id}';
	@override String get originHosted => 'مستضاف لدى المؤسسة (ليس محادثة شخصية)';
	@override String get originLabelSender => 'مصدر المرسل';
	@override String get originLabelEncryption => 'التشفير';
	@override String get originNonE2ee => 'غير مشفّر من الطرف إلى الطرف';
	@override String get originE2ee => 'مشفّر من الطرف إلى الطرف (شخص مباشرة)';
	@override String get originMismatchTitle => 'مصدر غير متسق';
	@override String get originMismatchHint => 'تحمل هذه الرسالة مصدر تطبيق مؤسسي وحمولة مشفّرة من الطرف إلى الطرف في الوقت نفسه. تُعرض كرسالة مؤسسية غير مشفّرة، ولا تُعتبر رسالة مشفّرة أرسلها شخص مباشرة.';
	@override String get originUnrecognized => 'علامة المصدر غير معروفة؛ تُعرض كغير مشفّرة';
	@override String get actionDetails => 'التفاصيل';
	@override String get cardLinkBadge => 'بطاقة رابط';
	@override String get cardLinkOpen => 'فتح الرابط';
	@override String get cardActionBadge => 'بطاقة إجراء';
	@override String get cardActionOpen => 'تنفيذ الإجراء';
	@override String get cardActionUnavailable => 'لا يوجد إجراء قابل للتنفيذ بعد';
	@override String get cardPayloadInvalid => 'محتوى البطاقة غير متاح';
	@override String get groupTitle => 'مجموعة المؤسسة';
	@override String get groupArchivedBadge => 'مؤرشفة';
	@override String get groupActionArchive => 'أرشفة';
	@override String get groupArchiveTitle => 'أرشفة مجموعة المؤسسة';
	@override String get groupArchiveHint => 'الأرشفة أحادية الاتجاه: تصبح المجموعة غير مرئية لجميع واجهات المؤسسة ولا يمكن استعادتها.';
	@override String get groupActionRename => 'تغيير اسم المجموعة';
	@override String get groupRenameHint => 'اسم المجموعة الجديد';
	@override String get groupMembersTitle => 'الأعضاء والأدوار';
	@override String get groupRoleMember => 'عضو';
	@override String get groupRoleGuest => 'ضيف';
	@override String get groupRoleAdmin => 'مسؤول';
	@override String get groupRoleOwner => 'المالك';
	@override String get groupRoleViceOwner => 'نائب المالك';
	@override String get groupRoleOwnerLocked => 'لا يمكن تغيير دور المالك ولا منحه عبر التطبيق';
	@override String get groupOverLimit => 'عدد الأعضاء يتجاوز حد الصفحة؛ تم إيقاف التحميل';
	@override String get groupEmpty => 'لا توجد مجموعات مؤسسة';
	@override String get directoryTitle => 'بحث الأعضاء';
	@override String get directoryHint => 'البحث بالاسم أو الرقم الوظيفي';
	@override String get directoryEmpty => 'لا يوجد أعضاء مطابقون';
	@override String get directoryBounded => 'دليل محدود: صفحات فقط، بلا تصدير كامل';
	@override String get directoryLoadMore => 'تحميل المزيد';
	@override String get directoryEnd => 'نهاية القائمة';
	@override String get retentionTitle => 'استبقاء المرفقات';
	@override String retentionUntil({required Object time}) => 'يبقى حتى ${time}';
	@override String get holdNone => 'غير موقوف';
	@override String get holdHeld => 'موقوف';
	@override String holdReason({required Object reason}) => 'سبب الإيقاف: ${reason}';
	@override String get purgeLive => 'غير محذوف';
	@override String get purgePurged => 'محذوف';
	@override String get retentionNoDelete => 'لا يمكن حذف سجلات الحوكمة';
	@override String get retentionExtendOnly => 'يمكن تمديد مدة الاستبقاء فقط، ولا يمكن تقصيرها';
	@override String get purgeBlockedHold => 'الإيقاف سارٍ؛ الحذف ممنوع';
	@override String get purgeBlockedRetention => 'لم تنتهِ مدة الاستبقاء؛ الحذف ممنوع';
	@override String get purgeBlockedPurged => 'محذوف بالفعل؛ لا يمكن التراجع';
	@override String get actionRetry => 'إعادة المحاولة';
	@override String get actionSignIn => 'تسجيل الدخول من جديد';
	@override String get error400Title => 'الطلب مرفوض';
	@override String get error400Hint => 'المحتوى المُرسل غير مقبول. راجعه ثم أعد المحاولة.';
	@override String get error401Title => 'انتهت صلاحية تسجيل الدخول';
	@override String get error401Hint => 'سجّل الدخول من جديد ثم أعد المحاولة.';
	@override String get error403Title => 'التطبيق معطّل';
	@override String get error403Hint => 'هذا التطبيق أو مؤسسته معطّلة. تواصل مع مسؤول المؤسسة.';
	@override String get error403ScopeTitle => 'نطاق الصلاحيات غير كافٍ';
	@override String get error403ScopeHint => 'بيانات الاعتماد الحالية لا تملك النطاق المطلوب لهذه العملية.';
	@override String get error403BoundaryTitle => 'خارج حدود المؤسسة';
	@override String get error403BoundaryHint => 'هذا المورد لا ينتمي إلى مؤسسة التطبيق الحالي أو مساحة عمله.';
	@override String get error404Title => 'المورد غير موجود';
	@override String get error404Hint => 'المورد غير موجود أو خارج نطاق مؤسستك المتاح.';
	@override String get error409Title => 'تعارض في العملية';
	@override String get error409Hint => 'إرسال مكرر أو تغيّرت الحالة. حدِّث ثم أعد المحاولة.';
	@override String get error422IdentityTitle => 'الهوية غير مرتبطة';
	@override String get error422IdentityHint => 'هذا العضو لم تُربط به هوية مؤسسية خارجية بعد. اربطها أولًا.';
	@override String get error429Title => 'طلبات كثيرة جدًا';
	@override String get error429Hint => 'تم بلوغ حد معدّل واجهة المؤسسة. أعد المحاولة لاحقًا.';
	@override String get error500Title => 'خطأ داخلي في الخدمة';
	@override String get error500Hint => 'الخدمة غير مستقرة مؤقتًا. أعد المحاولة لاحقًا.';
	@override String get error503Title => 'الخدمة غير متاحة';
	@override String get error503Hint => 'بوابة أمان خدمة المؤسسة مغلقة. أعد المحاولة لاحقًا.';
	@override String get errorUnboundTitle => 'لم تُربط قناة مؤسسية في هذا الإصدار';
	@override String get errorUnboundHint => 'تتطلب واجهات حوكمة المؤسسة بيانات اعتماد Root على مستوى النظام، وهي لا تُضمَّن في العميل أبدًا. اطلب من مسؤول النشر ربط قناة.';
	@override String get errorNetworkTitle => 'الشبكة غير متاحة';
	@override String get errorNetworkHint => 'تحقق من الاتصال ثم أعد المحاولة.';
	@override String get errorUnknownTitle => 'نتيجة غير معروفة';
	@override String get errorUnknownHint => 'أعادت الخدمة نتيجة غير معروفة. أعد المحاولة لاحقًا.';
}

// Path: enterpriseOa
class _Translations$enterpriseOa$ar_SA extends Translations$enterpriseOa$zh_CN {
	_Translations$enterpriseOa$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'OA';
	@override String get statusLoading => 'جارٍ الاتصال بمساحة العمل المؤسسية…';
	@override String get statusErrorTitle => 'تعذّر تحميل OA';
	@override String get statusErrorHint => 'خطأ في الشبكة أو الخدمة غير متاحة مؤقتًا. حاول مرة أخرى لاحقًا.';
	@override String get statusExpiredTitle => 'انتهت صلاحية تسجيل الدخول';
	@override String get statusExpiredHint => 'انتهت صلاحية رمز تسجيل الدخول الموحّد لـ OA أو تم استخدامه بالفعل. يرجى تسجيل الدخول مرة أخرى.';
	@override String get statusLoggedOutTitle => 'تم تسجيل الخروج من OA';
	@override String get statusLoggedOutHint => 'انتهت جلسة OA. يلزم تسجيل دخول موحّد جديد.';
	@override String get statusMismatchTitle => 'تم حظر الانتقال خارج OA المؤسسي';
	@override String get statusMismatchHint => 'تم اكتشاف انتقال إلى عنوان غير مصرّح به. تم إيقاف التحميل لحماية حسابك.';
	@override String statusMismatchBlockedHost({required Object host}) => 'محظور: ${host}';
	@override String get statusOa401Title => 'جلسة OA غير مصرّح بها';
	@override String get statusOa401Hint => 'أرجعت خدمة OA خطأ عدم التصريح. يرجى تسجيل الدخول مرة أخرى.';
	@override String get actionRetry => 'إعادة المحاولة';
	@override String get actionRestartSso => 'تسجيل الدخول مرة أخرى';
	@override String get webviewSlotHint => 'حاوية صفحة OA (التكامل في W3)';
	@override String get badgeDelegated => 'عبر OA';
	@override String get markerNoE2ee => 'مستضاف مؤسسيًا · بدون تشفير طرف إلى طرف';
	@override String senderVia({required Object origin}) => 'أُرسل عبر ${origin}';
	@override String get ssoIssuing => 'جارٍ طلب رمز تسجيل الدخول الموحد…';
	@override String ssoCountdown({required Object seconds}) => 'الرمز صالح لمدة ${seconds} ثانية. يرجى تسجيل الدخول قريبًا.';
	@override String get workbenchTitle => 'مساحة العمل';
	@override String get inboundTitle => 'تسجيل الدخول بهوية OA';
	@override String get startInbound => 'التحقق من الهوية عبر OA';
	@override String get accountChoice => 'اربط حساب IMBoy موجوداً أو اختر صراحة إنشاء حساب جديد.';
	@override String get confirmLink => 'تأكيد ربط الحساب الحالي';
	@override String get useExistingAccount => 'الدخول إلى حساب IMBoy موجود';
	@override String get confirmCreate => 'تأكيد إنشاء حساب IMBoy جديد';
	@override String get apps => 'التطبيقات';
	@override String get ssoInboundTitle => 'تسجيل الدخول بحساب جهة خارجية';
	@override String get ssoStartInbound => 'تسجيل الدخول باستخدام حساب مؤسستك';
}

// Path: error
class _Translations$error$ar_SA extends Translations$error$zh_CN {
	_Translations$error$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get restartRequired => 'إعادة تشغيل مطلوبة';
	@override String get pleaseCheckNetwork => 'يرجى التحقق من إعدادات الشبكة الخاصة بك.';
	@override String get networkTroubleshootingStep1 => '1. افتح إعدادات الهاتف وقم بإبقاء مفتاح Wi-Fi قيد التشغيل.';
	@override String get networkTroubleshootingStep2 => '2. افتح إعدادات الهاتف - عام - بيانات الهاتف المحمول، وقم بإبقاء مفتاح بيانات الهاتف المحمول قيد التشغيل.';
	@override String get networkTroubleshootingStep3 => '3. إذا كنت لا تزال غير قادر على الاتصال بالشبكة، يرجى التحقق مما إذا كان Wi-Fi المتصل بالهاتف متصلاً بالإنترنت أو استشارة مشغل الشبكة.';
	@override String get suggestCheckNetwork => 'يُقترح التحقق من إعدادات الشبكة.';
	@override String get e2eeErrTimeout => 'انتهت مهلة التشفير، تحقق من الشبكة وأعد المحاولة';
	@override String get e2eeErrNetwork => 'خطأ شبكة، فشل التشفير، لم تُرسل الرسالة';
	@override String get e2eeErrPolicyNotReady => 'سياسة التشفير من الطرف إلى الطرف ليست جاهزة بعد، حاول مرة أخرى لاحقاً';
	@override String get liveRoomTitleRequired => 'أدخل العنوان';
}

// Path: group
class _Translations$group$ar_SA extends Translations$group$zh_CN {
	_Translations$group$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get enterSameGroup => 'انضم إلى نفس المجموعة مع الأصدقاء من حولك';
	@override String get enterTheGroup => 'الانضمام إلى هذه المجموعة';
	@override String get groupAlias => 'لقبي في هذه المجموعة';
	@override String get groupAlbum => 'ألبوم المجموعة';
	@override String get groupDissolve => 'حلّ الدردشة الجماعية';
	@override String get groupLeave => 'مغادرة الدردشة الجماعية';
	@override String get groupMembers => 'أعضاء الدردشة الجماعية';
	@override String get groupName => 'اسم الدردشة الجماعية';
	@override String get mutualGroupsWithHer => 'المجموعات المشتركة بيني وبينه';
	@override String get groupOwner => 'Owner';
	@override String get groupAdmin => 'Admin';
	@override String get groupGuest => 'ضيف';
	@override String get setAdmin => 'تعيين مشرفًا';
	@override String get selectGroup => 'اختيار مجموعة';
	@override String get sureToDissolveGroup => 'هل أنت متأكد من حل هذه المجموعة؟';
	@override String get sureToLeaveGroup => 'هل أنت متأكد من مغادرة هذه المجموعة؟';
	@override String get groupAlbumNameHint => 'أدخل اسم الألبوم';
	@override String get groupAlbumRenameTitle => 'إعادة تسمية الألبوم';
	@override String get groupAlbumRenamed => 'تمت إعادة تسمية الألبوم';
	@override String get groupAlbumUnnamed => 'ألبوم بدون اسم';
	@override String groupAlbumPhotoCount({required Object count}) => '${count} صورة';
	@override String get groupAlbumPhotoIdMissing => 'معرّف الصورة مفقود، لا يمكن عرض التفاصيل';
	@override String get groupAlbumPhotoListTitle => 'صور الألبوم';
	@override String groupAlbumPhotoSelectedCount({required Object count}) => 'محدد: ${count}';
	@override String get groupAlbumPhotoEmpty => 'لا توجد صور';
	@override String get groupAlbumPhotoUrlMissing => 'عنوان الصورة مفقود، لا يمكن الفتح';
	@override String get groupAlbumPhotoUrlInvalid => 'عنوان الصورة غير صالح';
	@override String get groupAlbumPhotoDetailTitle => 'تفاصيل الصورة';
	@override String get groupAlbumPhotoSetCover => 'تعيين كغلاف';
	@override String get groupAlbumPhotoPrev => 'السابق';
	@override String get groupAlbumPhotoLikeCount => 'الإعجابات';
	@override String get groupAlbumPhotoCommentCount => 'التعليقات';
	@override String get groupAlbumPhotoMyLike => 'إعجابي';
	@override String get groupAlbumPhotoIdLabel => 'معرّف الصورة';
	@override String get e2eeKeyManagement => 'إدارة مفاتيح E2EE';
	@override String get e2eeKeyManagementSubtitle => 'نسخ احتياطي واستعادة وإدارة مفاتيح التشفير من طرف إلى طرف';
	@override String get e2eeTitle => 'التشفير من طرف إلى طرف';
	@override String get e2eeEnableConfirm => 'بعد التفعيل، سيتم تشفير رسائل المجموعة من طرف إلى طرف ولن تُقرأ إلا على أجهزة الأعضاء. لا يمكن التراجع عن هذا الإجراء. هل تريد التفعيل؟';
	@override String get groupInfo => 'معلومات الدردشة الجماعية';
	@override String get groupMemberRoleLabel => 'عضو';
	@override String noMemberWithRole({required Object roleName}) => 'لا يوجد ${roleName}';
	@override String get moreActions => 'المزيد من الإجراءات';
	@override String get touchContactAddMember => 'انقر على جهة الاتصال لإضافتها كعضو في المجموعة';
	@override String get groupCreated => 'تم إنشاء الدردشة الجماعية';
	@override String get groupCreatedSuccess => 'تم إنشاء الدردشة الجماعية بنجاح، ودعوتك إلى إكمال معلومات المجموعة أو الدخول مباشرة إلى الدردشة الجماعية';
	@override String get enterGroupChat => 'الدخول إلى الدردشة الجماعية';
	@override String get perfectionGroupInfo => 'إكمال معلومات المجموعة';
	@override String get transferAndLeave => 'نقل الملكية والمغادرة';
	@override String get sureToTransferAndLeave => 'ستنقل ملكية المجموعة وتغادرها. هل تريد المتابعة؟';
	@override String get transferredButLeaveFailed => 'تم نقل الملكية، لكن فشلت المغادرة. حاول مجددًا';
	@override String get noEligibleSuccessor => 'لا يوجد عضو متاح للنقل';
	@override String get searchLoadedMembers => 'البحث في الأعضاء المحمّلين فقط';
}

// Path: groupCategory
class _Translations$groupCategory$ar_SA extends Translations$groupCategory$zh_CN {
	_Translations$groupCategory$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'مجلدات المجموعات';
	@override String get createCategory => 'إنشاء مجلد';
	@override String get categoryName => 'اسم المجلد';
	@override String get noCategory => 'لا توجد مجلدات';
	@override String get deleteCategory => 'حذف المجلد';
	@override String get deleteCategoryConfirm => 'حذف هذا المجلد؟ لن تُحذف المجموعات.';
	@override String get categoryDeleted => 'تم حذف المجلد';
	@override String get renameCategory => 'إعادة تسمية المجلد';
	@override String get categoryRenamed => 'تمت إعادة تسمية المجلد';
	@override String get renameFailed => 'تعذّرت إعادة التسمية، أعد المحاولة';
	@override String get deleteFailed => 'تعذّر الحذف، أعد المحاولة';
	@override String get categoryDetailTip => 'يمكن إدارة مجموعات هذا المجلد عبر «نقل إلى مجلد» في قائمة المجموعات';
}

// Path: groupDiscovery
class _Translations$groupDiscovery$ar_SA extends Translations$groupDiscovery$zh_CN {
	_Translations$groupDiscovery$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'اكتشاف المجموعات';
	@override String get searchHint => 'البحث عن مجموعات عامة';
	@override String get allCategories => 'الكل';
	@override String get sortPopular => 'الأكثر رواجاً';
	@override String get sortNewest => 'الأحدث';
	@override String get emptyTitle => 'لا توجد مجموعات عامة حالياً، عُد لاحقاً';
	@override String get searchEmpty => 'لا توجد مجموعات عامة مطابقة';
}

// Path: groupList
class _Translations$groupList$ar_SA extends Translations$groupList$zh_CN {
	_Translations$groupList$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get attrAll => 'الكل';
	@override String get attrOwner => 'أنشأتها';
	@override String get attrManager => 'أديرها';
	@override String get attrJoin => 'أنضم إليها';
	@override String get refresh => 'تحديث';
}

// Path: groupSchedule
class _Translations$groupSchedule$ar_SA extends Translations$groupSchedule$zh_CN {
	_Translations$groupSchedule$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'جدول المجموعة';
	@override String get createSchedule => 'إنشاء فعالية';
	@override String get scheduleTitle => 'العنوان';
	@override String get selectDate => 'اختيار التاريخ';
	@override String get selectTime => 'اختيار الوقت';
	@override String get location => 'الموقع';
	@override String get noSchedule => 'لا توجد فعاليات';
	@override String get startTime => 'البدء';
	@override String get endTime => 'الانتهاء';
	@override String get participants => 'المشاركون';
	@override String get statusCancelled => 'ملغى';
	@override String get statusInProgress => 'جارٍ';
	@override String get statusNotStarted => 'لم يبدأ بعد';
	@override String get statusEnded => 'انتهى';
	@override String get cancelSuccess => 'تم إلغاء الفعالية';
	@override String get cancelFailed => 'تعذّر الإلغاء، حاول لاحقاً';
	@override String get confirmAttend => 'تأكيد الحضور';
	@override String get declineAttend => 'لن أحضر';
	@override String get cancelSchedule => 'إلغاء الفعالية';
	@override String get scheduleIdMissing => 'معرّف الفعالية مفقود، لا يمكن عرض التفاصيل';
	@override String get untitledSchedule => 'موعد بدون عنوان';
	@override String get cardViewAndAttend => 'عرض التفاصيل وتأكيد الحضور';
	@override String allParticipants({required Object count}) => 'جميع المشاركين (${count})';
	@override String attendSummary({required Object attending, required Object total}) => 'يشارك ${attending}/${total}';
	@override String get cardViewDetail => 'عرض التفاصيل';
	@override String get collapseParticipants => 'طي';
	@override String duration({required Object minutes}) => 'المدة المتوقعة ${minutes} دقيقة';
	@override String get hintToday => 'اليوم';
	@override String get hintTomorrow => 'غدًا';
	@override String get organizer => 'المنظّم';
	@override String get participantAttending => 'شارك';
	@override String get participantDeclined => 'رفض';
	@override String get participantPending => 'بانتظار الرد';
	@override String remindBefore({required Object minutes}) => 'تذكير قبل البدء بـ ${minutes} دقيقة';
	@override String get sectionLater => 'لاحقًا';
	@override String get sectionThisWeek => 'هذا الأسبوع';
	@override String get sectionToday => 'اليوم';
	@override String startsHint({required Object hint, required Object time}) => 'يبدأ ${hint} الساعة ${time}';
}

// Path: groupTag
class _Translations$groupTag$ar_SA extends Translations$groupTag$zh_CN {
	_Translations$groupTag$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'وسوم المجموعة';
	@override String get addTag => 'إضافة وسم';
	@override String get tagName => 'اسم الوسم';
	@override String get noTag => 'لا توجد وسوم';
	@override String get removeTitle => 'إزالة الوسم';
	@override String get removeConfirm => 'إزالة هذا الوسم؟';
}

// Path: groupTask
class _Translations$groupTask$ar_SA extends Translations$groupTask$zh_CN {
	_Translations$groupTask$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'المهام';
	@override String get createTask => 'إنشاء مهمة';
	@override String get editTask => 'تعديل المهمة';
	@override String get taskTitle => 'عنوان المهمة';
	@override String get taskDescription => 'وصف المهمة';
	@override String get deadline => 'الموعد النهائي';
	@override String get noDeadline => 'بلا موعد نهائي';
	@override String get noTask => 'لا توجد مهام';
	@override String get all => 'الكل';
	@override String get pending => 'قيد التنفيذ';
	@override String get completed => 'مكتملة';
	@override String get taskSubmitted => 'تم إرسال المهمة';
	@override String get submitTask => 'إرسال المهمة';
	@override String get overdue => 'متأخرة';
	@override String daysLeft({required Object days}) => 'الموعد النهائي بعد ${days} يوماً';
	@override String hoursLeft({required Object hours}) => 'الموعد النهائي بعد ${hours} ساعة';
	@override String get dueSoon => 'الموعد قريب';
	@override String get submitFailed => 'تعذّر الإرسال، حاول لاحقاً';
	@override String get pendingReview => 'قيد المراجعة';
	@override String get taskIdMissing => 'معرّف المهمة مفقود، لا يمكن عرض التفاصيل';
	@override String get taskIdMissingSubmit => 'معرّف المهمة مفقود، لا يمكن الإرسال';
	@override String publishedAt({required Object time}) => 'نُشر ${time}';
	@override String completedAt({required Object time}) => 'اكتمل في ${time}';
}

// Path: groupVote
class _Translations$groupVote$ar_SA extends Translations$groupVote$zh_CN {
	_Translations$groupVote$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'استطلاعات المجموعة';
	@override String get createVote => 'إنشاء استطلاع';
	@override String get voteTitle => 'سؤال الاستطلاع';
	@override String get noVote => 'لا توجد استطلاعات';
	@override String get voteEnded => 'انتهى التصويت';
	@override String totalVotes({required Object count}) => 'إجمالي ${count} صوتاً';
	@override String get voteSuccess => 'تم التصويت';
	@override String get cancelVoteSuccess => 'تم إلغاء التصويت';
	@override String get eachOptionPerLine => 'خيار واحد في كل سطر';
	@override String get statusInProgress => 'جارٍ';
	@override String get updateVote => 'تعديل الاستطلاع';
	@override String get cancelMyVote => 'إلغاء تصويتي';
	@override String get voteIdMissing => 'معرّف الاستطلاع مفقود، لا يمكن عرض التفاصيل';
	@override String participantCount({required Object count}) => 'المشاركون: ${count}';
	@override String get singleChoice => 'خيار واحد';
	@override String get multipleChoice => 'خيارات متعددة';
	@override String get endVote => 'إنهاء التصويت';
	@override String get alreadyVoted => 'تم التصويت';
	@override String selectedCount({required Object count}) => 'تم اختيار ${count}';
	@override String voteCount({required Object count}) => '${count} صوت';
}

// Path: main
class _Translations$main$ar_SA extends Translations$main$zh_CN {
	_Translations$main$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get totalAssets => 'إجمالي الأصول';
	@override String get album => 'ألبوم';
	@override String get appSize => 'حجم التطبيق';
	@override String get arSa => 'العربية (السعودية)';
	@override String get audio => 'صوت';
	@override String get barcodeFound => 'تم العثور على الباركود!';
	@override String get botQianFan => 'روبوت Qianfan';
	@override String get liveRoomWhipLabel => 'عنوان بث WHIP';
	@override String get liveRoomWhepLabel => 'عنوان استقبال WHEP';
	@override String get cache => 'الذاكرة المؤقتة';
	@override String get camera => 'تصوير';
	@override String changeParam({required Object param}) => 'تعديل ${param}';
	@override String get chooseFromAlbum => 'اختيار من الألبوم';
	@override String get clean => 'تنظيف';
	@override String codeSentToParam({required Object param}) => 'تم إرسال رمز التحقق إلى ${param}';
	@override String get collected => 'تمت الإضافة إلى المفضلة';
	@override String get completed => 'مكتمل';
	@override String get copied => 'تم النسخ';
	@override String get darkModel => 'الوضع الداكن';
	@override String get deDd => 'الألمانية (ألمانيا)';
	@override String get disable => 'تعطيل';
	@override String get enUs => 'الإنجليزية (الولايات المتحدة)';
	@override String get enable => 'تمكين';
	@override String get expired => 'منتهية الصلاحية';
	@override String get e2eeCollectRotating => 'يجري تدوير المفاتيح، حاول مجددًا لاحقًا';
	@override String get e2eeCollectUnsupported => 'الخادم لا يدعم بعد المفضلة المشفرة من الطرف إلى الطرف، يرجى ترقية الخادم';
	@override String get favorites => 'المفضلة';
	@override String get female => 'أنثى';
	@override String get followSystem => 'اتباع النظام';
	@override String get frFr => 'الفرنسية (فرنسا)';
	@override String get from => 'من';
	@override String get good => 'رائع';
	@override String get hangup => 'إنهاء المكالمة';
	@override String get iAm => 'أنا';
	@override String get itIt => 'الإيطالية (إيطاليا)';
	@override String get jaJp => 'اليابانية (اليابان)';
	@override String get keepSecret => 'سري';
	@override String get lastActiveTime => 'آخر نشاط';
	@override String get lastSeenHide => 'إخفاء الحالة عبر الإنترنت';
	@override String get lastSeenNever => 'لم يسجل الدخول أبداً';
	@override String lastSeenWeeksAgo({required Object param}) => 'منذ ${param} أسبوع';
	@override String lastSeenExactTime({required Object param}) => 'آخر اتصال ${param}';
	@override String get licenseAgreement => 'اتفاقية ترخيص البرنامج والخدمة';
	@override String get loudspeaker => 'مكبر صوت';
	@override String get makeYourselfInvisible => 'اجعل نفسك غير مرئي';
	@override String get makeYourselfVisible => 'اجعل نفسك مرئياً';
	@override String get male => 'ذكر';
	@override String get manage => 'إدارة';
	@override String get markStar => 'إضافة إلى المفضلة';
	@override String get multiSelect => 'تحديد متعدد';
	@override String get myFavorites => 'مفضلاتي';
	@override String get myLive => 'بثي المباشر';
	@override String get name => 'الاسم';
	@override String numUnit({required Object param}) => '${param} عنصر';
	@override String get openInBrowser => 'فتح في المتصفح';
	@override String get or => 'أو';
	@override String get otherParty => 'الطرف الآخر';
	@override String get packageSize => 'حجم الحزمة';
	@override String get peerHasHungUp => 'قام الطرف الآخر بإنهاء المكالمة';
	@override String get play => 'تشغيل';
	@override String pleaseInputParam({required Object param}) => 'يرجى إدخال ${param}';
	@override String get pleaseSelect => 'يرجى الاختيار';
	@override String get quote => 'اقتباس';
	@override String get recentlyUsed => 'استخدمت مؤخراً';
	@override String get releaseEnd => 'اترك للإنهاء';
	@override String get memberDetail => 'تفاصيل العضو';
	@override String get replied => 'تم الرد';
	@override String get ringing => 'جارٍ الرنين...';
	@override String get ruRu => 'الروسية (روسيا)';
	@override String selectedCount({required Object count}) => 'تم التحديد (${count})';
	@override String get selected => 'تم التحديد';
	@override String get sent => 'تم الإرسال';
	@override String get sentByMe => 'أرسلته';
	@override String setParam({required Object param}) => 'تعيين ${param}';
	@override String get setting => 'الإعدادات';
	@override String get siginQ => 'لديك حساب بالفعل؟';
	@override String get source => 'المصدر';
	@override String get speakingTooShort => 'مدة التحدث قصيرة جداً';
	@override String get speed => 'السرعة';
	@override String get stillNeeded => 'لا يزال مطلوباً';
	@override String get storageSpace => 'مساحة التخزين';
	@override String get text => 'نص';
	@override String get thisWeek => 'هذا الأسبوع';
	@override String get titleMine => 'أنا';
	@override String get tooBad => 'سيء جداً';
	@override String get tryAgainQ => 'هل تريد المحاولة مرة أخرى؟';
	@override String get type => 'النوع';
	@override String get unanswered => 'لم يتم الرد';
	@override String get unnamed => 'بدون اسم';
	@override String get usedSpace => 'المساحة المستخدمة';
	@override String get you => 'أنت';
	@override String get zhCn => 'الصينية المبسطة';
	@override String get zhHant => 'الصينية التقليدية';
	@override String get bound => 'تم الربط';
	@override String get correct => 'صحيح';
	@override String get pendingInput => 'في انتظار الإدخال';
	@override String get lengthCheck => 'فحص الطول';
	@override String get bugReport => 'تقرير خطأ';
	@override String get deleting => 'جارٍ الحذف...';
	@override String get publish => 'نشر';
	@override String get privacyPolicy => 'سياسة الخصوصية';
	@override String get termsOfService => 'شروط الخدمة';
	@override String get saving => _root.common.loading;
	@override String get systemDefault => 'الافتراضي للنظام';
	@override String get gradientBlue => 'تدرج أزرق';
	@override String get gradientPurple => 'تدرج بنفسجي';
	@override String get copiedToClipboard => 'تم النسخ إلى الحافظة';
	@override String get destroyTime => 'وقت التدمير';
	@override String get previewEffect => 'معاينة التأثير';
	@override String get thisIsTitleText => 'هذا نص عنوان';
	@override String get thisIsAuxiliaryText => 'هذا نص توضيحي مساعد';
	@override String get toBeCompleted => 'يجب إكماله';
	@override String get availableCount => 'قابل للاختيار';
	@override String get mostUsed => 'الأكثر استخداماً';
	@override String get school => 'المدرسة';
	@override String get hobbiesAndInterests => 'الهوايات والاهتمامات';
	@override String get interests => 'الاهتمامات';
	@override String get selectFromAlbum => 'اختيار من الألبوم';
	@override String get volumeUp => 'زيادة الصوت';
	@override String get volumeDown => 'خفض الصوت';
	@override String fastRewind({required Object seconds}) => 'ترجيع سريع ${seconds} ثانية';
	@override String get pleaseTryAgain => 'يرجى المحاولة مرة أخرى';
	@override String get secret => 'سري';
	@override String get takePhoto => 'التقاط صورة';
	@override String get deletingInProgressPleaseWait => 'جارٍ الحذف، يرجى الانتظار...';
	@override String get collecting => 'جارٍ الإضافة إلى المفضلة...';
	@override String get user => 'مستخدم';
	@override String get recommended => 'مُوصى به';
	@override String get larger => 'أكبر';
	@override String get fillIn => 'ملء';
	@override String get msgProtectedByComplianceKey => 'الرسائل محمية بمفتاح الامتثال';
	@override String inviterLabel({required Object uid}) => 'الداعي: ${uid}';
	@override String inviteeLabel({required Object uid}) => 'المدعو: ${uid}';
	@override String get mySentTab => 'المُرسلة';
	@override String get reject => 'رفض';
	@override String get myOrders => 'طلباتي';
	@override String get purchaseUnlockHint => 'بعد الشراء يُفتح سجل رسائل القناة والتحديثات القادمة.';
	@override String get payingDots => 'جارٍ الدفع...';
	@override String get purchaseAndUnlock => 'شراء وفتح';
	@override String get orderDetail => 'تفاصيل الطلب';
	@override String orderAmountLabel({required Object currency, required Object amount}) => 'المبلغ: ${currency} ${amount}';
	@override String channelPriceLabel({required Object currency, required Object amount}) => 'السعر: ${currency} ${amount}';
	@override String get e2eeKeyRecoveryTitle => 'إدارة مفاتيح التشفير من طرف إلى طرف';
	@override String get e2eeRecoveryMethods => 'طرق استعادة المفتاح';
	@override String get e2eeDangerousOps => 'إجراءات خطرة';
	@override String get e2eeKeyIdLabel => 'معرّف المفتاح';
	@override String get e2eeWarnIrreversible => '• هذا الإجراء غير قابل للتراجع';
	@override String get e2eeWarnNeedRestoreOrNew => '• يجب الاستعادة من نسخة أو إنشاء مفتاح جديد';
	@override String get gotIt => 'فهمت';
	@override String get webQRLoggingIn => 'جارٍ الدخول...';
	@override String get webQRExpired => 'انتهت صلاحية رمز QR';
	@override String get webQRRefresh => 'تحديث رمز QR';
	@override String get webSwitchToQR => 'الدخول برمز QR';
	@override String get e2eeErrDefault => 'فشل التشفير من طرف إلى طرف، لم تُرسل الرسالة';
	@override String get e2eeErrPeerDeviceNotReady => 'لم تكتمل إعدادات الأمان على أجهزة بعض الأعضاء، لم تُرسل الرسالة؛ يُرجى المحاولة لاحقاً';
	@override String get liveRoomTitleLabel => 'عنوان الغرفة';
	@override String get liveRoomTitleHint => 'أدخل عنوان الغرفة';
	@override String get lightModel => 'الوضع الفاتح';
	@override String get e2eeErrComplianceChanged => 'تغيّر مفتاح تدقيق الامتثال، ولم تُرسل الرسالة. أكّد تدوير المفتاح ثم أعد المحاولة';
	@override String get e2eeErrComplianceUnavailable => 'مفتاح الامتثال غير متاح حالياً، ولم تُرسل الرسالة. حاول لاحقاً';
	@override String get e2eeErrComplianceExpired => 'انتهت صلاحية مفتاح الامتثال، يرجى التواصل مع المسؤول';
	@override String get complianceKeyRotationConfirmed => 'تم تأكيد تدوير مفتاح الامتثال، يمكنك إعادة إرسال الرسالة';
	@override String get complianceKeyRotationNoPending => 'لا يوجد تغيير مفتاح في انتظار التأكيد';
	@override String get e2eeErrDeviceNotReady => 'لم تكتمل التهيئة الأمنية لهذا الجهاز. سجّل الخروج ثم سجّل الدخول من جديد وأعد المحاولة';
	@override String get e2eeErrProtocolMismatch => 'هناك خلل في إعداد بروتوكول التشفير. حدّث التطبيق ثم أعد المحاولة';
	@override String get e2eeErrPeerSuiteUnsupported => 'جهاز الطرف الآخر لا يدعم حزمة التشفير المطلوبة، ولم يتم إرسال الرسالة؛ اطلب منه تحديث التطبيق ثم أعد المحاولة';
	@override String get e2eeErrSessionExportFailed => 'تعذّر إنشاء مفتاح جلسة المجموعة. حاول لاحقاً';
	@override String get complianceKeyInfoTitle => 'مفتاح تدقيق الامتثال';
	@override String get complianceKeyInfoServerKey => 'المفتاح العام الصادر من الخادم';
	@override String get complianceKeyInfoLocalPin => 'التثبيت المحلي (TOFU)';
	@override String get complianceKeyInfoKeyId => 'معرّف المفتاح (ID)';
	@override String get complianceKeyInfoAlgorithm => 'الخوارزمية';
	@override String get complianceKeyInfoFingerprint => 'بصمة المفتاح العام';
	@override String get complianceKeyInfoFetchedAt => 'وقت الجلب';
	@override String get complianceKeyInfoPinnedAt => 'وقت التثبيت';
	@override String get complianceKeyInfoPinnedNone => 'لم يُثبَّت بعد (سيُثبَّت تلقائياً عند الجلب التالي)';
	@override String get complianceKeyInfoChangedWarning => '⚠️ المفتاح العام للامتثال الصادر من الخادم لا يطابق التثبيت المحلي! إذا لم يكن هذا تدويراً مقصوداً من المسؤول، فتواصل مع المسؤول فوراً وأوقف إرسال الرسائل المشفّرة.';
	@override String get complianceKeyInfoRefreshFailed => 'فشل الجلب، تحقق من الشبكة ثم أعد المحاولة';
	@override String get complianceKeyInfoHint => 'يُستخدم مفتاح تدقيق الامتثال للتشفير المزدوج في وضع compliance_e2ee. إذا اختلفت البصمة أعلاه عن البصمة التي أعلنها المسؤول، فقد يكون الخادم قد عُبث به.';
	@override String get safetyNumberTitle => 'التحقق من رمز الأمان';
	@override String get safetyNumberHint => 'قارن رمز الأمان مع الطرف الآخر وجهاً لوجه أو عبر الهاتف. إذا تطابق الرمزان فهذا يعني أن اتصالكما ليس خاضعاً لتنصت وسيط؛ وإذا اختلف فأوقف المحادثة فوراً وتحقق من هوية الطرف الآخر عبر قناة أخرى. تُحفظ حالة التحقق على هذا الجهاز فقط.';
	@override String get safetyNumberCopy => 'نسخ';
	@override String get safetyNumberCopied => 'تم النسخ';
	@override String get safetyNumberMarkVerified => 'وضع علامة تم التحقق';
	@override String get safetyNumberMarkedVerified => 'تم وضع علامة تم التحقق';
	@override String get safetyNumberPeerDevice => 'جهاز الطرف الآخر';
	@override String get safetyNumberNoDevices => 'لم يفعّل الطرف الآخر التشفير من طرف إلى طرف بعد';
	@override String get safetyNumberVerifyFailed => 'تعذّر الحصول على رمز الأمان. حاول لاحقاً';
	@override String get safetyNumberReporting => 'جارٍ الإبلاغ عن نتيجة التحقق...';
	@override String get safetyNumberReportRejected => 'رفض الخادم حدث التحقق هذا (التوقيع أو الصلاحية غير مطابقين)، ولم تُوضع العلامة';
	@override String get safetyNumberReportUnavailable => 'تعذّر الحصول على معلومات الجهاز، ولم يُرسل الإبلاغ';
	@override String get safetyNumberVerified => '✓ تم التحقق';
	@override String get safetyNumberNotVerified => 'غير مُتحقق';
	@override String safetyNumberDeviceCount({required Object count}) => '${count} أجهزة';
	@override String get complianceKeyNotConfigured => 'لم يتم تكوين مفتاح تدقيق الامتثال لهذا النشر';
	@override String get mineContent => 'المحتوى الخاص بي';
	@override String get mineCommonEntries => 'الوصول السريع';
	@override String get mineManagementSupport => 'الإدارة والدعم';
	@override String get mineSettingsSupport => 'الإعدادات والدعم';
	@override String get mineStorageUsage => 'إدارة الاستخدام';
}

// Path: mention
class _Translations$mention$ar_SA extends Translations$mention$zh_CN {
	_Translations$mention$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get mentionAll => 'الجميع';
	@override String get mentionAllHint => 'إشعار جميع أعضاء المجموعة';
	@override String get noMatchedMember => 'لا يوجد أعضاء مطابقون';
	@override String get title => '@إشارات';
	@override String get noMention => 'لا توجد إشارات';
	@override String get allRead => 'تمت قراءة الكل';
	@override String get mentionAllDenied => 'للمشرفين فقط استخدام @الجميع';
	@override String get navInfoMissing => 'معلومات موقع الرسالة مفقودة، لا يمكن الانتقال';
	@override String get pickButtonTooltip => '@إشارة إلى عضو';
}

// Path: momentFriendPicker
class _Translations$momentFriendPicker$ar_SA extends Translations$momentFriendPicker$zh_CN {
	_Translations$momentFriendPicker$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get confirm => 'موافق';
	@override String confirmWithCount({required Object count}) => 'موافق(${count})';
	@override String selectedCount({required Object count}) => 'تم اختيار ${count}';
	@override String get emptyFriends => 'لا يوجد أصدقاء';
	@override String get tagLoadFailed => 'تعذّر تحميل الوسوم';
	@override String get searchHint => 'ابحث عن أصدقاء';
}

// Path: momentNotify
class _Translations$momentNotify$ar_SA extends Translations$momentNotify$zh_CN {
	_Translations$momentNotify$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'التفاعلات';
	@override String get emptyTitle => 'لا توجد إشعارات جديدة';
	@override String get emptyHint => 'تظهر هنا إعجابات الأصدقاء وتعليقاتهم على لحظاتك';
	@override String get actionLike => 'أعجب بلحظتك';
	@override String get actionComment => 'علّق';
	@override String get markAllRead => 'قراءة الكل';
	@override String get clearAll => 'مسح الكل';
	@override String get clearConfirmTitle => 'مسح كل الإشعارات؟';
	@override String get clearConfirmMessage => 'لا يمكن التراجع عن هذا الإجراء';
	@override String get confirm => 'موافق';
	@override String get cancel => 'إلغاء';
	@override String get delete => 'حذف';
	@override String get loadFailed => 'تعذّر التحميل، حاول لاحقاً';
}

// Path: organization
class _Translations$organization$ar_SA extends Translations$organization$zh_CN {
	_Translations$organization$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$organization$common$ar_SA common = _Translations$organization$common$ar_SA._(_root);
	@override late final _Translations$organization$home$ar_SA home = _Translations$organization$home$ar_SA._(_root);
	@override late final _Translations$organization$detail$ar_SA detail = _Translations$organization$detail$ar_SA._(_root);
	@override late final _Translations$organization$members$ar_SA members = _Translations$organization$members$ar_SA._(_root);
	@override late final _Translations$organization$invitations$ar_SA invitations = _Translations$organization$invitations$ar_SA._(_root);
	@override late final _Translations$organization$departments$ar_SA departments = _Translations$organization$departments$ar_SA._(_root);
	@override late final _Translations$organization$picker$ar_SA picker = _Translations$organization$picker$ar_SA._(_root);
	@override late final _Translations$organization$inviteColleagues$ar_SA inviteColleagues = _Translations$organization$inviteColleagues$ar_SA._(_root);
	@override late final _Translations$organization$inviteQr$ar_SA inviteQr = _Translations$organization$inviteQr$ar_SA._(_root);
	@override late final _Translations$organization$directory$ar_SA directory = _Translations$organization$directory$ar_SA._(_root);
	@override late final _Translations$organization$memberDetail$ar_SA memberDetail = _Translations$organization$memberDetail$ar_SA._(_root);
	@override late final _Translations$organization$manage$ar_SA manage = _Translations$organization$manage$ar_SA._(_root);
	@override late final _Translations$organization$contactEntry$ar_SA contactEntry = _Translations$organization$contactEntry$ar_SA._(_root);
	@override late final _Translations$organization$hub$ar_SA hub = _Translations$organization$hub$ar_SA._(_root);
	@override late final _Translations$organization$wsMembers$ar_SA wsMembers = _Translations$organization$wsMembers$ar_SA._(_root);
	@override late final _Translations$organization$tools$ar_SA tools = _Translations$organization$tools$ar_SA._(_root);
	@override late final _Translations$organization$chart$ar_SA chart = _Translations$organization$chart$ar_SA._(_root);
	@override late final _Translations$organization$experienceUi$ar_SA experienceUi = _Translations$organization$experienceUi$ar_SA._(_root);
}

// Path: passport
class _Translations$passport$ar_SA extends Translations$passport$zh_CN {
	_Translations$passport$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get loginHistoryToggle => 'إظهار سجل تسجيل الدخول';
	@override String get hintEmail => 'أدخل بريدك الإلكتروني';
	@override String get hintMobile => 'أدخل رقم هاتفك';
	@override String get hintPassword => 'أدخل كلمة المرور';
	@override String get hintVerifyCode => 'أدخل رمز التحقق';
	@override String get getVerifyCode => 'احصل على الرمز';
	@override String get oneKeyLogin => 'تسجيل الدخول بنقرة واحدة';
	@override String get qrCodeExpired => 'انتهت صلاحية رمز QR، امسحه ضوئياً من جديد';
	@override String get qrCodeUsed => 'تم استخدام رمز QR هذا بالفعل';
	@override String get qrLoginCancelled => 'تم إلغاء تسجيل الدخول';
	@override String get qrLoginConfirming => 'جارٍ تسجيل الدخول...';
	@override String get qrLoginCancelledByMe => 'تم إلغاء تسجيل الدخول';
	@override String get qrConnecting => 'جارٍ الاتصال...';
	@override String get qrWebLoginTitle => 'تأكيد تسجيل الدخول عبر الويب';
	@override String get qrWebLoginDesc => 'يرجى تأكيد ما إذا كنت تريد تسجيل الدخول إلى هذا الحساب على الويب';
	@override String get qrLoginAction => 'تأكيد تسجيل الدخول';
	@override String get qrLoginLoggedIn => 'تم تسجيل الدخول';
	@override String get qrLoginSuccess => 'تم تسجيل الدخول بنجاح';
	@override String get alipayNotSupportedWeb => 'تسجيل الدخول عبر Alipay غير مدعوم على الويب';
	@override String get oneKeyNotSupportedWeb => 'تسجيل الدخول بنقرة واحدة غير مدعوم على الويب';
	@override String get oneKeyInitFailed => 'فشل تهيئة تسجيل الدخول بنقرة واحدة، حاول لاحقًا';
	@override String get oneKeyNoSimCard => 'الشبكة الحالية غير مدعومة أو لا توجد شريحة SIM في الهاتف';
	@override String get cannotGetScreenSize => 'تعذر الحصول على حجم الشاشة';
	@override String get oneKeyFailedRetry => 'فشل تسجيل الدخول بنقرة واحدة، تحقق من الشبكة وحاول مجددًا';
}

// Path: splash
class _Translations$splash$ar_SA extends Translations$splash$zh_CN {
	_Translations$splash$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get slogan => 'تواصل بحرية وبدون قيود';
}

// Path: talkRecord
class _Translations$talkRecord$ar_SA extends Translations$talkRecord$zh_CN {
	_Translations$talkRecord$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get uploadProgressRegister => 'جارٍ تحضير الرفع';
	@override String get uploadProgressUpload => 'جارٍ رفع الصوت';
	@override String get uploadProgressConfirm => 'جارٍ تأكيد الصوت';
	@override String get uploadProgressSubmitting => 'جارٍ إرسال الحفظ';
	@override String get uploadProgressCompleted => 'تم الإرسال؛ معالجة الصوت قيد الانتظار';
	@override String get uploadProgressFailed => 'الرفع غير مكتمل؛ يمكن إعادة المحاولة';
	@override String uploadProgressParts({required Object confirmed, required Object total}) => 'المقاطع المؤكدة: ${confirmed}/${total}';
	@override String get aiServicesTitle => 'خدمات الذكاء الاصطناعي';
	@override String get aiServicesSubtitle => 'استخدم حسابات API الخاصة بك. يفرض المزوّدون رسوم الاستخدام.';
	@override String get aiMinimaxTitle => 'MiniMax';
	@override String get aiZhipuTitle => 'نموذج Zhipu GLM-5.3-Flash';
	@override String get aiMinimaxPurpose => 'تفريغ الصوت وتسميات مؤقتة للمتحدثين';
	@override String get aiZhipuPurpose => 'مسودات الملخصات والقرارات والإجراءات';
	@override String get aiConfigured => 'تم الإعداد على هذا الجهاز';
	@override String get aiNotConfigured => 'غير مُعدّ';
	@override String get aiLoading => 'جارٍ قراءة إعدادات الجهاز…';
	@override String get aiDeviceOnlyNotice => 'تُحفظ المفاتيح مشفّرة لهذا الحساب على هذا الجهاز فقط. لا تُرفع إلى IMBoy ولا تُضمّن في النسخ السحابية أو نقل الجهاز. أعد إدخالها على الجهاز الجديد.';
	@override String get aiEnterprisePolicyNotice => 'حفظ المفتاح لا يسمح بالمعالجة الخارجية. تحتاج تسجيلات المؤسسة إلى سماح سياسة المؤسسة والموافقة على كل طلب معالجة.';
	@override String get aiMaxNotice => 'يُستخدم API العام من Zhipu بفوترة منفصلة. لا تغطي خطة Coding Plan Max السنوية هذا الاستخدام تلقائيًا. ستُرسل النصوص المفرّغة إلى Zhipu.';
	@override String get aiAudioExternalNotice => 'يُرسل الصوت إلى MiniMax للتفريغ وقد تترتب رسوم. الحد لكل طلب 500 ثانية و50 ميغابايت؛ يتحقق مسار المعالجة من الصوت ويقسّمه.';
	@override String get aiValidationNotice => 'الحفظ لا يتحقق من المفتاح ولا يرسل صوتًا أو نصًا. قد يكون التحقق الفعلي مدفوعًا ويتطلب تأكيدًا منفصلًا.';
	@override String get aiAccountChanged => 'تغيّر الحساب أو الخادم. ارجع وافتح الصفحة مجددًا. مُسحت المدخلات.';
	@override String get aiCredentialChanged => 'تغيّرت إعدادات الجهاز أو لم تكتمل. أعد إدخال المفتاح وحفظه، أو ارجع وحاول مجددًا.';
	@override String get aiInvalidKey => 'أدخل من 16 إلى 4096 حرف ASCII من دون مسافات أو فواصل أسطر أو أحرف تحكم.';
	@override String get aiStorageFailed => 'تعذّرت قراءة التخزين الآمن أو الكتابة إليه. الإعداد غير مؤكّد. حاول مجددًا؛ لن يُستخدم تخزين بنص صريح.';
	@override String get aiUnsupportedPlatform => 'لم يتم التحقق من التخزين الآمن على هذه المنصة بعد. حفظ المفاتيح غير متاح.';
	@override String get aiKeyPlaceholder => 'أدخل مفتاح API';
	@override String get aiReplacePlaceholder => 'أدخل مفتاح API جديدًا؛ لا تتم تعبئة المفتاح المحفوظ مسبقًا';
	@override String get aiSaveAction => 'حفظ على هذا الجهاز';
	@override String get aiReplaceAction => 'استبدال مفتاح الجهاز';
	@override String get aiDeleteAction => 'حذف مفتاح الجهاز';
	@override String get aiSaving => 'جارٍ الحفظ…';
	@override String get aiSaved => 'تم الحفظ على هذا الجهاز. لم يتم التحقق من المفتاح بعد.';
	@override String get aiDeleted => 'حُذفت إعدادات الجهاز. تبقى التسجيلات والنتائج الحالية محفوظة.';
	@override String get aiReplaceTitle => 'هل تريد استبدال مفتاح الجهاز؟';
	@override String get aiReplaceNotice => 'يستبدل إعداد هذا الحساب لهذه الخدمة على هذا الجهاز فقط. لا تتأثر الحسابات الأخرى أو التسجيلات المحفوظة.';
	@override String get aiDeleteTitle => 'هل تريد حذف مفتاح الجهاز؟';
	@override String get aiDeleteNotice => 'يوقف الطلبات الجديدة لهذه الخدمة. تبقى التسجيلات والنتائج محفوظة. لا يمكن سحب الطلبات التي أُرسلت إلى المزوّد.';
	@override String get aiCancel => 'إلغاء';
	@override String get aiDoubaoTitle => 'خدمة Doubao Speech 2.0';
	@override String get aiDoubaoPurpose => 'تحويل الصوت إلى نص وتسميات مؤقتة للمتحدثين';
	@override String get aiDoubaoExternalNotice => 'يُرسل الصوت إلى Volcengine Doubao Speech للتفريغ وقد تُفرض رسوم من المزوّد. اضبط مفتاح API على هذا الجهاز؛ لا تُستخدم مفاتيح MiniMax مجددًا.';
	@override String get aiDoubaoPendingNotice => 'لم يتم ربط تفريغ Doubao بعد. يمكن حاليًا حفظ إعدادات الجهاز فقط. الحفظ لا يتحقق من الاتصال ولا يفعّل التفريغ.';
	@override String get aiProviderPending => 'لا يزال المزوّد يعالج الطلب. حُفظ التقدم. تابع لاحقًا للاستعلام دون إعادة إرسال الصوت.';
	@override String get aiProviderCancel => 'إيقاف التفريغ';
	@override String get aiProviderCancelNotice => 'يلغي صلاحيات IMBoy للمصدر والعمليات. لا يضمن إيقاف معالجة المزوّد أو استرداد الرسوم.';
	@override String get aiProviderResubmit => 'إرسال الصوت مجددًا';
	@override String get aiProviderResubmitNotice => 'ينشئ تفريغًا جديدًا وقد يسبب رسومًا مكررة. يبقى الطلب الأصلي. هل تؤكد إعادة الإرسال والموافقة على هذه المعالجة؟';
	@override String get aiProviderCancelled => 'توقف التفريغ. تم الاحتفاظ بالصوت الموجود.';
	@override String get aiProviderResumePreparation => 'متابعة إعداد التفريغ';
	@override String get aiProviderResumeNotice => 'لم تُرسل المهمة الأصلية إلى المزوّد. أعد تجهيز مصدر الصوت وفق الأذونات والموافقة الحالية.';
	@override String get actionDelete => 'حذف السجل';
	@override String get actionExport => 'تصدير النص';
	@override String get actionPendingIntegration => 'سيُربط هذا الإجراء في إصدار لاحق (تُفتح المشاركة/التصدير/الحذف بعد تكامل الوحدات المعنية)، والنسخة الحالية توفر المدخل فقط.';
	@override String get actionShare => 'إدارة المشاركة';
	@override String get aiAsrOptionalNotice => 'التفريغ بالذكاء الاصطناعي ميزة اختيارية، ويمكن حاليًا استخدام MiniMax المُعد. التسجيل وحده لا يحتاج أي مفتاح ذكاء اصطناعي.';
	@override String get aiAsrProvider => 'خدمة التفريغ';
	@override String get aiProcessSummarize => 'تلخيص على هذا الجهاز / متابعة';
	@override String get aiProcessTranscribe => 'تفريغ على هذا الجهاز / متابعة';
	@override String get aiProcessingBalance => 'رصيد المزوّد غير كافٍ. حُفظ التقدم وأُوقفت العملية؛ ولن تُعاد تلقائيًا.';
	@override String get aiProcessingComplete => 'أُرسلت النتيجة، فتحقق من النص الأصلي ومسودة الملخص.';
	@override String get aiProcessingConsent => 'لا يُرسل التطبيق الطلبات ولا يستعلم إلا في المقدمة. بعد قبول المزوّد قد تستمر المعالجة والفوترة خارج التطبيق. يُعاد التحقق من الأذونات والموافقة الحالية في كل خطوة. عند وجود معرّف مهمة لدى المزوّد يُستعلم فقط؛ وبدونه مع جهالة النتيجة يتوقف الإرسال دون إعادة تلقائية. وتنبيهات هذا الجهاز لا تضمن حدًا أقصى لمصروفات الحساب.';
	@override String get aiProcessingKeyInvalid => 'رفض المزوّد المفتاح. تحقق من إعداد هذا الجهاز في الإعدادات → خدمات الذكاء الاصطناعي؛ أُوقفت العملية ولن تُعاد تلقائيًا.';
	@override String get aiProcessingRunning => 'جارٍ المعالجة على هذا الجهاز، فأبقِ هذه الصفحة مفتوحة.';
	@override String get aiProcessingStopped => 'أُوقفت المعالجة وبقي التسجيل محفوظًا. تحقق من مفتاح هذا الجهاز وأذوناته وإعداداته والمدخلات؛ وإذا كان قد أُرسل دون تأكيد النتيجة فلن يُعاد الاستدعاء تلقائيًا.';
	@override String get aiProcessingUnknown => 'نتيجة المزوّد مجهولة وقد تكون فوّرت بالفعل. أُوقف الإرسال؛ ويجب التحقق يدويًا من المصروفات والتنفيذ الأصلي دون إعادة إرسال مباشرة.';
	@override String get aiUnknownRecoveryConfirm => 'تم التحقق، وأقبل احتمال فوترة مزدوجة';
	@override String get aiUnknownRecoveryIntents => 'رقم الكتلة / رقم الطلب المجهول';
	@override String get aiUnknownRecoveryNotice => 'لا يمكن التحقق من نتيجة الطلبات القديمة التالية وتكاليفها، وقد تكون فوّرت بالفعل. بعد التأكيد يُنشأ تنفيذ جديد لنفس المهمة ويُطلب مجددًا الكتل غير المؤكدة فقط، مع احتمال فوترة مزدوجة؛ وتبقى وقائع المجاهيل الأصلية ونتائجها محفوظة. والإلغاء لا يرسل طلب استعادة.';
	@override String get aiUnknownRecoveryRun => 'التنفيذ الأصلي';
	@override String get aiUnknownRecoveryTitle => 'تحقق من التنفيذ المجهول وأعد الطلب';
	@override String get barControlsUnavailable => 'توفر وحدة التسجيل أزرار التحكم، والنسخة الحالية عرض تجريبي فقط';
	@override String get barExpandHint => 'عرض حالة التسجيل';
	@override String get barInterrupted => 'انقطع التسجيل · الاستئناف يدوي';
	@override String get barOriginOrgFallback => 'مساحة المؤسسة';
	@override String get barOriginPersonal => 'المساحة الشخصية';
	@override String get barOriginPrefix => 'من';
	@override String get barPaused => 'متوقف مؤقتًا، ولا يُحتسب في مدة التسجيل';
	@override String get barRecording => 'جارٍ التسجيل · حفظ محلي على مقاطع';
	@override String get changeConfirmAction => 'تأكيد التغيير';
	@override String get changeConfirmClearParticipants => 'ستُمسح اختيارات المشاركين غير المنطبقة على الموقع الجديد';
	@override String get changeConfirmKeepTitle => 'سيُحتفظ بالعنوان والملاحظات المعبأة';
	@override String get changeConfirmRecheck => 'سيعاد التحقق من طريقة المعالجة وفق قدرات الموقع الجديد';
	@override String changeConfirmTarget({required Object name}) => 'سيُحفظ في: ${name}';
	@override String get changeConfirmTitle => 'تغيير مكان الحفظ';
	@override String get cleanupBlockedHoldBody => 'حُذف السجل والمرفق محمي بحجز قانوني (Hold)؛ وسيستمر التنظيف بعد رفع الحجز.';
	@override String get cleanupBlockedHoldTitle => 'محمي بحجز قانوني';
	@override String get cleanupBlockedRetentionBody => 'حُذف السجل والمرفق محمي بقواعد الاستبقاء؛ وسيستمر التنظيف بعد انتهاء مدة الاستبقاء.';
	@override String get cleanupBlockedRetentionTitle => 'مدة الاستبقاء لم تنتهِ بعد';
	@override String get cleanupCompleteBody => 'اكتمل تنظيف السجل والمرفقات.';
	@override String get cleanupCompleteTitle => 'اكتمل التنظيف';
	@override String get cleanupFailedBody => 'لم يكتمل تنظيف المرفقات. حدّث الحالة؛ وعند استيفاء الشروط يمكن إعادة محاولة التنظيف.';
	@override String get cleanupFailedTitle => 'فشل التنظيف';
	@override String get cleanupNoneBody => 'لم يدخل السجل بعد في مسار التنظيف.';
	@override String get cleanupNoneTitle => 'لم يُقدَّم للتنظيف';
	@override String get cleanupPendingBody => 'قُدِّم إلى قائمة التنظيف؛ ولا يعني دخول القائمة حذف بايتات المرفقات فعلًا.';
	@override String get cleanupPendingTitle => 'التنظيف جارٍ';
	@override String get cleanupProcessorUnconfirmed => 'لا تزال مهمة المعالجة في طور التوقف أو التحقق، ولم يُؤكَّد تنظيف نسخ الصوت المؤقتة. حدّث لمتابعة التقدم.';
	@override String get cleanupRetainedBody => 'لا تزال بعض المرفقات مُشارًا إليها من أعمال أخرى مشروعة ولن تُحذف ماديًا حاليًا.';
	@override String get cleanupRetainedTitle => 'لا تزال المرفقات مُشارًا إليها من أعمال أخرى';
	@override String get cleanupRetryAccepted => 'قُدِّمت إعادة المحاولة وجارٍ قراءة أحدث حالة تنظيف؛ ودخول القائمة لا يعني حذف المرفق.';
	@override String get cleanupRetryAction => 'إعادة محاولة التنظيف';
	@override String get cleanupRetryFailedBody => 'فشلت إعادة محاولة التنظيف. حاول مجددًا لاحقًا.';
	@override String get cleanupRetryPartial => 'تُعاد المحاولة للمرفقات المستنفدة والمسموح بتنظيفها فقط؛ وتظل المرفقات المحمية محفوظة.';
	@override String get cleanupRetryProtected => 'لا يزال المرفق محميًا بحجز أو استبقاء أو مراجع صحيحة أخرى، فلا يمكن فرض التنظيف.';
	@override String get cleanupRetryReconcile => 'مطابقة نفس طلب إعادة المحاولة';
	@override String get cleanupRetryRefreshFailed => 'تعذّرت قراءة أحدث حالة، فحدّث وتحقق.';
	@override String get cleanupRetryUnavailable => 'يتعذر حاليًا تأكيد صلاحية إعادة محاولة التنظيف، فحدّث الحالة.';
	@override String get cleanupRetryUnknown => 'نتيجة التقديم لم تُؤكد بعد. حدّث وتحقق أولًا؛ وإعادة التقديم تعيد استخدام نفس الطلب.';
	@override String get cleanupRetryWaiting => 'لم تتحقق شروط إعادة المحاولة بعد. حدّث الحالة بعد انتهاء صلاحية قدرات الرفع أو المراجع الأخرى.';
	@override String get cleanupRetrying => 'جارٍ إعادة المحاولة…';
	@override String get cleanupUnknownBody => 'تعذّر جلب حالة التنظيف، فحدّث وأعد المحاولة.';
	@override String get cleanupUnknownTitle => 'حالة التنظيف مجهولة';
	@override String get cleanupWriteOutcomeUnknown => 'نتيجة كتابة المرفقات لم تُؤكد بعد ولم يكتمل التنظيف. سيحتفظ النظام بحالة الحماية ويتحقق المشغّلون منها؛ وحدّث لمتابعة التقدم.';
	@override String collabParticipantsCount({required Object count}) => 'تم اختيار ${count} من الأشخاص';
	@override String get collabParticipantsEmpty => 'لم يُختر أي مشاركين';
	@override String get collabParticipantsLabel => 'المشاركون';
	@override String get collabParticipantsUnavailable => 'دليل المشاركين لم يُربط بعد؛ أنشئ السجل ثم امنح المشاركة.';
	@override String get collabSectionSubtitle => 'اختياري، ويُطبَّق على سجلّات المؤسسة فقط';
	@override String get collabSectionTitle => 'معلومات التعاون';
	@override String get confirmProcessingUpload => 'الموافقة على المعالجة والرفع';
	@override String get contextOrgFallback => 'المؤسسة الحالية';
	@override String get contextPersonal => 'المساحة الشخصية';
	@override String get contextSectionTitle => 'المساحة الحالية';
	@override String get createRecord => 'إنشاء سجل';
	@override String get deleteBackToList => 'العودة إلى القائمة';
	@override String get deleteCleanupSectionTitle => 'حالة تنظيف المرفقات';
	@override String get deleteConfirmAction => 'حذف';
	@override String get deleteConfirmBodyPoint1 => 'بعد الحذف لن يُعرض نص السجل ولا ملخصه.';
	@override String get deleteConfirmBodyPoint2 => 'يبدأ الحذف بإلغاء وصول الجميع؛ والنسخ المصدَّرة أو المحفوظة سابقًا لا يمكن استرجاعها.';
	@override String get deleteConfirmBodyPoint3 => 'تُنظَّف المرفقات وفق قواعد الاستبقاء والمراجع؛ وتقديم التنظيف لا يعني حذف البايتات فورًا.';
	@override String get deleteConfirmDialogContent => 'بعد الحذف لن يُعرض النص؛ والنسخ المصدَّرة أو المحفوظة سابقًا لا يمكن استرجاعها.';
	@override String get deleteConfirmTitle => 'تأكيد حذف هذا السجل؟';
	@override String get deleteConflictHint => 'حدّث المستخدمون الآخرون السجل، فحدّث ثم أعد المحاولة.';
	@override String get deleteDeleting => 'جارٍ الحذف…';
	@override String get deleteFailedBody => 'فشل الحذف. حاول مجددًا لاحقًا.';
	@override String get deleteOnlyOwner => 'لا يمكن حذف السجل إلا منشئه.';
	@override String get deleteRefreshStatus => 'تحديث حالة التنظيف';
	@override String get deleteStatusFixtureHint => 'مرحلة المكوّنات: حالة التنظيف من أمثلة تجريبية، والتقدم الفعلي يأتي بعد التكامل.';
	@override String get deleteStatusNoContentHint => 'لم يعد يُعرض محتوى السجل.';
	@override String get deleteStatusTitle => 'حُذف السجل';
	@override String get deleteTitle => 'حذف السجل';
	@override String get detailNoSpeechBody => 'بقي التسجيل محفوظًا. لا يحتوي هذا التسجيل على كلام قابل للتفريغ.';
	@override String get detailNoSpeechTitle => 'لم يُكتشف كلام قابل للتفريغ';
	@override String get detailRecordOnlyBody => 'لم يُطلب التفريغ؛ فلا نص أصلي ولا ملخص حاليًا. يمكن الاستماع إلى التسجيل، وترقية التفريغ متاحة بعد الاجتماع.';
	@override String get detailRecordOnlyTitle => 'هذا السجل يحفظ التسجيل فقط';
	@override String get detailTranscribeFailedBodyEditor => 'فشل التفريغ ويظل التسجيل قابلًا للاستماع. يمكنك إعادة محاولة التفريغ.';
	@override String get detailTranscribeFailedBodyViewer => 'فشل التفريغ ويظل التسجيل قابلًا للاستماع. اطلب من المنشئ إعادة المحاولة.';
	@override String get detailTranscribeFailedTitle => 'فشل التفريغ';
	@override String get detailTranscribeRetry => 'إعادة محاولة التفريغ';
	@override String get detailTranscribingBody => 'سيُعرض النص الأصلي هنا بعد توليده؛ ولا تُعرض مدة إنجاز متوقعة أثناء المعالجة.';
	@override String get detailTranscribingTitle => 'التفريغ جارٍ';
	@override String get durationLabel => 'المدة';
	@override String get emptyNeverCreatedSubtitle => 'بعد التواصل وجهًا لوجه، احفظ هنا التسجيل والتفريغ';
	@override String get emptyNeverCreatedTitle => 'لا توجد سجلّات لقاءات مباشرة بعد';
	@override String get emptyNoMatchSubtitle => 'لا نتائج وفق التصفية أو كلمات البحث الحالية، فعدّل ثم أعد المحاولة';
	@override String get emptyNoMatchTitle => 'لا سجلّات مطابقة';
	@override String get entrySubtitleOrg => 'سجلّات تعاون الفريق للاجتماعات واللقاءات';
	@override String get entrySubtitlePersonal => 'تسجيلات وتفريغات التواصل وجهًا لوجه';
	@override String get entryTitle => 'سجلّات اللقاءات المباشرة';
	@override String get exportBlockedInstancePolicy => 'لم تُفعّل قدرة التصدير على هذه النسخة، فلا يمكن التصدير حاليًا.';
	@override String get exportBlockedNoGrant => 'دورك الحالي لا يملك إذن التصدير؛ ويتطلب التصدير تفويضًا من المنشئ أو سياسة تسمح به.';
	@override String get exportBlockedOrgPolicy => 'عطّلت سياسة المؤسسة التصدير، فلا يمكن التصدير حاليًا.';
	@override String get exportBlockedUnknown => 'تعذّر تأكيد سياسة التصدير الحالية، فلا يمكن التصدير حاليًا.';
	@override String get exportCapabilitySectionTitle => 'قدرات التصدير';
	@override String get exportConflictHint => 'حدّث المستخدمون الآخرون السجل، فحدّث ثم أعد المحاولة.';
	@override String get exportDownload => 'حفظ الملف المصدَّر';
	@override String get exportDownloadCancelled => 'أُلغي الحفظ، ويمكن الحفظ مجددًا.';
	@override String get exportDownloadFailed => 'فشل التنزيل أو الحفظ، أعد المحاولة';
	@override String get exportDownloadReady => 'حُفظ الملف؛ وهو نسخة مستقلة، وإلغاء الأذونات لا يحذف هذه النسخة.';
	@override String get exportDownloading => 'جارٍ التنزيل والتحضير للحفظ…';
	@override String get exportExpiredBody => 'انتهت صلاحية رابط التنزيل، فأعد توليد التصدير.';
	@override String get exportExpiredTitle => 'انتهت صلاحية التصدير';
	@override String exportExpiresAt({required Object date}) => 'صالح حتى ${date}';
	@override String get exportFailedBody => 'فشل توليد التصدير، أعد المحاولة.';
	@override String get exportFixtureHint => 'مرحلة المكوّنات: رابط التنزيل مثال تجريبي ولا يُنتج ملفًا حقيقيًا.';
	@override String get exportFormatHint => 'يحتوي التصدير على النصوص فقط، دون الصوت ومعلومات المشاركين غير المصرّح بها.';
	@override String get exportFormatMd => 'Markdown .md';
	@override String get exportFormatSectionTitle => 'صيغة التصدير';
	@override String get exportFormatTxt => 'نص عادي .txt';
	@override String get exportGenerate => 'توليد التصدير';
	@override String get exportGenerating => 'جارٍ التوليد…';
	@override String get exportIndependentCopyAck => 'أدركت أن النسخة المستقلة المصدَّرة لا يمكن استرجاعها';
	@override String get exportIndependentCopyBody => 'يولّد التصدير نسخة مستقلة؛ ولا يمكن بعد التوليد استرجاعها بحذف السجل أو إلغاء الأذونات.';
	@override String get exportIndependentCopyTitle => 'تنبيه النسخة المستقلة';
	@override String get exportQueuedBody => 'قُدِّم طلب التوليد؛ ودخول القائمة لا يعني اكتمال التوليد، فحدّث الحالة لاحقًا.';
	@override String get exportQueuedTitle => 'التصدير في قائمة الانتظار';
	@override String get exportReadyBody => 'يمكن تنزيل الملف المصدَّر؛ ورابط التنزيل صالح لمدة قصيرة ويحتاج التوليد مجددًا بعد انتهائه.';
	@override String get exportReadyTitle => 'التصدير جاهز';
	@override String get exportRefreshState => 'تحديث الحالة';
	@override String get exportRegenerate => 'إعادة التوليد';
	@override String exportRemaining({required Object minutes}) => 'متبقٍ نحو ${minutes} دقيقة';
	@override String get exportTitle => 'تصدير النص';
	@override String get fieldTitleLabel => 'العنوان';
	@override String get fieldTitlePlaceholder => 'اختياري، لتسهيل الوصول لاحقًا';
	@override String get filterAll => 'الكل';
	@override String get filterOwned => 'أنشأتها';
	@override String get filterShared => 'مُشاركة معي';
	@override String get grantEditCandidateEmpty => 'لا يوجد مرشحون للتخويل';
	@override String get grantEditCandidateSearchHint => 'ابحث بالاسم أو الحساب';
	@override String get grantEditCandidateSection => 'اختر الشخص المراد تخويله';
	@override String get grantEditCandidatesUnavailable => 'دليل المرشحين غير متاح مؤقتًا، فحاول مجددًا لاحقًا.';
	@override String get grantEditConflict => 'حدّث المستخدمون الآخرون التخويل؛ فعُد وحدّث القائمة ثم أعد المحاولة، وقد حُفظت إعداداتك.';
	@override String get grantEditExpiresHint => 'اختياري؛ عند التعيين يفقد الشخص الوصول تلقائيًا عند الانتهاء.';
	@override String grantEditExpiresOn({required Object date}) => 'ينتهي في ${date}';
	@override String get grantEditExpiresSectionTitle => 'وقت الانتهاء';
	@override String get grantEditExportBlockedOrg => 'عطّلت سياسة المؤسسة التصدير، فلا يمكن تمكينه في التخويل.';
	@override String get grantEditExportBlockedUnknown => 'تعذّر تأكيد سياسة التصدير الحالية، فلا يمكن تمكين التصدير حاليًا.';
	@override String get grantEditExportSectionTitle => 'السماح بالتصدير';
	@override String get grantEditGranteeLabel => 'الشخص المخوَّل';
	@override String get grantEditRoleEditorHint => 'يدقق النص الأصلي والمتحدثين ويحرر الملاحظات المشتركة؛ ولا يدير المشاركة أو يحذف.';
	@override String get grantEditRoleSectionTitle => 'الدور';
	@override String get grantEditRoleViewerHint => 'يعرض السجل ويستمع للصوت دون تعديل المحتوى.';
	@override String get grantEditSave => 'حفظ الأذونات';
	@override String get grantEditSaveFailed => 'فشل الحفظ. حاول مجددًا لاحقًا، وقد حُفظت إعداداتك.';
	@override String get grantEditSaving => 'جارٍ المعالجة…';
	@override String get grantEditTitle => 'تعديل الأذونات';
	@override String get grantEditTitleNew => 'إضافة تخويل';
	@override String get invalidBack => 'رجوع';
	@override String get invalidBody => 'يتعذر عرض هذا المحتوى حاليًا، فقد لا يكون موجودًا أو لا تملك صلاحية العرض.';
	@override String get invalidTitle => 'غير متاح للعرض مؤقتًا';
	@override String get keepRecordingLocal => 'عدم المعالجة الآن والإبقاء على الجهاز';
	@override String get listTitle => 'سجلّات اللقاءات المباشرة';
	@override String get loadFailedAction => 'إعادة المحاولة';
	@override String get loadFailedTitle => 'فشل تحميل السجل';
	@override String get localDraftBadge => 'مسودة محلية';
	@override String get markDefaultText => 'نقطة مهمة يدوية';
	@override String get markPillPrefix => 'نقطة مهمة';
	@override String maxDurationHint({required Object minutes}) => 'الحد الأقصى لكل تسجيل ${minutes} دقيقة';
	@override String get micDeniedMessage => 'تحتاج سجلّات اللقاءات المباشرة إلى الميكروفون لتسجيل الأصوات في الموقع. الإذن مرفوض حاليًا؛ أعد المحاولة أو فعّله من إعدادات النظام.';
	@override String get micDeniedTitle => 'مطلوب إذن الميكروفون';
	@override String get micOpenSettings => 'الذهاب إلى الإعدادات';
	@override String get micRetry => 'إعادة المحاولة';
	@override String get microphoneStopUnconfirmed => 'لم يُؤكَّد إيقاف التسجيل، فأعد محاولة الإيقاف؛ وإذا استمر الفشل فأغلق التطبيق وتحقق من مؤشر الميكروفون في النظام.';
	@override String get moreActionsCancel => 'إلغاء';
	@override String get moreActionsTitle => 'المزيد من الإجراءات';
	@override String get notesCancel => 'إلغاء';
	@override String get notesConflictHint => 'حدّث المستخدمون الآخرون الملاحظات، فحدّث ثم أعد المحاولة، وقد حُفظ إدخالك.';
	@override String get notesEditAction => 'تحرير';
	@override String get notesEmpty => 'لا ملاحظات إضافية بعد';
	@override String get notesFailedHint => 'فشل الحفظ. حاول مجددًا لاحقًا، وقد حُفظ إدخالك.';
	@override String get notesPlaceholder => 'أضف خلاصات الاجتماع ومعلومات الخلفية وغيرها';
	@override String get notesReadonlyHint => 'تُشارك مع السجل، وهي للقراءة فقط حاليًا.';
	@override String get notesSave => 'حفظ الملاحظات';
	@override String get notesSavedHint => 'حُفظت الملاحظات';
	@override String get notesSharedHint => 'تُشارك مع السجل ويراها كل من يستطيع عرض هذا السجل.';
	@override String get notesTitle => 'ملاحظات إضافية مشتركة';
	@override String get noticeCheckbox => 'أبلغتُ الحاضرين بهذا التسجيل وطريقة معالجته';
	@override String get noticeHint => 'قبل بدء التسجيل يجب تأكيد الإبلاغ أولًا';
	@override String get notificationRequiredMessage => 'لإبقاء التسجيل في الخلفية مرئيًا، اسمح بإشعارات التطبيق وفعّل قناة إشعارات التسجيل في إعدادات النظام. بعد التفعيل عُد إلى هذه الصفحة وأعد المحاولة؛ ولم يبدأ هذا التسجيل بعد.';
	@override String get notificationRequiredTitle => 'تفعيل إشعارات التسجيل';
	@override String get openNotificationSettings => 'الذهاب إلى إعدادات الإشعارات';
	@override String get participantsAddGuest => 'إضافة ضيف';
	@override String get participantsConflict => 'حُدّثت القائمة إلى أحدث محتوى. تحقق ثم أعد التحرير.';
	@override String get participantsGuestLabel => 'اسم الضيف أو وسمه';
	@override String get participantsInfoHint => 'المشاركون لتوثيق الحاضرين فعليًا فقط؛ ولا يشاركون السجل تلقائيًا ولا يعني تحقق المتحدثين.';
	@override String get participantsInvalid => 'اختر 100 شخص كحد أقصى؛ ويجب أن تكون أوسمة الضيوف من 1 إلى 120 حرفًا وغير مكررة. وقد تكون الأهلية تغيّرت، فتحقق من القائمة.';
	@override String get participantsNoResults => 'لا جهات اتصال أو زملاء مطابقون، فجرّب البحث.';
	@override String get participantsRemove => 'إزالة مشارك';
	@override String get participantsSaveFailed => 'تعذّر تأكيد نتيجة الحفظ، وقد حُفظ اختيارك؛ فأعد المحاولة أو حدّث.';
	@override String get playbackPauseLabel => 'إيقاف مؤقت';
	@override String get playbackPlayLabel => 'تشغيل';
	@override String playbackProgressLabel({required Object position, required Object duration}) => 'تقدم التشغيل ${position} / ${duration}';
	@override String get playbackTicketFailed => 'جلسة التشغيل غير متاحة، أعد المحاولة';
	@override String get playbackUnavailable => 'لا توجد صلاحية إعادة استماع';
	@override String get prepareTitle => 'سجل لقاء مباشر جديد';
	@override String get processingReasonLoadFailed => 'تعذّر جلب قدرات المعالجة، وسيعامل هذا التسجيل كتسجيل فقط.';
	@override String get processingReasonQuota => 'حصة التفريغ غير متاحة مؤقتًا، وسيُحفظ التسجيل فقط؛ ولا يتأثر التسجيل.';
	@override String get processingReasonUnavailable => 'لم تُهيَّأ خدمة تفريغ على هذه النسخة، وسيُحفظ التسجيل فقط.';
	@override String get processingRecordOnly => 'تسجيل فقط';
	@override String get processingRecordOnlyHint => 'يحفظ التسجيل فقط ويمكن الاستماع إليه في أي وقت؛ ويمكن ترقية التفريغ من صفحة التفاصيل بعد الاجتماع.';
	@override String get processingRecoveryHint => 'حُدّث إشعار المعالجة أو إعداد المعالِج. بعد التأكيد سيتم الرفع وفق النسخة الحالية أدناه وتنفيذ طريقة المعالجة المختارة أصلًا؛ ودون تغيير الإشعار التاريخي عند بدء التسجيل.';
	@override String get processingRecoveryTitle => 'تأكيد معالجة التسجيل';
	@override String get processingRecoveryUnavailable => 'المعالِج غير متاح حاليًا. سيبقى التسجيل على هذا الجهاز ويمكن رفعه بعد الاستعادة.';
	@override String get processingSectionTitle => 'طريقة المعالجة';
	@override String get processingSummarize => 'تفريغ وتلخيص';
	@override String get processingTranscribe => 'تفريغ إلى نص';
	@override String get recordingUnavailableMessage => 'تحقق من عدم وجود تسجيل غير منتهٍ، ومن إذن الميكروفون ومساحة التخزين على الجهاز. حُفظت المسودات والمقاطع الموجودة.';
	@override String get recordingUnavailableTitle => 'يتعذر بدء التسجيل مؤقتًا';
	@override String get resultBack => 'رجوع';
	@override String get retentionPolicyLabel => 'مدة الاستبقاء';
	@override String get retryRecordingUpload => 'إعادة محاولة الرفع';
	@override String get returnToPlayback => 'العودة إلى موضع التشغيل';
	@override String get roleEditor => 'محرر';
	@override String get roleEditorHint => 'يمكنك تدقيق النص الأصلي والمتحدثين وتحرير الملاحظات المشتركة؛ وتدير المشاركة والحذف من المنشئ.';
	@override String get roleOwner => 'المنشئ';
	@override String get roleViewer => 'قارئ';
	@override String get saveLocationEmpty => 'لا توجد أماكن حفظ متاحة للاختيار';
	@override String get saveLocationOrgSection => 'المؤسسات المصرّح بها';
	@override String get saveLocationPersonalSection => 'شخصي';
	@override String get saveLocationTitle => 'مكان الحفظ';
	@override String get saveLocationWorkspaceOptional => 'بدون مساحة عمل';
	@override String get saveToChangeAction => 'تغيير';
	@override String get saveToSectionTitle => 'الحفظ في';
	@override String get searchHint => 'البحث في سجلّات اللقاءات المباشرة';
	@override String get segmentAdoptServer => 'اعتماد نسخة الخادم';
	@override String get segmentConflictBody => 'حُفظ إدخالك، فقارنه بأحدث نسخة الخادم ثم أعد الإرسال؛ وعند الحفظ يكون إدخالك هو المعتمد.';
	@override String get segmentConflictTitle => 'تعارض إصدارات: عدّل المستخدمون الآخرون النص الأصلي';
	@override String get segmentEditLabel => 'تدقيق النص';
	@override String get segmentEditPlaceholder => 'تعديل نص التفريغ';
	@override String get segmentEditTitle => 'تدقيق المقطع';
	@override String get segmentHumanEditedPill => 'مراجَع يدويًا';
	@override String segmentListenLabel({required Object time}) => 'إعادة استماع ${time}';
	@override String get segmentOriginalLabel => 'النسخة الأصلية';
	@override String get segmentResubmit => 'إعادة الإرسال';
	@override String segmentRowSemanticLabel({required Object speaker, required Object time}) => 'كلمة ${speaker} عند ${time}';
	@override String get segmentSave => 'حفظ التدقيق';
	@override String get segmentSaveFailed => 'فشل الحفظ. حاول مجددًا لاحقًا، وحُفظ الإدخال.';
	@override String segmentTimeLabel({required Object time}) => 'اللحظة ${time}';
	@override String get shareAddEntryOrg => 'إضافة زملاء';
	@override String get shareAddEntryPersonal => 'إضافة جهة اتصال';
	@override String get shareAddHintOrg => 'يمكن تخويل الزملاء في المؤسسة الحالية المستوفين لأذونات مساحة العمل';
	@override String get shareAddHintPersonal => 'يمكن تخويل جهات الاتصال الموجودة';
	@override String get shareAllowExportPill => 'قابل للتصدير';
	@override String get shareCardSendCancelled => 'أُلغي الإرسال، ولم تُرسل بطاقة جديدة.';
	@override String get shareCardSendFailed => 'فشل الإرسال، أعد المحاولة';
	@override String get shareCardSendPending => 'أُضيف إلى قائمة الإرسال دون تأكيد من الخادم بعد؛ فتحقق داخل المحادثة، ولن تُنشئ إعادة المحاولة رسالة مكررة.';
	@override String get shareCardSenderUnavailable => 'يتعذر فتح منتقي المحادثات مؤقتًا، فعُد ثم أعد المحاولة.';
	@override String get shareCardSending => 'جارٍ المعالجة…';
	@override String get shareCardSent => 'أُرسلت البطاقة (مثال)';
	@override String get shareConflictHint => 'حدّث المستخدمون الآخرون التخويل، فحدّث ثم أعد المحاولة.';
	@override String get shareEditorCannotManageAcl => 'لا يدير المحرر أذونات المشاركة ولا يحذف السجل؛ وللتعديل تواصل مع المنشئ.';
	@override String get shareEmptyBody => 'هذا السجل مرئي لك فقط افتراضيًا؛ وبعد تخويل صريح يمكن للطرف الآخر العرض والاستماع.';
	@override String get shareEmptyTitle => 'لم يُخوَّل أي شخص بعد';
	@override String shareExpiresPill({required Object date}) => 'صالح حتى ${date}';
	@override String get shareGrantEditAction => 'تحرير';
	@override String get shareGrantRevokeAction => 'إلغاء';
	@override String get shareGrantRoleEditor => 'يمكنه التدقيق والتحرير';
	@override String get shareGrantRoleViewer => 'يمكنه العرض والاستماع';
	@override String get shareManageTitle => 'إدارة المشاركة';
	@override String get shareMyPermissionNone => 'لا تملك حاليًا معلومات تخويل لهذا السجل؛ وتدير المشاركة من المنشئ.';
	@override String get shareMyPermissionReadonly => 'يمكنك عرض هذا السجل والاستماع إليه؛ وأذونات المشاركة يديرها المنشئ.';
	@override String get shareMyPermissionTitle => 'صلاحيتي';
	@override String get shareOwnerRowHint => 'يمكن للمنشئ دائمًا عرض المشاركة وإدارتها';
	@override String get shareOwnerRowLabel => 'أنا · المنشئ';
	@override String get shareRevokeConfirmAction => 'إلغاء';
	@override String get shareRevokeConfirmBody => 'سيفقد الوصول إلى السجل الأصلي. والنسخ المصدَّرة أو المحفوظة سابقًا لا يمكن استرجاعها.';
	@override String shareRevokeConfirmTitle({required Object name}) => 'إلغاء وصول ${name}؟';
	@override String get shareRevokeFailedBody => 'فشل الإلغاء. حاول مجددًا لاحقًا.';
	@override String get shareRevokeFailedTitle => 'تعذّر الإلغاء';
	@override String get shareRosterSectionTitle => 'من يمكنه العرض';
	@override String get shareSaveFeedback => 'حُفظت الأذونات';
	@override String get shareSendCard => 'إرسال البطاقة';
	@override String get shareSendCardHint => 'يولّد بطاقة سجل لقاء مباشر وترسل لزميل؛ وعند فتحها يسري العرض وفق صلاحياته.';
	@override String get shareSendNeedsGrant => 'أضف تخويلًا أولًا لتتمكن من إرسال بطاقة المشاركة.';
	@override String shareVisibilityOfRecord({required Object visibility}) => 'نطاق رؤية السجل الحالي: ${visibility}';
	@override String get shareVisibilityOwnerOnly => 'مرئي لي فقط';
	@override String get shareVisibilitySectionTitle => 'نطاق الرؤية الحالي';
	@override String shareVisibilityShared({required Object count}) => 'مُشارك للعرض مع ${count} من الأشخاص';
	@override String get speakerAnonymousPill => 'مجهول';
	@override String get speakerAudition => 'استماع للمقطع';
	@override String get speakerClaimConflict => 'ادّعى شخص آخر هذا المتحدث، فاطلب من المنشئ التصحيح يدويًا.';
	@override String get speakerClaimSelf => 'أنا هو';
	@override String get speakerDirectoryUnavailable => 'دليل المشاركين لم يُربط بعد، ويتعذر اختيار الزملاء حاليًا؛ ويمكن تعيين اسم عرض أولًا.';
	@override String get speakerManualPill => 'وسم يدوي';
	@override String get speakerMarkColleague => 'وسم زميل';
	@override String get speakerSelfClaimPill => 'ادعاء ذاتي';
	@override String get speakerSetName => 'تعيين اسم العرض';
	@override String get speakerSetNameConfirm => 'حفظ';
	@override String get speakerSetNameTitle => 'تعيين اسم العرض';
	@override String get speakerSourceHint => 'هذه النسبة وسم يدوي أو ادعاء ذاتي، ولا تُعد توثيقًا للهوية.';
	@override String get speakerUnknown => 'متحدث مجهول';
	@override String get speakersEntry => 'تدقيق المتحدثين';
	@override String get speakersScopeHint => 'تسري إعدادات المتحدثين على هذا السجل فقط؛ والوسم اليدوي لا يعادل توثيقًا ولا يُنشئ بصمة صوتية.';
	@override String get speakersTitle => 'تدقيق المتحدثين';
	@override String get startRecording => 'بدء التسجيل';
	@override String get statusAssembling => 'جارٍ تجميع الصوت';
	@override String get statusNoSpeech => 'لم يُكتشف كلام قابل للتفريغ';
	@override String get statusRecordOnly => 'تسجيل فقط';
	@override String get statusRecording => 'جارٍ التسجيل';
	@override String get statusTranscribeFailed => 'فشل التفريغ، ويظل التسجيل قابلًا للاستماع';
	@override String get statusTranscribeQueued => 'التفريغ في قائمة الانتظار';
	@override String get statusTranscribeReady => 'مفرَّغ';
	@override String get statusTranscribeRunning => 'جارٍ التفريغ';
	@override String get statusUploadFailed => 'فشل الرفع، ويمكن إعادة المحاولة';
	@override String get statusUploading => 'جارٍ الرفع';
	@override String get statusVerifying => 'جارٍ التحقق من الرفع';
	@override String get summaryActionsTitle => 'مسودة المهام';
	@override String get summaryAssigneeUnset => 'المسؤول غير محدد';
	@override String get summaryDecisionsTitle => 'أهم ما نوقش';
	@override String get summaryDraftBadge => 'مسودة بتنظيم الذكاء الاصطناعي · تحقق قبل الاستخدام';
	@override String get summaryFailed => 'فشل توليد الملخص. حاول مجددًا لاحقًا.';
	@override String get summaryJumpToSource => 'عرض المصدر في النص';
	@override String get summaryNoSource => 'لا نص أصلي بعد، فلا يمكن توليد الملخص حاليًا.';
	@override String get summaryNotGenerated => 'وُلّد النص الأصلي، ولم يُطلب الملخص بعد.';
	@override String get summaryQueued => 'الملخص في قائمة الانتظار وسيُعرض بعد توليده.';
	@override String get summaryRunning => 'جارٍ تنظيم الملخص وسيُعرض بعد توليده.';
	@override String get summarySectionTitle => 'الملخص';
	@override String get summaryStaleBanner => 'حُدّث النص الأصلي أو النسب، وقد يكون الملخص قديمًا';
	@override String get summaryUnavailable => 'لم تُهيَّأ خدمة ملخص على هذه النسخة.';
	@override String get tabSummary => 'الملخص';
	@override String get tabTranscript => 'النص الأصلي';
	@override String get transcriptEmpty => 'لا مقاطع نص أصلي بعد';
	@override String transcriptHitCount({required Object count}) => 'عدد الإصابات ${count}، انقر اللحظة للاستماع وتحديد الموضع';
	@override String get transcriptNoHit => 'لا مقاطع مطابقة';
	@override String get transcriptSearchHint => 'البحث بكلمات النص الأصلي';
	@override String get transferBackToDetail => 'العودة إلى التفاصيل';
	@override String get transferCandidateEmpty => 'لا زملاء مرشحون مستوفون للشروط';
	@override String get transferCandidateHint => 'المرشحون زملاء في المؤسسة الحالية يستوفون أذونات مساحة العمل؛ والقرار النهائي للأهلية على الخادم.';
	@override String get transferCandidateSectionTitle => 'اختيار المسؤول الجديد';
	@override String get transferConfirmAction => 'تأكيد التسليم';
	@override String get transferConfirmKeepOff => 'لن تحتفظ بعد التسليم بصلاحية العرض ولن تتمكن من إدارة هذا السجل.';
	@override String get transferConfirmKeepOn => 'تحتفظ بعد التسليم بصلاحية العرض، وتؤول الإدارة إلى المسؤول الجديد.';
	@override String transferConfirmTarget({required Object name}) => 'ستُسلَّم مسؤولية الإدارة إلى: ${name}';
	@override String get transferConfirmTitle => 'تأكيد تسليم مسؤولية الإدارة؟';
	@override String get transferConflictHint => 'حدّث المستخدمون الآخرون السجل، فحدّث ثم أعد المحاولة.';
	@override String get transferCreatedByHint => 'يبقى سجل المنشئ دون تغيير؛ وهذا الإجراء مستقل عن أذونات المشاركة.';
	@override String get transferFailedBody => 'فشل التسليم. حاول مجددًا لاحقًا.';
	@override String get transferKeepDefaultHint => 'الافتراضي عدم الاحتفاظ: بعد التسليم لن تتمكن من الوصول إلى هذا السجل.';
	@override String get transferKeepOnHint => 'عند الاحتفاظ يمكنك مواصلة العرض والاستماع، وتدير المشاركة والحذف من المسؤول الجديد.';
	@override String get transferKeepSectionTitle => 'وصول المسؤول السابق';
	@override String get transferKeepViewer => 'الاحتفاظ بصلاحية العرض بعد التسليم';
	@override String get transferOnlyOwner => 'لا يستطيع تسليم مسؤولية الإدارة إلا المسؤول الحالي.';
	@override String get transferPersonalUnsupported => 'لا يُدعَم تسليم مسؤولية الإدارة للسجلّات الشخصية حاليًا.';
	@override String get transferScopeHint => 'يغيّر التسليم المسؤول فقط؛ ويبقى انتماء السجل (المؤسسة ومساحة العمل) دون تغيير.';
	@override String get transferSubmit => 'تسليم مسؤولية الإدارة';
	@override String get transferSubmitting => 'جارٍ التسليم…';
	@override String get transferSuccessKeptAccess => 'لا تزال تحتفظ بصلاحية العرض؛ وتدير المشاركة من المسؤول الجديد.';
	@override String transferSuccessOwner({required Object name}) => 'المسؤول الجديد: ${name}';
	@override String get transferSuccessScopeUnchanged => 'بقي انتماء السجل دون تغيير (المؤسسة ومساحة العمل).';
	@override String get transferSuccessTitle => 'سُلّمت مسؤولية الإدارة';
	@override String get transferTitle => 'تسليم مسؤولية الإدارة';
	@override String get untitledRecord => 'سجل بدون عنوان';
	@override String get uploadNoticeHint => 'أكّد إشعار التسجيل الحالي. هذا التأكيد للرفع الآن؛ ولا يُعيد كتابة التأكيد التاريخي عند بدء التسجيل ولا يغيّر مساحة الحفظ.';
	@override String get uploadNoticeTitle => 'التأكيد قبل الرفع';
	@override String get uploadRecording => 'رفع التسجيل';
	@override String get visibilityOwnerOnly => 'مرئي لي فقط';
	@override String get visibilityShared => 'مُشارك';
}

// Path: welcome
class _Translations$welcome$ar_SA extends Translations$welcome$zh_CN {
	_Translations$welcome$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get step1Title => 'اتصال بسيط';
	@override String get step1Desc => 'استمتع بفرصة التواصل السلس. في أي وقت، وفي أي مكان.';
	@override String get step2Title => 'آمن وخاص';
	@override String get step2Desc => 'التشفير من طرف لآخر يحافظ على خصوصية لحظاتك تماماً';
	@override String get step3Title => 'جاهز للاستكشاف؟';
	@override String get step3Desc => 'انضم إلى مجتمع نابض بالحياة. لنبدأ المحادثة!';
	@override String get next => 'التالي';
	@override String get getStarted => 'ابدأ';
	@override String get skip => 'تخطي';
}

// Path: workspace
class _Translations$workspace$ar_SA extends Translations$workspace$zh_CN {
	_Translations$workspace$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get navOverview => 'نظرة عامة';
	@override String get navProjects => 'المشاريع';
	@override String get navChannels => 'القنوات';
	@override String get navGroups => 'المجموعات';
	@override String get pickerTitle => 'مساحات عملي';
	@override String get switchWorkspace => 'تبديل مساحة العمل';
	@override String get pickerEmptyTitle => 'لا توجد مساحات عمل بعد';
	@override String get pickerEmptySubtitle => 'أنشئ مساحة عمل وابدأ التعاون الجماعي في 3 دقائق (يُنشأ تلقائياً قناة Announcements ومجموعة General)';
	@override String get archivedBadge => 'مؤرشفة';
	@override String get emptyNoWorkspace => 'يرجى أولاً اختيار مساحة عمل أو إنشائها';
	@override String get experienceModePersonal => 'شخصي';
	@override String get switchToPersonal => 'التبديل إلى الشخصي';
	@override String get createTitle => 'إنشاء مساحة عمل';
	@override String get createDesc => 'إنشاء واحد يُنجز تلقائياً: مساحة العمل، وعضويتك فيها (Owner)، وقناة Announcements، ومجموعة General. إما نجاح الكل أو التراجع عن الكل.';
	@override String get createNameLabel => 'اسم مساحة العمل';
	@override String get createNameHint => 'مثال: فريق مشروع إعادة تصميم الموقع';
	@override String get createNameRequired => 'لا يمكن أن يكون اسم مساحة العمل فارغاً';
	@override String get createSubmit => 'إنشاء';
	@override String get createEntry => 'إنشاء مساحة عمل';
	@override String get createSuccess => 'تم إنشاء مساحة العمل بنجاح';
	@override String get createIdempotentHit => 'توجد مساحة عمل بنفس الاسم بالفعل، وسيتم الدخول إليها مباشرة';
	@override String get createTemplateTitle => 'سيُهيَّأ تلقائياً';
	@override String get createTemplateChannel => 'قناة Announcements (تصبح ناشراً ومشتركاً فيها)';
	@override String get createTemplateGroup => 'مجموعة General (تصبح عضواً فيها)';
	@override String get createTemplateOwner => 'تصبح Owner لمساحة العمل (عضو مساحة عمل)';
	@override String get overviewTitle => 'نظرة عامة';
	@override String get overviewResources => 'ملخص الموارد';
	@override String get overviewPinnedContent => 'المحتوى المثبّت في القنوات';
	@override String get overviewPinnedEmpty => 'لا يوجد محتوى مثبّت في القنوات بعد؛ إعلانات المجموعات لا تُجمَّع هنا (إعلانات المجموعات تخص كل مجموعة)';
	@override String get overviewRecentFiles => 'الملفات الأخيرة';
	@override String get overviewRecentFilesEmpty => 'ستظهر الملفات المرفوعة حديثاً هنا؛ ويمكنك أيضاً عرض المرفقات داخل كل قناة';
	@override String get membersTitle => 'أعضاء مساحة العمل';
	@override String membersCountLabel({required Object count}) => '${count} أعضاء';
	@override String get membersEmpty => 'لا يوجد أعضاء في مساحة العمل بعد';
	@override String get membersEmptySubtitle => 'ادعُ مستخدمين مسجلين ليصبحوا أعضاء مساحة العمل (Owner / Member / Guest)';
	@override String get membersViewAll => 'عرض الكل';
	@override String get projectsEmptyTitle => 'لا توجد مشاريع بعد';
	@override String get projectsEmptySubtitle => 'تُستخدم المشاريع لتتبع أهداف تسليم واضحة؛ وينطبق الأمر نفسه على مساحات العمل المجتمعية التي فيها قنوات ومجموعات فقط';
	@override String get channelsEmptyTitle => 'لا توجد قنوات في مساحة العمل بعد';
	@override String get channelsEmptySubtitle => 'تُستخدم القنوات للنشر المستمر للمحتوى (الإعلانات/المواد)، وللنقاش انتقل إلى المجموعات';
	@override String channelTileSubtitle({required Object count}) => '${count} مشتركين';
	@override String get channelDetailTitle => 'القناة';
	@override String get groupsEmptyTitle => 'لم تنضم إلى أي مجموعة في مساحة العمل بعد';
	@override String get groupsEmptySubtitle => 'المجموعات هي مساحة النقاش الفوري داخل مساحة العمل (المدخل الوحيد للدردشة)';
	@override String groupTileSubtitle({required Object count}) => '${count} أعضاء المجموعة';
	@override String get inviteTitle => 'دعوة أعضاء مساحة العمل';
	@override String get inviteDesc => 'الدعوة متاحة للمستخدمين المسجلين فقط؛ الانضمام إلى مساحة العمل لا يعني تلقائياً الانضمام إلى المجموعات أو الاشتراك في القنوات — يمكنك الانضمام في الوقت نفسه إلى مجموعة General وإرسال دعوة قناة Announcements';
	@override String get inviteSearchHint => 'ابحث باسم المستخدم / معرّف المستخدم';
	@override String get inviteEntry => 'دعوة أعضاء مساحة العمل';
	@override String get inviteJoinGroupOption => 'الانضمام أيضاً إلى مجموعة General (يصبح عضواً في المجموعة)';
	@override String get inviteSubscribeChannelOption => 'إرسال دعوة قناة Announcements أيضاً';
	@override String get inviteOptionUnavailable => 'لم يُعثر على المورد المقابل، هذا الخيار غير متاح';
	@override String get inviteSubmit => 'إرسال الدعوة';
	@override String get inviteResultsTitle => 'النتائج (ثلاث نتائج مستقلة)';
	@override String get inviteResultWorkspace => 'الانضمام إلى مساحة العمل (يصبح عضو مساحة عمل)';
	@override String get inviteResultGroup => 'الانضمام إلى مجموعة General (يصبح عضو المجموعة)';
	@override String get inviteResultChannel => 'إرسال دعوة قناة Announcements (يصبح مشتركاً بعد قبول الدعوة)';
	@override String get resultIdle => 'لم يُنفَّذ';
	@override String get resultRunning => 'قيد التنفيذ';
	@override String get resultSuccess => 'نجح';
	@override String get resultFailed => 'فشل';
	@override String get joinEntry => 'الانضمام إلى مساحة عمل';
	@override String get joinByTeamCode => 'الانضمام إلى مساحة عمل برمز الفريق';
	@override String get joinTitle => 'الانضمام إلى مساحة العمل';
	@override String get joinDesc => 'أدخل رمز الفريق للانضمام إلى مساحة العمل';
	@override String get joinCodeLabel => 'رمز الفريق';
	@override String get joinCodeHint => '8 أحرف كبيرة أو أرقام';
	@override String get joinSubmit => 'انضمام';
	@override String joinSuccess({required Object name}) => 'تم الانضمام إلى «${name}»';
	@override String get joinAlreadyMember => 'أنت في مساحة العمل هذه بالفعل';
	@override String get joinInvalidCode => 'رمز الفريق غير صالح أو منتهي الصلاحية';
	@override String get joinExpiredCode => 'انتهت صلاحية رمز الفريق';
	@override String get inviteCodeSectionTitle => 'دعوة برمز الفريق';
	@override String get inviteCodeGenerate => 'إنشاء رمز الفريق';
	@override String get inviteCodeCopy => 'نسخ';
	@override String get inviteCodeRevoke => 'إبطال';
	@override String inviteCodeExpiresAt({required Object expiresAt}) => 'صالح حتى ${expiresAt}';
	@override String get roleOwner => 'Owner';
	@override String get roleMember => 'Member';
	@override String get roleGuest => 'Guest';
	@override String removeMemberTitle({required Object name}) => 'إزالة عضو مساحة العمل ${name}';
	@override String get removeMemberDesc => 'بعد الإزالة ينتهي وصوله إلى مساحة العمل؛ إذا كانت لديه مهام غير مكتملة أو مشاريع مسؤول عنها، فسيعيد الخادم قائمة التعارضات ويُلغي هذه الإزالة';
	@override String get removeMemberConfirm => 'تأكيد الإزالة';
	@override String changeRoleTitle({required Object name}) => 'تعديل دور ${name} في مساحة العمل';
	@override String transferTitle({required Object name}) => 'نقل دور Owner الرئيسي إلى ${name}';
	@override String get transferDesc => 'بعد النقل تصبح عضو مساحة عمل عادياً (Member)، ويحصل الطرف الآخر على كامل صلاحيات الحوكمة';
	@override String get transferConfirm => 'تأكيد النقل';
	@override String get governanceTitle => 'حوكمة مساحة العمل';
	@override String get brandingEntry => 'إعدادات العلامة (الاسم / Logo / اللون الأساسي)';
	@override String get archiveEntry => 'أرشفة مساحة العمل';
	@override String get restoreEntry => 'استعادة مساحة العمل';
	@override String get archiveTitle => 'أرشفة مساحة العمل';
	@override String get archiveDesc => 'بعد الأرشفة يصبح الجميع للقراءة فقط (تُرفض عمليات الكتابة من الخادم)، ويمكن الاستعادة في أي وقت';
	@override String get archiveConfirm => 'تأكيد الأرشفة';
	@override String get restoreTitle => 'استعادة مساحة العمل';
	@override String get restoreDesc => 'بعد الاستعادة تعود مساحة العمل للقراءة والكتابة';
	@override String get restoreConfirm => 'تأكيد الاستعادة';
	@override String get archivedBanner => 'مساحة العمل مؤرشفة: يمكن عرض المحتوى وعمليات الكتابة معطّلة؛ يمكن لـ Owner الاستعادة من صفحة الأعضاء';
	@override String get brandingTitle => 'علامة مساحة العمل';
	@override String get brandingNameLabel => 'اسم العلامة';
	@override String get brandingLogoLabel => 'عنوان Logo';
	@override String get brandingLogoHint => 'https://… (عنوان صورة Logo لمساحة العمل)';
	@override String get brandingColorLabel => 'اللون الأساسي primaryColor';
	@override String get brandingColorHint => '#2474E5';
	@override String get brandingColorHelper => 'يُدعم #RRGGBB / #AARRGGBB فقط؛ القيم غير الصالحة تعود إلى لون السمة الافتراضي';
	@override String get brandingColorInvalid => 'تنسيق اللون الأساسي غير صحيح، يُدعم #RRGGBB / #AARRGGBB فقط';
	@override String get brandingSaved => 'تم حفظ إعدادات العلامة';
	@override String get brandingPreview => 'معاينة اللون الأساسي';
	@override String get brandingPreviewApplied => 'سيُطبَّق اللون الأساسي الحالي داخل مساحة العمل';
	@override String get brandingPreviewFallback => 'إذا لم يُضبط أو كان غير صالح، يُستخدم لون السمة الافتراضي';
	@override String get projectCreateEntry => 'مشروع جديد';
	@override String get projectCreateTitle => 'مشروع جديد';
	@override String get projectNameLabel => 'اسم المشروع';
	@override String get projectNameHint => 'مثال: إعادة تصميم الموقع';
	@override String get projectNameRequired => 'لا يمكن أن يكون اسم المشروع فارغاً';
	@override String get projectDescLabel => 'وصف المشروع (اختياري)';
	@override String get projectDescHint => 'ماذا سيقدّم هذا المشروع؟';
	@override String get projectSubmit => 'إنشاء';
	@override String get projectCreateSuccess => 'تم إنشاء المشروع بنجاح';
	@override String get projectDetailTitle => 'تفاصيل المشروع';
	@override String get projectOwnerLabel => 'المسؤول';
	@override String get projectStatusLabel => 'الحالة';
	@override String get projectStatusActive => 'قيد التنفيذ';
	@override String get projectStatusDone => 'مكتمل';
	@override String get projectMarkDone => 'وضع علامة مكتمل';
	@override String get projectReopen => 'إعادة فتح المشروع';
	@override String get projectStatusChanged => 'تم تحديث حالة المشروع';
	@override String get projectTasksSection => 'المهام';
	@override String get taskNewEntry => 'مهمة جديدة';
	@override String get taskFormCreateTitle => 'مهمة جديدة';
	@override String get taskFormEditTitle => 'تعديل المهمة';
	@override String get taskTitleLabel => 'عنوان المهمة';
	@override String get taskTitleRequired => 'لا يمكن أن يكون عنوان المهمة فارغاً';
	@override String get taskAssigneeLabel => 'المسؤول (عضو مساحة العمل)';
	@override String get taskAssigneeNone => 'بدون تعيين حالياً';
	@override String get taskAssigneeRefresh => 'تحديث قائمة المرشحين للمسؤولية';
	@override String get taskSubmitCreate => 'إنشاء المهمة';
	@override String get taskSubmitSave => 'حفظ';
	@override String get taskCreatedToast => 'تم إنشاء المهمة';
	@override String get taskExistingToast => 'توجد مهمة بنفس العنوان بالفعل، وسيتم استخدام المهمة الموجودة مباشرة';
	@override String get taskUpdatedToast => 'تم حفظ المهمة';
	@override String get taskFilterAll => 'الكل';
	@override String get taskStatusTodo => 'قيد الانتظار';
	@override String get taskStatusDoing => 'قيد التنفيذ';
	@override String get taskStatusReview => 'قيد المراجعة';
	@override String get taskStatusDone => 'مكتملة';
	@override String taskAdvanceTo({required Object status}) => 'الانتقال إلى «${status}»';
	@override String taskFallbackMenuTitle({required Object title}) => 'إعادة ${title} إلى…';
	@override String taskStatusMovedToast({required Object status}) => 'تم الانتقال إلى «${status}»';
	@override String get taskEmptyTitle => 'لا توجد مهام بعد';
	@override String get taskEmptySubtitle => 'تتبّع التنفيذ بأربع حالات: قيد الانتظار ← قيد التنفيذ ← قيد المراجعة ← مكتملة';
	@override String get projectsLoadMore => 'تحميل المزيد';
	@override String get projectW2SectionTitle => 'تعاون المشروع';
	@override String get projectMembersEntry => 'الأعضاء';
	@override String get projectMilestonesEntry => 'المعالم';
	@override String get projectChannelsEntry => 'قنوات المشروع';
	@override String get projectInsightsEntry => 'تجميع المحتوى';
	@override String get projectNoPermission => 'لا توجد صلاحية: يمكن العرض لأعضاء المشروع أو مسؤول المشروع أو Owner مساحة العمل فقط';
	@override String get projectGuestReadonly => 'صلاحية الضيف (Guest) للقراءة فقط على المشروع';
	@override String get projectLoadMore => 'تحميل المزيد';
	@override String get projectMembersTitle => 'أعضاء المشروع';
	@override String get projectMemberEmptyTitle => 'لا يوجد أعضاء في المشروع بعد';
	@override String get projectMemberEmptySubtitle => 'يمكن لمسؤول المشروع دعوة مستخدمين مسجلين للانضمام إلى هذا المشروع';
	@override String get projectMemberInviteTitle => 'دعوة أعضاء المشروع';
	@override String get projectMemberInviteFieldHint => 'معرّف المستخدم المسجل المراد دعوته';
	@override String get projectMemberInviteInvalidUid => 'يرجى إدخال معرّف مستخدم صالح';
	@override String get projectMemberInviteSubmit => 'دعوة';
	@override String get projectMemberInviteSuccess => 'تمت إضافته عضواً في المشروع';
	@override String get projectMemberInviteExisting => 'هذا المستخدم عضو في المشروع بالفعل';
	@override String projectMemberRemoveConfirmTitle({required Object name}) => 'إزالة عضو المشروع ${name}';
	@override String get projectMemberRemoveConfirmDesc => 'بعد الإزالة سيفقد هذا المستخدم الوصول إلى محتوى المشروع (يمكن دعوته من جديد)';
	@override String get projectMemberRemoveSubmit => 'إزالة';
	@override String get projectMemberRemovedToast => 'تمت الإزالة';
	@override String get projectMemberAlreadyRemovedToast => 'هذا المستخدم لم يعد عضواً في المشروع';
	@override String projectMemberTransferTitle({required Object name}) => 'نقل مسؤولية المشروع إلى ${name}';
	@override String get projectMemberTransferDesc => 'بعد النقل يحصل الطرف الآخر على كامل صلاحيات إدارة المشروع';
	@override String get projectMemberTransferConfirm => 'تأكيد النقل';
	@override String get projectMemberTransferDoneToast => 'تم نقل مسؤولية المشروع';
	@override String get projectMilestonesTitle => 'المعالم';
	@override String get projectMilestoneEmptyTitle => 'لا توجد معالم بعد';
	@override String get projectMilestoneEmptySubtitle => 'استخدم المعالم لوسم نقاط المشروع الرئيسية (مخطط ← مُحقَّق، باتجاه واحد)';
	@override String get projectMilestoneCreateTitle => 'معلم جديد';
	@override String get projectMilestoneNameLabel => 'الاسم';
	@override String get projectMilestoneNameRequired => 'لا يمكن أن يكون اسم المعلم فارغاً';
	@override String get projectMilestoneDueDateLabel => 'تاريخ الاستحقاق (YYYY-MM-DD، اختياري)';
	@override String get projectMilestoneDueDateInvalid => 'يجب أن يكون تنسيق التاريخ YYYY-MM-DD';
	@override String get projectMilestoneCreateSubmit => 'إنشاء';
	@override String get projectMilestoneCreatedToast => 'تم إنشاء المعلم';
	@override String get projectMilestoneFilterAll => 'الكل';
	@override String get projectMilestoneFilterPlanned => 'مخطط';
	@override String get projectMilestoneFilterReached => 'مُحقَّق';
	@override String get projectMilestoneReach => 'وضع علامة مُحقَّق';
	@override String get projectMilestoneReachedToast => 'تم تحقيق المعلم';
	@override String get projectMilestoneAlreadyReachedToast => 'تم تحقيق هذا المعلم بالفعل';
	@override String get projectMilestoneReachedHint => 'مُحقَّق (لا يمكن التراجع)';
	@override String get projectMilestoneDueLabel => 'الاستحقاق';
	@override String get projectChannelsTitle => 'قنوات المشروع';
	@override String get projectChannelEmptyTitle => 'لا توجد قنوات مرتبطة بعد';
	@override String get projectChannelEmptySubtitle => 'بعد ربط قناة مساحة العمل، يُجمَّع محتواها المثبّت ومنشوراتها الأخيرة في هذا المشروع';
	@override String get projectChannelLinkTitle => 'اختيار القناة المراد ربطها';
	@override String get projectChannelNoCandidate => 'لا توجد قنوات مرشحة للربط';
	@override String get projectChannelLinkedToast => 'تم ربط القناة';
	@override String get projectChannelLinkExistingToast => 'هذه القناة مرتبطة بالفعل';
	@override String projectChannelUnlinkTitle({required Object name}) => 'إلغاء ربط ${name}';
	@override String get projectChannelUnlinkDesc => 'بعد الإلغاء لن يُجمَّع محتوى هذه القناة في هذا المشروع';
	@override String get projectChannelUnlinkSubmit => 'إلغاء الربط';
	@override String get projectChannelUnlinkedToast => 'تم إلغاء الربط';
	@override String get projectInsightsTabPinned => 'الرسائل المثبّتة';
	@override String get projectInsightsTabResources => 'روابط الموارد';
	@override String get projectInsightsTabActivity => 'نشاط المشروع';
	@override String get projectInsightsTabPosts => 'المنشورات ذات الصلة';
	@override String get projectInsightsPinnedEmpty => 'لا يوجد محتوى مثبّت في القنوات المرتبطة';
	@override String get projectInsightsResourcesEmpty => 'لا توجد روابط موارد في المشروع بعد';
	@override String get projectInsightsActivityEmpty => 'لا يوجد نشاط في المشروع بعد';
	@override String get projectInsightsPostsEmpty => 'لا توجد منشورات في القنوات المرتبطة';
	@override String projectInsightsPostAuthor({required Object name}) => 'نشر ${name}';
	@override String get advancedFeatures => 'ميزات متقدمة';
	@override String get assistantEntry => 'المساعد الذكي';
	@override String get comingSoon => 'قريبًا';
	@override String get createOrJoinEnterprise => 'إنشاء مؤسسة أو الانضمام إليها';
	@override String get featureComingSoon => 'الميزة قيد التطوير';
	@override String get filterDm => 'رسائل مباشرة';
	@override String get filterEdit => 'تعديل';
	@override String get filterEmptyTitle => 'لا توجد محادثات مطابقة';
	@override String get filterExternalChat => 'محادثات خارجية';
	@override String get filterFlagged => 'مُعلَّم';
	@override String get filterInternalChat => 'محادثات داخلية';
	@override String get filterMentions => 'إشارات';
	@override String get filterUnread => 'غير مقروء';
	@override String get filterUnreadEmptyTitle => 'لا توجد محادثات غير مقروءة';
	@override String get myCard => 'بطاقتي';
	@override String get orgUnverified => 'غير موثّق';
	@override String get recordFaceChat => 'تسجيل الدردشة المباشرة';
	@override String get smartSummary => 'ملخص ذكي';
	@override String get tabSchedule => 'الجدول';
	@override String get tabTodo => 'المهام';
	@override String get takeABreak => 'خذ قسطًا من الراحة';
	@override String get todoEmptyTitle => 'لا توجد مهام';
	@override String get contentProtectedPending => 'تم إخفاء المحتوى مؤقتًا، في انتظار إعادة التفويض';
	@override String get contentProtectedRetry => 'إعادة التحقق';
	@override String get contentRevoked => 'لم تعد لديك صلاحية الوصول إلى محتوى مساحة العمل هذا';
}

// Path: account.alipaySim
class _Translations$account$alipaySim$ar_SA extends Translations$account$alipaySim$zh_CN {
	_Translations$account$alipaySim$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get selectMethod => 'اختيار طريقة الدفع';
	@override String get confirmPay => 'تأكيد الدفع';
	@override String get enterPassword => 'يرجى إدخال كلمة مرور الدفع';
	@override String get alipaySuccess => 'تم الدفع بنجاح';
	@override String get huabei => 'تقسيط Huabei';
	@override String get energy => 'ستحصل على 5g من الطاقة الخضراء عند نجاح الدفع';
	@override String get storeName => 'المتجر الرئيسي لتقنية المعلومات';
	@override String get paymentAmount => 'المبلغ:';
	@override String get balanceSource => 'رصيد الحساب';
}

// Path: chat.inbox
class _Translations$chat$inbox$ar_SA extends Translations$chat$inbox$zh_CN {
	_Translations$chat$inbox$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get filterDirect => 'خاصة';
	@override String get searchHint => 'ابحث عن الأسماء أو أحدث الرسائل';
	@override String get searchHistory => 'البحث في سجل الرسائل';
	@override String get unreadEmpty => 'لا توجد رسائل غير مقروءة أو معلّقة';
	@override String get emptyFilter => 'لا توجد محادثات في هذه الفئة';
	@override String get clearFilters => 'عرض جميع الرسائل';
	@override String get channelLoadFailed => 'تعذّر تحميل رسائل القنوات';
	@override String get notificationSettings => 'إعدادات الإشعارات';
	@override String get channelOnly => 'العرض في القنوات فقط';
	@override String get channelOnlyDescription => 'سيبقى الاشتراك والإشعارات. يمكنك إعادة العرض في الرسائل من صفحة القنوات.';
	@override String get restoreToInbox => 'العرض في الرسائل';
	@override String get actionFailed => 'تعذّر تنفيذ الإجراء. حاول مجددًا.';
	@override String get undo => 'تراجع';
	@override String get openChannels => 'فتح القنوات';
	@override String get channelEmptyDescription => 'حدّث الاشتراكات أو أعد إظهار القنوات المخفية من صفحة القنوات.';
}

// Path: customerService.governance
class _Translations$customerService$governance$ar_SA extends Translations$customerService$governance$zh_CN {
	_Translations$customerService$governance$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'حوكمة الدعم';
	@override String get scopeNote => 'هذه واجهة حوكمة المؤسسة (owner/admin)؛ وقرار 403 من الخادم هو الفصل النهائي في الصلاحيات.';
	@override String get limitCardTitle => 'حصة المقاعد';
	@override String get limitUnlimited => 'غير محدود';
	@override String limitValueLabel({required Object used, required Object limit}) => '${used}/${limit} مقعدًا';
	@override String get limitAtCapacity => 'بلغت الحد';
	@override String get limitAdjustAction => 'تعديل الحصة';
	@override String get limitAdjustTitle => 'تعديل حصة المقاعد';
	@override String get limitInputLabel => 'حد المقاعد (عدد صحيح موجب، فارغ = بلا حد)';
	@override String get limitClearAction => 'إزالة الحد (بلا حد)';
	@override String get limitInvalidInput => 'أدخل عددًا صحيحًا موجبًا';
	@override String get limitSaved => 'حُدّثت الحصة';
	@override String get seatsSectionTitle => 'المقاعد';
	@override String get seatsEmpty => 'لا توجد مقاعد بعد';
	@override String get seatEnabledBadge => 'مُفعّل';
	@override String get seatSuspendedBadge => 'موقوف';
	@override String seatIdentityLabel({required Object identity}) => 'مقعد ${identity}';
	@override String seatCapacityLabel({required Object active, required Object max}) => '${active}/${max} محادثة';
	@override String get seatLoadMore => 'تحميل المزيد';
	@override String get suspendAction => 'إيقاف المقعد';
	@override String get resumeAction => 'تفعيل المقعد';
	@override String get suspendConfirmTitle => 'إيقاف هذا المقعد؟';
	@override String get suspendConfirmBody => 'لا يمكن للمقاعد الموقوفة استلام محادثات جديدة؛ والمحادثات الجارية لا تتأثر ويمكن التفعيل في أي وقت.';
	@override String get actionDone => 'نُفّذ الإجراء';
	@override String get actionFailed => 'فشل الإجراء. حاول مجددًا لاحقًا';
	@override String get errorForbidden => 'لا توجد صلاحية حوكمة: حوكمة الدعم متاحة لمالك المؤسسة ومسؤوليها فقط';
	@override String get errorNoDefaultWorkspace => 'لم تُعيَّن مساحة عمل افتراضية للمؤسسة؛ فلا يمكن تحديد نطاق حوكمة الدعم';
	@override String get errorLoadFailed => 'فشل التحميل';
	@override String errorWithCode({required Object msg, required Object code}) => '${msg} (الرمز ${code})';
	@override String seatLimitExceededHint({required Object used, required Object limit}) => 'امتلأت حصة المقاعد: المستخدم ${used}/${limit}، ولا يمكن إضافة مقاعد (seat_limit_exceeded)';
	@override String get retry => 'إعادة المحاولة';
}

// Path: organization.common
class _Translations$organization$common$ar_SA extends Translations$organization$common$zh_CN {
	_Translations$organization$common$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get moreActions => 'المزيد من الإجراءات';
	@override String get rename => 'إعادة تسمية';
	@override String get close => 'إغلاق';
	@override String get reload => 'إعادة تحميل';
	@override String get createFailed => 'فشل الإنشاء';
	@override String get addFailed => 'فشل الإضافة';
	@override String get confirmArchive => 'تأكيد الأرشفة';
	@override String get forbidden403 => 'لا تملك صلاحية تنفيذ هذا الإجراء (403)';
	@override String get noMembers => 'لا يوجد أعضاء';
	@override String get targetUidHint => 'UID المستخدم الآخر (رقم)';
	@override String get uidMustBePositive => 'يجب أن يكون UID المستخدم عدداً صحيحاً موجباً';
	@override String get loading => 'جارٍ التحميل…';
	@override String get loadMore => 'تحميل المزيد';
	@override String get orgStatusPending => 'قيد المراجعة';
	@override String get orgStatusRejected => 'لم تجتز المراجعة';
}

// Path: organization.home
class _Translations$organization$home$ar_SA extends Translations$organization$home$zh_CN {
	_Translations$organization$home$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get createOrg => 'إنشاء منظمة';
	@override String get orgNameLabel => 'اسم المنظمة (1-200 حرفاً)';
	@override String createFailedWith({required Object msg, required Object code}) => 'فشل الإنشاء: ${msg} (${code})';
	@override String get createSubmittedPendingReview => 'تم الإرسال. بانتظار مراجعة فريق العمليات؛ يمكن استخدام المؤسسة بشكل طبيعي بعد الموافقة';
	@override String get tabOrg => 'المنظمات';
	@override String get myInvitations => 'دعواتي';
	@override String get emptyHint => 'لم تنضم إلى أي منظمة بعد\nاسحب للأسفل للتحديث أو أنشئ منظمة من الزر في أعلى اليمين';
}

// Path: organization.detail
class _Translations$organization$detail$ar_SA extends Translations$organization$detail$zh_CN {
	_Translations$organization$detail$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get leaveOrg => 'مغادرة المؤسسة';
	@override String get leaveOrgBody => 'تُلغي المغادرة الوصول إلى دليل المؤسسة ومجموعاتها وقنواتها وملفاتها. تبقى ملفات المؤسسة محفوظة. يلزم الحصول على دعوة للانضمام مجددًا.';
	@override String get leaveFailed => 'تعذرت المغادرة';
	@override String get leaveOwnerHint => 'انقل ملكية المؤسسة قبل المغادرة';
	@override String get leaveCleanupFailed => 'تمت المغادرة ولكن تعذر مسح التفضيلات المحلية. أعد التشغيل وتحقق من المساحة المختارة';
	@override String get title => 'تفاصيل المنظمة';
	@override String get notFound => 'المنظمة غير موجودة';
	@override String get archiveOrg => 'أرشفة المنظمة';
	@override String get archiveConfirmBody => 'بعد الأرشفة تدخل المنظمة في وضع القراءة فقط، وتُرفض جميع عمليات الكتابة (fail-closed)، ولا يمكن فك القفل إلا بالاستعادة (restore). لن يتم حذف الأعضاء ولا البيانات.';
	@override String get restoreOrg => 'استعادة المنظمة';
	@override String get restoreConfirmBody => 'بعد الاستعادة تعود المنظمة إلى الحالة active وتُتاح عمليات الكتابة من جديد.';
	@override String get confirmRestore => 'تأكيد الاستعادة';
	@override String get restoreFailed => 'فشلت الاستعادة';
	@override String get archiveFailed => 'فشلت الأرشفة';
	@override String get renameOrgTitle => 'إعادة تسمية المنظمة';
	@override String get renameOrgLabel => 'اسم المنظمة (1-200 حرفاً)';
	@override String get renameAction => 'تغيير الاسم';
	@override String get renameFailed => 'فشلت إعادة التسمية';
	@override String get deletionPreflight => 'فحص مسبق لحذف الحساب';
	@override String get deletionPreflightDesc => 'اعرض مجالات الاعتماد التي تمنع حذف هذا الحساب';
	@override String observedAt({required Object ts}) => 'وقت الملاحظة: ${ts}';
	@override String factDomains({required Object domains}) => 'مجالات الاعتماد المشمولة: ${domains}';
	@override String get noBlockers => 'لا توجد عوائق';
	@override String get blockers => 'العوائق:';
	@override String get factUnavailable => 'حقائق مجالات الاعتماد غير متاحة، ورُفض الفحص المسبق للحذف (fail-closed)';
	@override String preflightFailed({required Object msg, required Object code}) => 'فشل الفحص المسبق: ${msg} (${code})';
	@override String myRoleAndStatus({required Object role, required Object status}) => 'دوري: ${role} · الحالة: ${status}';
	@override String get archivedBadge => 'المنظمة مؤرشفة (قراءة فقط)';
	@override String get archivedHint => 'أثناء الأرشفة تُرفض جميع عمليات الكتابة، ولا يتاح إلا الاستعادة';
	@override String defaultWsSet({required Object id}) => 'مساحة العمل الافتراضية (Workspace): ${id}';
	@override String get defaultWsUnset => 'مساحة العمل الافتراضية (Workspace): غير محددة';
	@override String get defaultWsNote => 'حقيقة إشارة فقط؛ لا تعني أي عضوية في أي workspace';
	@override String get memberList => 'قائمة الأعضاء';
	@override String get memberListRestricted => 'قائمة الأعضاء (يراها owner/admin فقط)';
	@override String get invitationManage => 'إدارة الدعوات';
	@override String get invitationManageRestricted => 'إدارة الدعوات (owner/admin فقط)';
	@override String get deptEntry => 'دليل الأقسام';
	@override String get deptEntryRestricted => 'دليل الأقسام (الإدارة للمصرّح لهم فقط)';
	@override String get more => 'المزيد';
	@override String get archiveEntrySubtitle => 'يدخل وضع القراءة فقط؛ يمكن استعادته في أي وقت';
	@override String get restoreEntrySubtitle => 'العودة إلى الحالة active';
}

// Path: organization.members
class _Translations$organization$members$ar_SA extends Translations$organization$members$zh_CN {
	_Translations$organization$members$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'الأعضاء';
	@override String loadMoreFailed({required Object err}) => 'فشل تحميل المزيد: ${err}';
	@override String get changeRole => 'تغيير الدور';
	@override String changeRoleBody({required Object name, required Object from, required Object to}) => 'سيتم تغيير دور «${name}» من ${from} إلى ${to}.';
	@override String get confirmChange => 'تأكيد التغيير';
	@override String get changeRoleFailed => 'فشل تغيير الدور';
	@override String get removeMember => 'إزالة العضو';
	@override String removeMemberBody({required Object name}) => 'سيتم إخراج «${name}» من هذه المنظمة. لن يتم حذف حسابه.';
	@override String get confirmRemove => 'تأكيد الإزالة';
	@override String get removeFailed => 'فشلت الإزالة';
	@override String get transferOwner => 'نقل الملكية';
	@override String transferOwnerBody({required Object name}) => 'للمنظمة مالك واحد فقط (C04): أكّد تعيين «${name}» مالكاً،\nوسيتم تخفيضك إلى مسؤول/عضو عادي. يؤثر هذا الإجراء مباشرة في السيطرة على المنظمة.';
	@override String get confirmTransfer => 'تأكيد النقل';
	@override String get transferFailed => 'فشل النقل';
	@override String get demoteToMember => 'تخفيض إلى عضو';
	@override String get promoteToAdmin => 'ترقية إلى مسؤول';
	@override String transferOwnerTo({required Object name}) => 'نقل الملكية إلى «${name}»';
	@override String get ownerCannotChangeHere => 'لا يمكن تغيير Owner هنا؛ استخدم «نقل الملكية»';
	@override String get viewDetail => 'عرض الملف';
	@override String get suspendMember => 'تعليق العضو';
	@override String suspendBody({required Object name}) => 'تعليق وصول ${name} إلى هذه المؤسسة (فوري؛ لا يؤثر على حسابه الشخصي أو مؤسساته الأخرى). يمكن استعادته في أي وقت.';
	@override String get confirmSuspend => 'تأكيد التعليق';
	@override String get suspendFailed => 'فشل التعليق';
	@override String get restoreMember => 'استعادة العضو';
	@override String restoreBody({required Object name}) => 'استعادة وصول ${name} إلى هذه المؤسسة.';
	@override String get confirmRestoreMember => 'تأكيد الاستعادة';
	@override String get restoreFailed => 'فشلت الاستعادة';
	@override String get offboardMember => 'إنهاء العضوية (نهائي)';
	@override String offboardBody({required Object name}) => 'سيغادر ${name} هذه المؤسسة: removed حالة نهائية لا رجعة فيها، وإعادة الانضمام تتطلب دعوة جديدة.';
	@override String get confirmOffboard => 'تأكيد الإنهاء';
	@override String get offboardFailed => 'فشل الإنهاء';
	@override String get empty => 'لا يوجد أعضاء';
}

// Path: organization.invitations
class _Translations$organization$invitations$ar_SA extends Translations$organization$invitations$zh_CN {
	_Translations$organization$invitations$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get inviteMember => 'دعوة عضو';
	@override String get invitationCreated => 'تم إنشاء الدعوة';
	@override String get tokenOnceNotice => 'يُعرض رمز الاستلام (token) هذه المرة فقط؛ انسخه فوراً وسلّمه للمستلم خارج التطبيق:';
	@override String get tokenCopied => 'تم نسخ الرمز';
	@override String get copyToken => 'نسخ الرمز';
	@override String inviteFailed({required Object msg, required Object code}) => 'فشلت الدعوة: ${msg} (${code})';
	@override String get acceptTitle => 'قبول الدعوة';
	@override String acceptBody({required Object orgId}) => 'بالموافقة ستنضم إلى المؤسسة ${orgId}.\nالدعوة للاستخدام مرة واحدة؛ والعضوية يقررها الخادم.';
	@override String get confirmAccept => 'قبول';
	@override String get acceptFailed => 'فشل القبول';
	@override String get rejectTitle => 'رفض الدعوة';
	@override String get rejectBody => 'بعد الرفض تدخل الدعوة في حالة نهائية ولا يمكن قبولها مجدداً.';
	@override String get confirmReject => 'تأكيد الرفض';
	@override String get rejectFailed => 'فشل الرفض';
	@override String get revokeTitle => 'إلغاء الدعوة';
	@override String get revokeBody => 'بعد الإلغاء تدخل الدعوة في حالة نهائية، ولن يتمكن المستخدم المستهدف من قبولها بالرمز.';
	@override String get confirmRevoke => 'تأكيد الإلغاء';
	@override String get revokeFailed => 'فشل الإلغاء';
	@override String get myInvitations => 'دعواتي';
	@override String get manageInvitations => 'إدارة الدعوات';
	@override String get createInvitation => 'إنشاء دعوة';
	@override String get empty => 'لا توجد دعوات';
	@override String get emptyRecord => 'لا توجد سجلات دعوات';
	@override String orgLine({required Object orgId}) => 'المنظمة ${orgId}';
	@override String invitationLine({required Object invitationId}) => 'الدعوة ${invitationId}';
	@override String targetLine({required Object targetUserId, required Object subtitle}) => 'الهدف ${targetUserId} · ${subtitle}';
	@override String get acceptNotice => 'انقر على الدعوة لقبولها مباشرة — لا حاجة إلى رمز؛\nوبعد القبول يكون القرار في العضوية للخادم.';
	@override String get revokeAction => 'إلغاء';
	@override String get acceptAction => 'قبول الدعوة';
	@override String get rejectAction => 'رفض';
}

// Path: organization.departments
class _Translations$organization$departments$ar_SA extends Translations$organization$departments$zh_CN {
	_Translations$organization$departments$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'إدارة الأقسام';
	@override String statusLine({required Object status}) => 'الحالة: ${status}';
	@override String memberUidLine({required Object userId}) => 'العضو ${userId}';
	@override String get viewForbiddenDetail => 'لا تملك صلاحية عرض هذا القسم (للأعضاء العاملين في هذه المنظمة فقط)';
	@override String get viewForbidden => 'لا تملك صلاحية العرض (للأعضاء العاملين في هذه المنظمة فقط)';
	@override String loadFailedWith({required Object msg, required Object code}) => 'فشل تحميل القسم: ${msg} (${code})';
	@override String loadFailed({required Object err}) => 'فشل تحميل القسم: ${err}';
	@override String get createSubHere => 'إنشاء قسم فرعي هنا';
	@override String get movePickParent => 'نقل (اختيار قسم أب جديد)';
	@override String get addMemberByUid => 'إضافة عضو (بمعرّف UID)';
	@override String get archiveDept => 'أرشفة القسم';
	@override String get createRootDept => 'إنشاء قسم جذري';
	@override String get deptNameLabel => 'اسم القسم';
	@override String createUnder({required Object parent}) => 'إنشاء داخل «${parent}»';
	@override String get renameDept => 'إعادة تسمية القسم';
	@override String get newNameLabel => 'الاسم الجديد';
	@override String get renameFailed => 'فشلت إعادة التسمية';
	@override String get moveDept => 'نقل القسم';
	@override String get rootLevel => 'جذر المؤسسة';
	@override String get moveFailed => 'فشل النقل';
	@override String get addDeptMember => 'إضافة عضو إلى القسم';
	@override String archiveConfirmBody({required Object name}) => 'بعد أرشفة «${name}» يدخل القسم في وضع القراءة فقط (تُحفظ العضويات).';
	@override String get archiveFailed => 'فشلت الأرشفة';
	@override String get emptyWithHint => 'لا توجد أقسام، أنشئ قسماً من الزر في أعلى اليمين';
	@override String get empty => 'لا توجد أقسام';
	@override String get emptySubtitle => 'نموذج الانتساب المتعدد: يمكن للعضو الواحد الانتماء إلى عدة أقسام؛ ويجب أن يكون عضو القسم أولاً عضواً في هذه المنظمة.';
	@override String get casConflictHint => 'تم تعديل القسم بشكل متزامن؛ تم تحديث أحدث شجرة الأقسام، يرجى إعادة المحاولة.';
	@override String expandNode({required Object name}) => 'توسيع "${name}"';
	@override String collapseNode({required Object name}) => 'طي "${name}"';
	@override String removeMemberUid({required Object userId}) => 'إزالة العضو ${userId}';
	@override String removeMemberConfirm({required Object userId, required Object name}) => 'سيتم إزالة العضو ${userId} من "${name}". لن يتأثر عضويته في المنظمة ووضعه في الأقسام الأخرى (نموذج الانتساب المتعدد).';
	@override String get removeMemberFailed => 'فشل إزالة عضو القسم';
	@override String get confirmRemoveMember => 'تأكيد الإزالة';
	@override String setDeptAdmin({required Object userId}) => 'تعيين ${userId} مشرفاً للقسم';
	@override String unsetDeptAdmin({required Object userId}) => 'إلغاء إشراف القسم عن ${userId}';
	@override String get setAdminFailed => 'فشل تعيين مشرف القسم';
	@override String get memberGovernActions => 'إجراءات حوكمة الأعضاء';
}

// Path: organization.picker
class _Translations$organization$picker$ar_SA extends Translations$organization$picker$zh_CN {
	_Translations$organization$picker$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'تبديل المؤسسة';
	@override String get switchEnterprise => 'تبديل المؤسسة';
	@override String get switchFailed => 'فشل التبديل';
	@override String get switchFailedRecovered => 'فشل التبديل، تمت استعادة الاختيار السابق';
	@override String get noneSelected => 'لم يتم اختيار مؤسسة';
	@override String get emptyHint => 'لم تنضم إلى أي مؤسسة بعد.\nاضغط «الانضمام إلى مؤسسة» أدناه وأدخل رمز الدعوة';
	@override String get joinEnterprise => 'الانضمام إلى مؤسسة';
	@override String get joinOrgIdLabel => 'معرّف المؤسسة';
	@override String get joinOrgIdHint => 'يتم الحصول عليه من مسؤول المؤسسة (معرّف رقمي)';
	@override String get joinOrgIdInvalid => 'أدخل معرّف مؤسسة صالحًا (رقمي)';
	@override String get joinCodeLabel => 'رمز دعوة المؤسسة';
	@override String get joinSubmit => 'انضمام';
	@override String get joinInvalidCode => 'رمز دعوة المؤسسة غير صالح أو ملغى';
	@override String get joinExpiredCode => 'انتهت صلاحية رمز دعوة المؤسسة';
	@override String joinFailed({required Object msg}) => 'فشل الانضمام: ${msg}';
	@override String get joinScanQr => 'الانضمام بمسح رمز QR';
	@override String get joinCodeOnlyHint => 'أدخل رمز الدعوة المكوّن من 8 أحرف';
	@override String get joinConfirmTitle => 'تأكيد الانضمام';
	@override String joinConfirmWith({required Object name}) => 'أنت على وشك الانضمام إلى "${name}"';
	@override String joinConfirmWithRole({required Object name, required Object role}) => 'الانضمام إلى "${name}" بصفتك ${role}؟';
	@override String get joinRoleMember => 'عضو عادي';
	@override String get joinRoleAdmin => 'مسؤول';
	@override String get joinConfirmSubmit => 'تأكيد';
	@override String get joinBack => 'رجوع';
	@override String get joinQrHint => 'وجّه الكاميرا نحو رمز QR لدعوة المؤسسة';
	@override String get joinQrInvalid => 'رمز QR ليس دعوة مؤسسة صالحة';
}

// Path: organization.inviteColleagues
class _Translations$organization$inviteColleagues$ar_SA extends Translations$organization$inviteColleagues$zh_CN {
	_Translations$organization$inviteColleagues$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'دعوة الزملاء';
	@override String get tabInvite => 'دعوة';
	@override String get tabPossible => 'زملاء محتملون';
	@override String get wechatInvite => 'دعوة عبر WeChat';
	@override String get wechatInviteHint => 'أرسل رمز الدعوة إلى أصدقاء WeChat؛ ينضمون عبر imboy';
	@override String get faceToFace => 'دعوة وجهاً لوجه';
	@override String get faceToFaceHint => 'امسح رمز QR أو أدخل رمز الدعوة';
	@override String get fromWechatGroup => 'إضافة من مجموعات WeChat';
	@override String get fromWechatGroupHint => 'شارك رمز الدعوة في مجموعة WeChat';
	@override String shareText({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}] يدعوك للانضمام إلى imboy\nرمز الدعوة: ${code} (صالح لمدة 7 أيام)\nللانضمام عبر الرابط: ${inviteUrl}\nافتح تطبيق imboy وأدخل الرمز في الدليل > الانضمام إلى المؤسسة';
	@override String get shareToWechat => 'مشاركة الدعوة إلى WeChat';
	@override String get copyInviteCode => 'نسخ رمز الدعوة';
	@override String get codeValidityHint => 'رمز الدعوة صالح لمدة 7 أيام؛ إعادة التوليد تلغي الرمز القديم فوراً';
	@override String get possibleLoadFailed => 'فشل تحميل الزملاء المحتملين، يرجى إعادة المحاولة';
	@override String get revokeFailed => 'فشل الإلغاء، يرجى المحاولة لاحقاً';
	@override String get guideCodeMissing => 'لا يوجد رمز دعوة نشط؛ اطلب أولاً من مسؤول المؤسسة إنشاء رمز';
	@override String get possibleEmptyCta => 'دعوة الزملاء';
	@override String get codeLoadFailed => 'فشل تحميل رمز الدعوة، يرجى إعادة المحاولة';
	@override String get codeMissingHint => 'لا يوجد رمز دعوة نشط؛ أنشئ رمزاً للمشاركة';
	@override String get generateCode => 'إنشاء رمز';
	@override String get generateForbidden => 'يمكن لمسؤولي المؤسسة فقط إنشاء رمز الدعوة';
	@override String get possibleEmpty => 'لا يوجد زملاء في انتظار';
	@override String get possibleEmptyHint => 'ادعُ زملاءك للانضمام';
	@override String invitedBy({required Object name}) => 'دعوة من ${name}';
	@override String invitedAt({required Object time}) => 'دُعي في ${time}';
	@override String get revoke => 'إلغاء';
	@override String get revokeTitle => 'إلغاء الدعوة';
	@override String revokeBody({required Object name}) => 'إلغاء دعوة "${name}"؟';
	@override String get revoked => 'تم إلغاء الدعوة';
	@override String get groupStep1 => 'شارك رمز الدعوة في مجموعة WeChat الخاصة بك';
	@override String get groupStep2 => 'ينسخ الزملاء الرمز ويفتحون تطبيق imboy';
	@override String get groupStep3 => 'أدخل الرمز في الدليل > الانضمام إلى المؤسسة';
	@override String codeLabelWith({required Object code}) => 'رمز الدعوة: ${code}';
}

// Path: organization.inviteQr
class _Translations$organization$inviteQr$ar_SA extends Translations$organization$inviteQr$zh_CN {
	_Translations$organization$inviteQr$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get orgQrcode => 'رمز QR للمؤسسة';
	@override String get title => 'دعوة الأعضاء';
	@override String get entryHint => 'اعرض رمز QR أو شارك رمز الدعوة؛ ينضم الآخرون بالمسح أو الإدخال';
	@override String get scanHint => 'يمكن للآخرين مسح هذا الرمز بماسح imboy الضوئي للانضمام إلى المؤسسة';
	@override String get codeLabel => 'رمز دعوة المؤسسة';
	@override String expiresWith({required Object date}) => 'صالح حتى ${date}';
	@override String get generate => 'إنشاء رمز دعوة';
	@override String get generateFirst => 'لا يوجد رمز نشط. الرمز المُنشأ صالح لمدة 7 أيام؛ يمكن الانضمام بمسحه أو إدخاله.';
	@override String get regenerate => 'إعادة الإنشاء';
	@override String get regenerateTitle => 'إعادة إنشاء رمز الدعوة؟';
	@override String get regenerateBody => 'سيُلغى الرمز الحالي فورًا؛ ولن تعمل رموز QR والرموز التي تمت مشاركتها.';
	@override String get generateFailed => 'فشل إنشاء رمز الدعوة، حاول لاحقًا';
	@override String get loadFailed => 'فشل تحميل رمز الدعوة';
	@override String get notAdmin => 'يمكن لمالك/مسؤول المؤسسة فقط إدارة رموز الدعوة';
	@override String get copyCode => 'نسخ الرمز';
	@override String get copied => 'تم نسخ رمز الدعوة';
	@override String get inviteDisabledPending => 'المؤسسة بانتظار المراجعة؛ لا يمكن دعوة الأعضاء إلا بعد اجتيازها';
}

// Path: organization.directory
class _Translations$organization$directory$ar_SA extends Translations$organization$directory$zh_CN {
	_Translations$organization$directory$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get currentMembersSection => 'المرتبطون المباشرون';
	@override String get structureSection => 'الهيكل التنظيمي';
	@override String get title => 'الدليل';
	@override String get deptSection => 'الأقسام';
	@override String get allMembersSection => 'جميع الأعضاء';
	@override String get membersRestricted => 'قائمة الأعضاء الكاملة مرئية لمسؤولي المؤسسة فقط؛ يمكنك فتح قسم لعرض أعضائه.';
	@override String get imProfileEntry => 'عرض ملف IM';
	@override String get myDepartmentsSection => 'إداراتي';
	@override String get membersSection => 'الأعضاء';
	@override String memberCountWith({required Object count}) => '${count} أعضاء';
	@override String get searchHint => 'البحث في الإدارات أو الأعضاء';
	@override String get emptyDepartments => 'لا توجد إدارات فرعية';
	@override String get emptyMembers => 'لا يوجد أعضاء';
	@override String get emptySearch => 'لا توجد نتائج';
	@override String get switchVerifyFailed => 'المؤسسة المستهدفة غير متاحة أو لم تعد عضوًا فيها';
	@override String get switchShellFailed => 'فشل تحميل مساحات العمل للمؤسسة الجديدة';
	@override String get inviteColleaguesRow => 'دعوة الزملاء...';
	@override String memberTotal({required Object count}) => '${count} أعضاء في المجموع';
}

// Path: organization.memberDetail
class _Translations$organization$memberDetail$ar_SA extends Translations$organization$memberDetail$zh_CN {
	_Translations$organization$memberDetail$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get roleLabel => 'دور المؤسسة';
	@override String get roleRestricted => 'مرئي لمسؤولي المؤسسة فقط';
	@override String get accountLabel => 'حساب الدخول';
	@override String get joinedLabel => 'تاريخ الانضمام';
	@override String get workspacesTitle => 'مساحات العمل المصرّح بها';
	@override String get workspacesEmpty => 'لا يملك هذا العضو أي مساحة عمل في هذه المؤسسة بعد';
	@override String get workspacesFailed => 'فشل تحميل مساحات العمل المصرّح بها';
}

// Path: organization.manage
class _Translations$organization$manage$ar_SA extends Translations$organization$manage$zh_CN {
	_Translations$organization$manage$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get renameWorkspace => 'إعادة تسمية مساحة العمل';
	@override String renameWorkspaceTitle({required Object name}) => 'إعادة تسمية "${name}"';
	@override String get wsMembersEntry => 'إدارة الأعضاء';
	@override String get renameGroup => 'إعادة تسمية';
	@override String renameGroupTitle({required Object name}) => 'إعادة تسمية "${name}"';
	@override String get groupGovernance => 'الأعضاء والأدوار';
	@override String get renameChannel => 'إعادة تسمية';
	@override String get channelAdmins => 'المشرفون';
	@override String get channelSubscribersEntry => 'المشتركون';
	@override String get entry => 'إدارة المؤسسة';
	@override String get entryRestricted => 'إدارة المؤسسة (للمسؤولين فقط)';
	@override String get title => 'إدارة المؤسسة';
	@override String get orgNotFound => 'المؤسسة غير موجودة أو لا تملك صلاحية عرضها';
	@override String roleLine({required Object role}) => 'دوري: ${role}';
	@override String get readOnlyHint => 'بيانات المؤسسة للقراءة فقط؛ إجراءات الإدارة متاحة للمالك أو المسؤول';
	@override String get workspaceOwnerHint => 'تُعرض فقط مساحات العمل التي تملكها؛ أما إجراءات مستوى المؤسسة (إنشاء مساحة عمل، تعيين الافتراضية) فتحتاج إلى مالك المؤسسة أو أحد المسؤولين.';
	@override String get forbiddenTitle => 'لا تملك صلاحية الإدارة';
	@override String get forbiddenBody => 'إدارة المؤسسة متاحة للمالك والمسؤولين فقط. اطلب من المسؤول تعديل دورك عند الحاجة.';
	@override String get workspaceSection => 'مساحات العمل';
	@override String get createWorkspace => 'مساحة عمل جديدة';
	@override String get workspaceNameHint => 'اسم مساحة العمل';
	@override String get workspaceEmpty => 'لا توجد مساحات عمل بعد';
	@override String get workspaceEmptyHint => 'لم تنضم بعد إلى أي مساحة عمل في هذه المؤسسة. أنشئ واحدة من الزر أعلى اليمين.';
	@override String get workspaceScopeNote => 'تُعرض فقط مساحات العمل التي انضممت إليها؛ أما غيرها في المؤسسة فلا يظهر هنا.';
	@override String get defaultBadge => 'مساحة العمل الافتراضية';
	@override String get notDefaultBadge => 'ليست الافتراضية';
	@override String get archivedBadge => 'مؤرشفة';
	@override String get ownerBadge => 'أنا المالك';
	@override String get memberBadge => 'أنا عضو';
	@override String get setDefault => 'تعيين كمساحة عمل افتراضية';
	@override String get archiveWorkspace => 'أرشفة مساحة العمل';
	@override String archiveWorkspaceTitle({required Object name}) => 'أرشفة 「${name}」؟';
	@override String get archiveWorkspaceBody => 'بعد الأرشفة تصبح مساحة العمل للقراءة فقط وتتوقف مجموعاتها وقنواتها عن الكتابة. إن كانت مساحة العمل الافتراضية للمؤسسة فحدِّد بديلاً أولاً. يمكن التراجع عن الأرشفة.';
	@override String get restoreWorkspace => 'استعادة مساحة العمل';
	@override String get resourceSection => 'المجموعات والقنوات';
	@override String get resourceNeedsWorkspace => 'تحتاج إلى مساحة عمل أولاً لإدارة المجموعات والقنوات.';
	@override String resourceLoadFailed({required Object err}) => 'فشل التحميل: ${err}';
	@override String get retry => 'إعادة المحاولة';
	@override String get groupSection => 'مجموعات المؤسسة';
	@override String get createGroup => 'مجموعة جديدة';
	@override String get creationRecoveryUnavailable => 'نتيجة الإنشاء غير معروفة، حاول لاحقاً';
	@override String groupCreatedRenamePending({required Object gid}) => 'تم إنشاء المجموعة (ID: ${gid})، ولكن لم يُحفظ الاسم';
	@override String get groupNameHint => 'اسم المجموعة';
	@override String get groupEmpty => 'لا توجد مجموعات مؤسسة بعد';
	@override String groupMembers({required Object count}) => 'الأعضاء ${count}';
	@override String get dissolveGroup => 'حل المجموعة';
	@override String dissolveGroupTitle({required Object name}) => 'حل 「${name}」؟';
	@override String get dissolveGroupBody => 'الحل غير قابل للتراجع؛ تنتهي العضوية لكن تبقى الرسائل السابقة وسجلات التدقيق.';
	@override String get channelSection => 'قنوات المؤسسة';
	@override String get createChannel => 'قناة جديدة';
	@override String get channelNameHint => 'اسم القناة';
	@override String get channelPolicyNote => 'قنوات المؤسسة مجانية وغير عامة دائماً: لا تظهر في الاستكشاف العام، ويشترك الأعضاء عبرها من مساحة العمل.';
	@override String get channelEmpty => 'لا توجد قنوات مؤسسة بعد';
	@override String channelSubscribers({required Object count}) => 'المشتركون ${count}';
	@override String get createChannelFailed => 'فشل إنشاء القناة';
	@override String get archiveChannel => 'أرشفة القناة';
	@override String archiveChannelTitle({required Object name}) => 'أرشفة 「${name}」؟';
	@override String get archiveChannelBody => 'بعد الأرشفة تخرج القناة من الواجهات العامة ولن يراها الأعضاء. يمكن التراجع عن الأرشفة.';
	@override String get restoreChannel => 'استعادة';
	@override String get archivedChannelSection => 'القنوات المؤرشفة';
}

// Path: organization.contactEntry
class _Translations$organization$contactEntry$ar_SA extends Translations$organization$contactEntry$zh_CN {
	_Translations$organization$contactEntry$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get browserEntry => 'فتح الدليل';
	@override String get loadFailed => 'فشل تحميل بيانات المؤسسة';
}

// Path: organization.hub
class _Translations$organization$hub$ar_SA extends Translations$organization$hub$zh_CN {
	_Translations$organization$hub$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get adminCsGovernance => 'حوكمة الدعم';
	@override String get adminCsGovernanceDesc => 'حصة المقاعد · تفعيل/إيقاف المقاعد';
	@override String get sectionResources => 'موارد المؤسسة';
	@override String get sectionAdmin => 'منطقة المسؤول';
	@override String get zoneMembers => 'الأعضاء';
	@override String get zoneMembersDesc => 'الدليل · استعراض حسب القسم';
	@override String get zoneDepartments => 'الأقسام';
	@override String get zoneDepartmentsDesc => 'دليل الأقسام والتسلسل';
	@override String get zoneGroups => 'المجموعات';
	@override String get zoneGroupsDesc => 'مجموعات المؤسسة · عبر إدارة المؤسسة';
	@override String get zoneChannels => 'القنوات';
	@override String get zoneChannelsDesc => 'قنوات المؤسسة · عبر إدارة المؤسسة';
	@override String get zoneTools => 'الأدوات';
	@override String get zoneToolsDesc => 'مساحات العمل · المشاريع والتعاون';
	@override String get zoneOrgTools => 'أدوات المؤسسة';
	@override String get zoneOrgToolsDesc => 'مشاريع ومهام مساحات العمل المصرح بها في هذه المؤسسة';
	@override String get adminMembers => 'إدارة الأعضاء';
	@override String get adminMembersDesc => 'الأدوار · إزالة الأعضاء';
	@override String get adminInvitations => 'إدارة الدعوات';
	@override String get adminInvitationsDesc => 'إنشاء الدعوات وإلغاؤها';
	@override String get adminManage => 'إدارة المؤسسة';
	@override String get adminManageDesc => 'مساحات العمل · المجموعات · القنوات';
}

// Path: organization.wsMembers
class _Translations$organization$wsMembers$ar_SA extends Translations$organization$wsMembers$zh_CN {
	_Translations$organization$wsMembers$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String title({required Object ws}) => 'أعضاء مساحة العمل · ${ws}';
	@override String get invite => 'دعوة أعضاء';
	@override String get inviteHint => 'الدعوة عبر المعالج الحالي (لمالك مساحة العمل فقط)';
	@override String get readOnlyHint => 'عرض للقراءة فقط؛ عمليات الكتابة لمالك مساحة العمل وحده.';
	@override String memberCount({required Object count}) => 'الأعضاء ${count}';
	@override String get notFound => 'مساحة العمل غير موجودة أو غير متاحة لك';
	@override String get roleOwner => 'المالك';
	@override String get roleMember => 'عضو';
	@override String get roleGuest => 'ضيف';
	@override String get changeRole => 'تغيير الدور';
	@override String get setRoleMember => 'تعيين كعضو';
	@override String get setRoleGuest => 'تعيين كضيف';
	@override String get transferOwner => 'نقل الملكية';
	@override String transferOwnerTitle({required Object name}) => 'نقل ملكية "${name}"؟';
	@override String get transferOwnerBody => 'بعد النقل لن تكون المالك؛ تنتقل صلاحيات الإدارة للطرف الآخر ويمكن نقلها مجددًا.';
	@override String get removeMember => 'إزالة العضو';
	@override String removeTitle({required Object name}) => 'إزالة "${name}"؟';
	@override String get removeBody => 'سيغادر العضو مساحة العمل؛ إذا كان لا يزال يملك مشاريع أو لديه مهام مفتوحة سيرفض الخادم العملية ويسرد التعارضات.';
	@override String get archivedReadOnly => 'مساحة العمل مؤرشفة: عمليات كتابة الإدارة معطلة من الخادم.';
}

// Path: organization.tools
class _Translations$organization$tools$ar_SA extends Translations$organization$tools$zh_CN {
	_Translations$organization$tools$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get title => 'أدوات المؤسسة';
	@override String titleWithOrg({required Object name}) => '${name} · أدوات المؤسسة';
	@override String get scopeNote => 'تُعرض فقط مساحات العمل التي انضممت إليها في هذه المؤسسة ومشاريعها؛ المهام والمعالم داخل صفحة المشروع.';
	@override String get archivedNote => 'المؤسسة مؤرشفة: منطقة الأدوات للقراءة فقط.';
	@override String get workspaceEmpty => 'لا توجد مساحات عمل منضم إليها';
	@override String get workspaceEmptyHint => 'مساحات العمل في هذه المؤسسة التي لم تنضم إليها لا تظهر هنا.';
	@override String projectCount({required Object count}) => 'المشاريع ${count}';
	@override String get projectsEmpty => 'لا توجد مشاريع';
	@override String projectsError({required Object err}) => 'فشل تحميل المشاريع: ${err}';
	@override String get moreInWorkspaceShell => 'استعراض كل مساحات العمل';
	@override String get moreInWorkspaceShellHint => 'فتح مبدّل مساحات العمل العام (بين المؤسسات).';
}

// Path: organization.chart
class _Translations$organization$chart$ar_SA extends Translations$organization$chart$zh_CN {
	_Translations$organization$chart$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get zoomIn => 'تكبير';
	@override String get zoomOut => 'تصغير';
	@override String get fit => 'ملاءمة النافذة';
	@override String get expand => 'توسيع الأقسام الفرعية';
	@override String get collapse => 'طي الأقسام الفرعية';
	@override String get gestureHint => 'اسحب للتنقل · اقرص للتكبير والتصغير';
	@override String directMembers({required Object count}) => 'المرتبطون المباشرون: ${count}';
}

// Path: organization.experienceUi
class _Translations$organization$experienceUi$ar_SA extends Translations$organization$experienceUi$zh_CN {
	_Translations$organization$experienceUi$ar_SA._(TranslationsArSa root) : this._root = root, super.internal(root);

	final TranslationsArSa _root; // ignore: unused_field

	// Translations
	@override String get cleanupRecordLabel => 'السجلّات';
	@override String get cleanupResourcesTruncated => 'يُعرض أول 20 عنصرًا فقط؛ وبعد المعالجة حدّث وتحقق من الباقي.';
	@override String get openPersonalTalkRecords => 'عرض سجلّات اللقاءات المباشرة الشخصية';
	@override String get talkRecordCleanupPendingBody => 'حُذفت السجلّات ولم يكتمل تنظيف الملفات بعد. يمكن عرض التقدم الفعلي؛ ولا يمكن تخطي قواعد الاستبقاء أو حماية المعالجة يدويًا.';
	@override String get talkRecordCleanupPendingTitle => 'لا يزال تنظيف ملفات الصوت جاريًا';
	@override String get talkRecordOrganizationOwnerPendingBody => 'سلّم أولًا مسؤولية إدارة سجلّات اللقاءات المباشرة للمؤسسة. ولا يرفع التسليم إشارات الهويات التاريخية تلقائيًا.';
	@override String get talkRecordOrganizationOwnerPendingTitle => 'لم تُسلَّم سجلّات اللقاءات المباشرة للمؤسسة بعد';
	@override String get talkRecordPersonalPendingBody => 'عالج أولًا سجلّات لقاءاتك المباشرة الشخصية ثم أعد فحص شروط حذف الحساب.';
	@override String get talkRecordPersonalPendingTitle => 'سجلّات اللقاءات المباشرة الشخصية قيد المعالجة';
	@override String get talkRecordRetainedIdentityPendingBody => 'لا تزال السجلّات التاريخية تشير إلى هذه الهوية، فلا يمكن إتمام حذف الحساب حاليًا. ولا يضمن تسليم السجلّات رفع هذه الإشارات.';
	@override String get talkRecordRetainedIdentityPendingTitle => 'إشارات الهويات التاريخية قيد التحقق';
	@override String get unknownBlockerTitle => 'لا تزال هناك بنود قيد المعالجة';
	@override String get viewTalkRecordCleanup => 'عرض تقدم التنظيف';
	@override String get switchSpace => 'تبديل المساحة';
	@override String get personalSpace => 'المساحة الشخصية';
	@override String get enterpriseSpaces => 'مساحات المؤسسة';
	@override String get currentSpace => 'المساحة الحالية';
	@override String get enterpriseInfo => 'بيانات المؤسسة';
	@override String get collaborationSpace => 'مساحات التعاون';
	@override String get groupContent => 'محتوى المجموعات';
	@override String get groupCollaboration => 'التعاون في المجموعات';
	@override String get defaultWorkspace => 'مساحة العمل الافتراضية';
	@override String get defaultAvailable => 'تم الإعداد';
	@override String get defaultUnknown => 'غير متاح مؤقتًا';
	@override String get defaultHint => 'انضم إلى مساحة العمل المعنية للدخول إليها؛ الإعداد الافتراضي لا يمنح صلاحية الوصول تلقائيًا.';
	@override String get accountCheck => 'فحوصات قبل حذف الحساب';
	@override String workspaceContext({required Object name}) => 'مساحة العمل: ${name}';
	@override String get noIntro => 'لا يوجد وصف';
}

/// The flat map containing all translations for locale <ar-SA>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsArSa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.account' => 'حساب',
			'account.accountSecurity' => 'أمان الحساب',
			'account.avatar' => 'الصورة الرمزية',
			'account.accountSecurityEnhance' => 'تحسين أمان الحساب',
			'account.bindMobile' => 'ربط رقم الهاتف المحمول',
			'account.bindMobileFor' => 'يستخدم لتسجيل الدخول واستعادة كلمة المرور واستلام الإشعارات المهمة',
			'account.linkEmail' => 'ربط عنوان البريد الإلكتروني',
			'account.linkEmailFor' => 'يستخدم لتسجيل الدخول والتحقق من الهوية واستلام الفواتير',
			'account.codeSentToEmail' => 'تم إرسال رمز التحقق إلى البريد الإلكتروني',
			'account.codeSentToMobile' => 'تم إرسال رمز التحقق إلى الهاتف',
			'account.currentDevice' => 'الجهاز الحالي',
			'account.deviceAvailableSpace' => 'المساحة المتوفرة في الجهاز',
			'account.deviceList' => 'قائمة الأجهزة',
			'account.deviceName' => 'اسم الجهاز',
			'account.deviceType' => 'نوع الجهاز',
			'account.deviceUsedSpace' => 'المساحة المستخدمة في الجهاز',
			'account.email' => 'البريد الإلكتروني',
			'account.forgotPassword' => 'هل نسيت كلمة المرور؟',
			'account.gender' => 'الجنس',
			'account.groupQrcode' => 'رمز QR للدردشة الجماعية',
			'account.hintLoginAccount' => 'حساب/بريد إلكتروني',
			'account.logOut' => 'تسجيل الخروج',
			'account.areYouSureLogOut' => 'هل أنت متأكد من أنك تريد تسجيل الخروج؟',
			'account.login' => 'تسجيل الدخول',
			'account.loginDeviceManagement' => 'إدارة أجهزة تسجيل الدخول',
			'account.loginEmail' => 'البريد الإلكتروني لتسجيل الدخول',
			'account.logoutAccount' => 'إلغاء الحساب',
			'account.mobile' => 'هاتف محمول',
			'account.mobileQuickLogin' => 'تسجيل الدخول بنقرة واحدة',
			'account.myAccount' => 'حسابي',
			'account.myQrcode' => 'رمز QR الخاص بي',
			'account.newPassword' => 'كلمة مرور جديدة',
			'account.newlyRegisteredPeople' => 'أشخاص جدد مسجلون',
			'account.nickname' => 'اللقب',
			'account.nicknameHint' => 'يرجى إدخال اللقب',
			'account.password' => 'كلمة المرور',
			'account.recoverPassword' => 'استعادة كلمة المرور',
			'account.birthday' => 'تاريخ الميلاد',
			'account.region' => 'المنطقة',
			'account.retypePassword' => 'إدخال كلمة المرور مرة أخرى',
			'account.scanQrCode' => 'مسح رمز QR',
			'account.setNickname' => 'تعيين اللقب',
			'account.signature' => 'التوقيع الشخصي',
			'account.signup' => 'التسجيل',
			'account.sourceQrcode' => 'إضافة عبر المسح الضوئي',
			'account.changeEmail' => 'تعديل البريد الإلكتروني',
			'account.bindEmail' => 'ربط البريد الإلكتروني',
			'account.currentEmail' => 'البريد الإلكتروني الحالي',
			'account.setPassword' => 'تعيين كلمة المرور',
			'account.setLoginPassword' => 'تعيين كلمة مرور تسجيل الدخول',
			'account.enhanceAccountSecurity' => 'تحسين أمان الحساب',
			'account.passwordLengthRequirement' => 'كلمة المرور طولها 4-32 حرفاً',
			'account.passwordMinLength' => ({required Object min}) => 'كلمة المرور تحتاج على الأقل ${min} حرف',
			'account.pleaseEnterPassword' => 'يرجى إدخال كلمة المرور',
			'account.changeMobile' => 'تغيير رقم الهاتف',
			'account.currentMobile' => 'رقم الهاتف الحالي',
			'account.newMobile' => 'رقم الهاتف الجديد',
			'account.enterMobileHint' => 'يرجى إدخال رقم الهاتف',
			'account.privacyLogoutAccount' => 'إلغاء الحساب',
			'account.wallet' => 'محفظة',
			'account.changeLoginPassword' => 'تعديل كلمة مرور تسجيل الدخول',
			'account.otherDevice' => 'أجهزة أخرى',
			'account.loginPassword' => 'كلمة مرور تسجيل الدخول',
			'account.loginPasswordDesc' => 'تستخدم لتسجيل الدخول إلى حساب IMBoy',
			'account.oldPassword' => 'كلمة المرور القديمة',
			'account.enterOldPassword' => 'يرجى إدخال كلمة المرور القديمة',
			'account.enterNewPassword' => 'يرجى إدخال كلمة المرور الجديدة',
			'account.enterNewPasswordAgain' => 'يرجى إدخال كلمة المرور الجديدة مرة أخرى',
			'account.myQRCode' => 'رمز QR الخاص بي',
			'account.profile' => 'الملف الشخصي',
			'account.setGender' => 'تعيين الجنس',
			'account.setBirthday' => 'تعيين تاريخ الميلاد',
			'account.nicknameRules' => '• طول اللقب 2-24 حرف • لا يمكن أن يحتوي على مسافات أو رموز تعبيرية فقط • لا يمكن أن يحتوي على كلمات حساسة • بعد التعديل، سيتم عرضه في جميع الدردشات',
			'account.refreshDeviceKey' => 'تحديث مفتاح الجهاز',
			'account.refreshDeviceKeyHint' => 'إذا لم تُفكّ الرسائل، حدّث المفتاح بهذا الزر',
			'account.refreshingDeviceKey' => 'جارٍ تحديث مفتاح الجهاز...',
			'account.deviceKeyRefreshed' => 'تم تحديث مفتاح الجهاز',
			'account.rechargeTitle' => 'شحن',
			'account.rechargeAmountHint' => 'أدخل مبلغ الشحن (يوان)، 0.01–10000',
			'account.rechargeAmountExample' => 'مثال: 100',
			'account.e2eeDeviceIdLabel' => 'معرّف الجهاز',
			'account.webQRLoginTitle' => 'تسجيل الدخول برمز QR',
			'account.webQRLoginHint' => 'امسح رمز QR بتطبيق ImBoy على هاتفك',
			'account.webSwitchToPassword' => 'الدخول بكلمة المرور',
			'account.webPasswordLoginTitle' => 'دخول بالحساب',
			'account.webAccountHint' => 'أدخل الحساب/الهاتف/البريد',
			'account.webPasswordHint' => 'أدخل كلمة المرور',
			'account.pleaseRelogin' => 'سجّل الدخول مجدداً',
			'account.otherLoginMethods' => 'طرق تسجيل دخول أخرى',
			'account.logoutPendingBanner' => ({required Object date}) => 'تم إرسال طلب إلغاء الحساب، ويُتوقع اكتماله في ${date}',
			'account.logoutPendingHeader' => 'حالة طلب إلغاء الحساب',
			'account.logoutCancelRequest' => 'سحب طلب إلغاء الحساب',
			'account.logoutCancelledNote' => 'تم سحب طلب إلغاء الحساب',
			'account.logoutRetainedHeader' => 'ملاحظة الاحتفاظ بالبيانات',
			'account.logoutRetainedNote' => 'بعد اكتمال الحذف: تُحفظ سجلات التدقيق والسجلات المالية وفقاً للقانون ويُجرى إخفاء هويتها؛ وستُنقل المجموعات/مساحات العمل/القنوات التي تملكها بالأولوية إلى عضو خلف',
			'account.payCancelled' => 'تم إلغاء الدفع',
			'account.payMethodTitle' => 'اختيار طريقة الدفع',
			'account.payMethodWallet' => 'رصيد المحفظة',
			'account.payMethodMock' => 'دفع محاكى (بيئة التطوير)',
			'account.payMethodAlipay' => 'Alipay',
			'account.payMethodWechat' => 'WeChat Pay',
			'account.payMethodComingSoon' => 'ستُتاح طريقة الدفع هذه قريباً، ترقّبها',
			'account.alipaySim.selectMethod' => 'اختيار طريقة الدفع',
			'account.alipaySim.confirmPay' => 'تأكيد الدفع',
			'account.alipaySim.enterPassword' => 'يرجى إدخال كلمة مرور الدفع',
			'account.alipaySim.alipaySuccess' => 'تم الدفع بنجاح',
			'account.alipaySim.huabei' => 'تقسيط Huabei',
			'account.alipaySim.energy' => 'ستحصل على 5g من الطاقة الخضراء عند نجاح الدفع',
			'account.alipaySim.storeName' => 'المتجر الرئيسي لتقنية المعلومات',
			'account.alipaySim.paymentAmount' => 'المبلغ:',
			'account.alipaySim.balanceSource' => 'رصيد الحساب',
			'account.bindAlipay' => 'ربط Alipay',
			'account.unbindAlipay' => 'إلغاء الربط',
			'account.confirmUnbindAlipay' => 'تأكيد إلغاء الربط',
			'account.loginHistoryTitle' => 'سجل تسجيل الدخول',
			'account.loginHistorySelected' => ({required Object account}) => 'الحساب المحدد: ${account}',
			'account.loginHistoryChooseToClear' => 'اختر حسابًا محفوظًا قبل مسح بياناته',
			'account.loginHistoryClear' => 'مسح بيانات الحساب المحدد على هذا الجهاز',
			'account.loginHistoryClearTitle' => 'مسح بيانات هذا الحساب على الجهاز؟',
			'account.loginHistoryClearConfirm' => 'تأكيد المسح',
			'account.loginHistoryClearBody' => ({required Object account}) => 'هل تريد مسح جميع البيانات المحلية للحساب «${account}» على هذا الجهاز؟ ستحتاج إلى تسجيل الدخول مجددًا بعد المسح. لن يُحذف الحساب وبياناته على الخادم.',
			'account.loginHistoryClearFailed' => 'لم يكتمل المسح',
			'account.loginHistoryIdentityUnavailable' => 'سجّل الدخول إلى هذا الحساب مرة واحدة، ثم سجّل الخروج وأعد المحاولة. لا يمكن تحديد الحساب بشكل موثوق من هذا السجل القديم، لذا لم تُمسح أي بيانات.',
			'account.loginHistoryCleanupBusy' => 'سجّل الخروج من الحساب الحالي وانتظر انتهاء أي عملية تسجيل دخول أو مسح، ثم أعد المحاولة.',
			'account.loginHistorySharedData' => 'يشترك هذا الحساب في البيانات المحلية مع بيئة تسجيل دخول أخرى، ولا يمكن حاليًا مسح بياناته بشكل منفصل.',
			'account.loginHistoryOwnershipUnavailable' => 'يحتوي هذا الجهاز على بيانات مشتركة قديمة لا يمكن تحديد الحساب الذي تخصه. لم تُمسح أي بيانات. لتجنب التأثير على الحسابات الأخرى، عالج البيانات القديمة أولًا ثم أعد المحاولة.',
			'account.switchAccount' => 'تبديل الحساب',
			'agent.plazaTitle' => 'مساعدو الذكاء الاصطناعي',
			'agent.transparencyBanner' => 'جميع الأعضاء هنا مساعدو ذكاء اصطناعي، وهويتهم موضحة بوضوح. في المحادثات المشفّرة لا يوجد سوى أشخاص حقيقيين.',
			'agent.searchHint' => 'البحث عن مساعد',
			'agent.emptyTitle' => 'لا يوجد مساعدون حاليًا. عد لاحقًا.',
			'agent.searchEmpty' => 'لا يوجد مساعدون مطابقون',
			'agent.sendMessage' => 'مراسلة',
			'agent.badgeAi' => 'ذكاء اصطناعي',
			'agent.badgeOfficial' => 'رسمي',
			'agent.badgeAiA11y' => 'مساعد ذكاء اصطناعي',
			'agent.badgeOfficialA11y' => 'حساب رسمي',
			'agent.legacyBotMigrated' => 'تمت ترقية مدخل الروبوت هذا. انتقل إلى ساحة مساعدي الذكاء الاصطناعي للتحدث مع المساعد.',
			'agent.legacyBotGoPlaza' => 'الذهاب إلى ساحة المساعدين',
			'agentTask.title' => 'مهمة الذكاء الاصطناعي',
			'agentTask.working' => 'جارٍ التنفيذ',
			'agentTask.submitted' => 'مُرسَلة',
			'agentTask.progress' => 'قيد التنفيذ',
			'agentTask.completed' => 'مكتملة',
			'agentTask.failed' => 'فشل التنفيذ',
			'agentTask.cancelled' => 'ملغاة',
			'agentTask.awaitingApproval' => 'بانتظار الموافقة',
			'agentTask.approve' => 'موافقة',
			'agentTask.reject' => 'رفض',
			'appeal.title' => 'الإجراءات والاستئناف',
			'appeal.actionsSection' => 'إجراءات ضدّي',
			'appeal.actionsEmpty' => 'لا توجد إجراءات',
			'appeal.appealsSection' => 'استئنافاتي',
			'appeal.appealsEmpty' => 'لا توجد استئنافات',
			'appeal.dialogTitle' => 'تقديم استئناف',
			'appeal.reasonPlaceholder' => 'اذكر السبب (مطلوب)',
			'appeal.submit' => 'إرسال',
			'appeal.submitFailed' => 'فشل الإرسال',
			'appeal.appealedTag' => 'مستأنف',
			'appeal.appealableTag' => 'قابل للاستئناف',
			'appeal.actionWarning' => 'تحذير',
			'appeal.actionGroupMute' => 'كتم في المجموعة',
			'appeal.actionGroupKick' => 'طرد من المجموعة',
			'appeal.actionReject' => 'رفض المحتوى',
			'appeal.actionAccountRestrict' => 'تقييد الحساب',
			'appeal.actionContentRemoval' => 'إزالة المحتوى',
			'appeal.statusPending' => 'قيد المراجعة',
			'appeal.statusAccepted' => 'تم الإلغاء',
			'appeal.statusRejected' => 'تم التأكيد',
			'appeal.allClearTitle' => 'كل شيء على ما يرام',
			'appeal.allClearSubtitle' => 'لا توجد إجراءات ضدك، ولا حاجة لتقديم اعتراض.',
			'attachmentManager.allChannels' => 'جميع القنوات',
			'attachmentManager.allGroups' => 'جميع المجموعات',
			'attachmentManager.allPeople' => 'جميع الرافعين',
			'attachmentManager.cacheAction' => 'مسح الذاكرة المؤقتة',
			'attachmentManager.cacheConfirmBody' => 'سيتم مسح التخزين المؤقت للتنزيلات والمعاينات. لن تُحذف سجلّات المحادثات أو مفاتيح التشفير أو مرفقات المؤسسة في السحابة. ستحتاج بعض المحتويات إلى التنزيل مرة أخرى عند عرضها لاحقًا.',
			'attachmentManager.cacheConfirmTitle' => 'مسح الذاكرة المؤقتة؟',
			'attachmentManager.cacheFailed' => 'فشل مسح الذاكرة المؤقتة. حاول مجددًا لاحقًا',
			'attachmentManager.centerHint' => 'يبحث في مرفقات المجموعات والقنوات وسجلّات اللقاءات المباشرة في مساحة العمل الحالية التي يُسمح لك بعرضها.',
			'attachmentManager.clearFilters' => 'مسح عوامل التصفية',
			'attachmentManager.clearFiltersAction' => 'مسح عوامل التصفية',
			'attachmentManager.dateRange' => 'النطاق الزمني',
			'attachmentManager.emptyHint' => 'جرّب تغيير الكلمات المفتاحية أو شروط التصفية',
			'attachmentManager.emptyLocal' => 'لا توجد مرفقات يمكن عرضها على هذا الجهاز',
			'attachmentManager.emptySearch' => 'لم يتم العثور على مرفقات مطابقة',
			'attachmentManager.enterpriseBoundary' => 'المرفقات الموسومة بـ«استبقاء المؤسسة» تحتفظ بها سحابة المؤسسة ولا تُحذف عند مسح ذاكرة الجهاز أو سجل المحادثات؛ وتظل صلاحية العرض وفق صلاحيات المجموعة أو القناة أو سجل اللقاء المباشر المصدر.',
			'attachmentManager.enterpriseHint' => 'اختر مجموعة في مساحة العمل الحالية لعرض ملفات السحابة.',
			'attachmentManager.enterpriseRetained' => 'استبقاء المؤسسة',
			'attachmentManager.enterpriseTitle' => 'مرفقات المؤسسة',
			'attachmentManager.enterpriseUnmanaged' => 'غير مشمول بالاستبقاء',
			'attachmentManager.governanceAction' => 'حوكمة المرفقات',
			'attachmentManager.governanceExtendAction' => 'تمديد الاستبقاء',
			'attachmentManager.governanceExtendUntil' => 'تمديد الاستبقاء حتى',
			'attachmentManager.governanceHoldAction' => 'تعيين حجز قانوني',
			'attachmentManager.governanceHoldReason' => 'سبب الحجز (200 حرفًا كحد أقصى)',
			'attachmentManager.governancePhysicalPending' => 'اعتماد التنظيف لا يعني أن الملف حُذف فعلًا؛ والتقدم الفعلي تُظهره حالة التنظيف.',
			'attachmentManager.governancePurgeAction' => 'اعتماد التنظيف',
			'attachmentManager.governancePurgeApproved' => 'تم اعتماد التنظيف',
			'attachmentManager.governancePurgeConfirm' => 'اعتماد تنظيف هذا المرفق؟ لا يمكن التراجع عن حالة الحوكمة بعد الاعتماد؛ ولن يبدأ التنظيف إلا بعد استيفاء جميع شروط حماية المراجع والرفع والمعالجة.',
			'attachmentManager.governanceRefreshConflict' => 'تغيّر إصدار السجل. حدّث وتحقق ثم أعد الإرسال.',
			'attachmentManager.governanceReleaseHoldAction' => 'رفع الحجز القانوني',
			'attachmentManager.groupSource' => 'مرفقات المجموعات',
			'attachmentManager.loadFailed' => 'فشل تحميل المرفقات. أعد المحاولة',
			'attachmentManager.loadMore' => 'تحميل المزيد',
			'attachmentManager.localOnly' => 'فهرس الرسائل على الجهاز',
			'attachmentManager.moreFailed' => 'تعذّر تحميل المزيد. حاول مجددًا لاحقًا.',
			'attachmentManager.openSource' => 'عرض الرسالة المصدر',
			'attachmentManager.organizationCenterHint' => 'يبحث في مرفقات المؤسسة التي يُسمح لك بعرضها، بما فيها سجلّات اللقاءات المباشرة غير المصنّفة في مساحة عمل.',
			'attachmentManager.personSearch' => 'اسم الرافع أو حسابه أو رقمه',
			'attachmentManager.personalBoundary' => 'الظهور على هذا الجهاز لا يعني وجود نسخة سحابية. مسح الذاكرة المؤقتة يحتفظ بفهرس الرسائل؛ وبعد حذف سجل المحادثات لا يُستعاد شيء تلقائيًا. المحتوى المشفّر يظل يتطلب مفاتيح متاحة.',
			'attachmentManager.personalHint' => 'يبحث في المرفقات وفق سجل المحادثات على الجهاز. انقر على ملف للعودة إلى الرسالة المصدر.',
			'attachmentManager.personalTitle' => 'مرفقات الجهاز',
			'attachmentManager.resultCount' => ({required Object count}) => 'إجمالي المرفقات ${count}',
			'attachmentManager.retryAction' => 'إعادة المحاولة',
			'attachmentManager.searchGroupsHint' => 'البحث عن مجموعات',
			'attachmentManager.searchHint' => 'البحث باسم المرفق',
			'attachmentManager.selectChannelTitle' => 'اختيار قناة',
			'attachmentManager.selectGroupTitle' => 'اختيار مجموعة',
			'attachmentManager.sourceAll' => 'جميع المصادر',
			'attachmentManager.sourceChannels' => 'القنوات',
			'attachmentManager.sourceGroups' => 'المجموعات',
			'attachmentManager.sourceTalkRecords' => 'سجلّات اللقاءات المباشرة',
			'attachmentManager.storageHint' => 'تُدار هنا مساحة الجهاز؛ وللبحث عن المرفقات وعرضها استخدم مرفقات الجهاز.',
			'attachmentManager.talkRecordSourceHint' => 'اعرض سجلّات اللقاءات المباشرة؛ ويظل التشغيل والتصدير وفق صلاحيات السجل.',
			'attachmentManager.title' => 'المرفقات',
			'attachmentManager.unavailableSource' => 'لم تعد المحادثة المصدر موجودة، فلا يمكن فتح المرفق بأمان',
			'billing.title' => 'الاشتراكات',
			'billing.planPeriodMonthly' => 'شهري',
			'billing.planPeriodYearly' => 'سنوي',
			'billing.subscribe' => 'اشترك الآن',
			'billing.currentPlan' => 'الخطة الحالية',
			'billing.noPlans' => 'لا توجد خطط متاحة بعد. قريبًا',
			'billing.loadFailed' => 'فشل التحميل. اسحب للأسفل للمحاولة مجددًا',
			'billing.retry' => 'إعادة المحاولة',
			'billing.paySuccess' => 'تم الاشتراك بنجاح',
			'billing.payFailed' => 'فشل الدفع',
			'billing.payCancelled' => 'تم إلغاء الدفع',
			'billing.payMethodTitle' => 'اختر طريقة الدفع',
			'billing.payMethodMock' => 'دفع تجريبي (للتطوير فقط)',
			'billing.payMethodAlipay' => 'Alipay',
			'billing.payMethodWechat' => 'WeChat Pay',
			'billing.payMethodComingSoon' => 'طريقة الدفع هذه قريبًا',
			'billing.quotaUnlimited' => 'غير محدود',
			'channel.composeLeaveImagesLost' => 'لن يتم حفظ الصور المحددة. هل تريد المغادرة؟',
			'channel.title' => 'القنوات',
			'channel.loading' => 'جاري التحميل...',
			'channel.subscribed' => 'مشترك',
			'channel.managed' => 'مُدار',
			'channel.writeArticle' => 'كتابة منشور',
			'channel.discover' => 'استكشف',
			'channel.create' => 'إنشاء قناة',
			'channel.creationRecoveryUnavailable' => 'نتيجة الإنشاء غير معروفة، يرجى المحاولة لاحقاً',
			'channel.searchHint' => 'البحث بالاسم أو المعرف',
			'channel.noResults' => 'لم يتم العثور على قنوات',
			'channel.noRecommendedChannels' => 'لا توجد قنوات موصى بها تحقق مرة أخرى لاحقاً',
			'channel.noSubscribedChannels' => 'لا توجد اشتراكات اكتشف المزيد من القنوات',
			'channel.noManagedChannels' => 'لا توجد قنوات مُدارة أنشئ قناة للبدء',
			'channel.subscribers' => 'مشتركين',
			'channel.subscribe' => 'اشتراك',
			'channel.subscribeSuccess' => 'تم الاشتراك بنجاح',
			'channel.subscribeFailed' => 'فشل الاشتراك',
			'channel.unsubscribe' => 'إلغاء الاشتراك',
			'channel.unsubscribeConfirm' => 'إلغاء الاشتراك',
			'channel.unsubscribeConfirmDesc' => 'هل تريد إلغاء الاشتراك؟ لن تستلم الرسائل.',
			'channel.share' => 'مشاركة',
			'channel.shareNotImplemented' => 'ميزة المشاركة قريباً',
			'channel.nameLabel' => 'اسم القناة',
			'channel.nameHint' => 'أدخل اسم القناة',
			'channel.nameRequired' => 'اسم القناة مطلوب',
			'channel.nameTooLong' => 'لا يمكن أن يتجاوز 50 حرفاً',
			'channel.descriptionLabel' => 'الوصف',
			'channel.descriptionHint' => 'وصف قناتك (اختياري)',
			'channel.customIdLabel' => 'معرف مخصص (اختياري)',
			'channel.customIdHint' => 'مثال: my_channel',
			'channel.customIdHelper' => 'يتيح البحث بالمعرف',
			'channel.customIdInvalid' => 'فقط أحرف وأرقام وشرطات سفلية',
			'channel.customIdLength' => 'يجب أن يكون 4-30 حرفاً',
			'channel.typePublic' => 'عام',
			'channel.typePrivate' => 'خاص',
			'channel.typePublicDesc' => 'يمكن لأي شخص العثور والاشتراك',
			'channel.typePrivateDesc' => 'متاح فقط عبر رابط الدعوة',
			'channel.createTips' => 'بعد الإنشاء يمكنك إرسال رسائل للمشتركين. فقط المسؤولون يمكنهم النشر.',
			'channel.today' => 'اليوم',
			'channel.yesterday' => 'أمس',
			'channel.daysAgo' => 'أيام مضت',
			'channel.messages' => 'الرسائل',
			'channel.views' => 'المشاهدات',
			'channel.editChannel' => 'تعديل القناة',
			'channel.editChannelNotImplemented' => 'تعديل القناة قريباً',
			'channel.manageAdmins' => 'إدارة المشرفين',
			'channel.manageAdminsNotImplemented' => 'إدارة المشرفين قريباً',
			'channel.manageSubscribers' => 'إدارة المشتركين',
			'channel.manageSubscribersNotImplemented' => 'إدارة المشتركين قريباً',
			'channel.deleteChannel' => 'حذف القناة',
			'channel.deleteChannelConfirm' => 'هل أنت متأكد أنك تريد حذف هذه القناة؟ لا يمكن التراجع عن هذا.',
			'channel.deleteChannelNotImplemented' => 'حذف القناة قريباً',
			'channel.channelDeleted' => 'تم حذف القناة',
			'channel.deleteChannelFailed' => 'فشل حذف القناة',
			'channel.writeMessage' => 'اكتب رسالة...',
			'channel.publishFailed' => 'فشل النشر',
			'channel.pinMessage' => 'تثبيت الرسالة',
			'channel.unpinMessage' => 'إلغاء التثبيت',
			'channel.pinMessageNotImplemented' => 'ميزة التثبيت قريباً',
			'channel.unpinMessageNotImplemented' => 'ميزة إلغاء التثبيت قريباً',
			'channel.messagePinned' => 'تم تثبيت الرسالة',
			'channel.messageUnpinned' => 'تم إلغاء التثبيت',
			'channel.deleteMessage' => 'حذف الرسالة',
			'channel.deleteMessageConfirm' => 'هل أنت متأكد أنك تريد حذف هذه الرسالة؟',
			'channel.messageDeleted' => 'تم حذف الرسالة',
			'channel.addAdmin' => 'إضافة مسؤول',
			'channel.addAdminSuccess' => 'تمت إضافة المسؤول بنجاح',
			'channel.addAdminFailed' => 'فشل إضافة المسؤول',
			'channel.removeAdmin' => 'إزالة المسؤول',
			'channel.removeAdminConfirm' => 'هل أنت متأكد أنك تريد إزالة هذا المسؤول؟',
			'channel.removeAdminSuccess' => 'تمت إزالة المسؤول',
			'channel.removeAdminFailed' => 'فشل إزالة المسؤول',
			'channel.changeRole' => 'تغيير الدور',
			'channel.updateRoleSuccess' => 'تم تحديث الدور بنجاح',
			'channel.updateRoleFailed' => 'فشل تحديث الدور',
			'channel.selectFromContacts' => 'اختيار من جهات الاتصال',
			'channel.searchContactsHint' => 'ابحث بالاسم أو الحساب',
			'channel.noContactsToAdd' => 'جميع الأصدقاء مشرفون بالفعل',
			'channel.selectRole' => 'اختيار الدور',
			'channel.noAdmins' => 'لا يوجد مسؤولين',
			'channel.roleCreator' => 'المنشئ',
			'channel.roleAdmin' => 'مسؤول',
			'channel.roleAdminDesc' => 'يدير القناة',
			'channel.roleEditor' => 'محرر',
			'channel.roleEditorDesc' => 'ينشر الرسائل',
			'channel.searchSubscribers' => 'البحث عن المشتركين',
			'channel.subscriberSearchHint' => 'البحث بالاسم أو المعرف',
			'channel.noSearchResults' => 'لم يتم العثور على مشتركين مطابقين',
			'channel.noSubscribers' => 'لا يوجد مشتركين',
			'channel.removeSubscriber' => 'إزالة المشترك',
			'channel.removeSubscriberConfirm' => 'هل أنت متأكد أنك تريد إزالة هذا المشترك؟',
			'channel.removeSubscriberSuccess' => 'تمت إزالة المشترك',
			'channel.removeSubscriberFailed' => 'فشل إزالة المشترك',
			'channel.subscribedAt' => 'مشترك منذ',
			'channel.viewProfile' => 'عرض الملف الشخصي',
			'channel.inviteFromContacts' => 'دعوة صديق',
			'channel.inviteSearchHint' => 'ابحث بالاسم أو الحساب',
			'channel.noContactsToInvite' => 'جميع الأصدقاء مدعوون أو مشتركون بالفعل',
			'channel.inviteSuccess' => 'تم إرسال الدعوة',
			'channel.inviteFailed' => 'تعذّر إرسال الدعوة',
			'channel.updateSuccess' => 'تم تحديث القناة بنجاح',
			'channel.updateFailed' => 'فشل تحديث القناة',
			'channel.typeCannotChange' => 'لا يمكن تغييره بعد الإنشاء',
			'channel.stats' => 'الإحصائيات',
			'channel.shareToChat' => 'إرسال إلى صديق',
			'channel.qrcode' => 'رمز QR للقناة',
			'channel.qrcodeTips' => ({required Object days, required Object date}) => 'رمز QR صالح لمدة ${days} أيام (حتى ${date})',
			'channel.defaultName' => 'قناة بدون اسم',
			'channel.noMessagesManaged' => 'لم يُنشر أي محتوى في القناة بعد',
			'channel.noMessagesManagedDesc' => 'بصفتك مالك القناة، يمكنك نشر أول محتوى باستخدام الزر أدناه',
			'channel.noMessagesVisitor' => 'اشترك لعرض محتوى القناة',
			'channel.noMessagesVisitorDesc' => 'سيظهر محتوى القناة بعد الاشتراك',
			'channel.noMessagesSubscribed' => 'لم تنشر القناة أي محتوى بعد',
			'channel.noMessagesSubscribedDesc' => 'تم الاشتراك بنجاح! يرجى انتظار منشورات جديدة من الكاتب',
			'channel.continueEditing' => 'متابعة التعديل',
			'channel.publishFirstContent' => 'نشر أول محتوى',
			'channel.noSubscribersDesc' => 'لا يوجد مشتركون بعد، شارك القناة مع أصدقائك',
			'channel.emoji' => 'رموز تعبيرية',
			'channel.justNow' => 'الآن',
			'channel.minutesAgo' => 'دقائق مضت',
			'channel.hoursAgo' => 'ساعات مضت',
			'channel.weeksAgo' => 'أسابيع مضت',
			'channel.visibilityLabel' => 'الرؤية',
			'channel.accessTypeLabel' => 'التسعير',
			'channel.accessTypeFree' => 'مجاني',
			'channel.accessTypePaid' => 'مدفوع',
			'channel.typePublicPaidDesc' => 'يمكن لأي شخص اكتشاف القناة والاشتراك بعد الشراء',
			'channel.typePrivatePaidDesc' => 'يمكن للمستخدمين المدعوين فقط الدخول في عملية الشراء والاشتراك بعد الدفع',
			'channel.addImage' => 'إضافة صورة',
			'channel.allCategories' => 'الكل',
			'channel.articleBodyHint' => 'اكتب شيئاً… يدعم الخط الغامق والمائل والعناوين والقوائم وغيرها من التنسيقات',
			'channel.cancelOrder' => 'إلغاء الطلب',
			'channel.cancelOrderConfirmTitle' => 'تأكيد إلغاء الطلب',
			'channel.cancelOrderConfirmMessage' => 'هل أنت متأكد من إلغاء هذا الطلب في انتظار الدفع؟ بعد الإلغاء لن تتمكن من متابعة الدفع.',
			'channel.cancelOrderSuccess' => 'تم إلغاء الطلب',
			'channel.channelNotFound' => 'القناة غير موجودة',
			'channel.comment' => 'تعليق',
			'channel.commentFailed' => 'فشل التعليق',
			'channel.commentDeleteNoPermission' => 'لا تملك صلاحية حذف هذا التعليق',
			'channel.deleteComment' => 'حذف التعليق',
			'channel.deleteCommentConfirm' => 'هل أنت متأكد من حذف هذا التعليق؟',
			'channel.noComments' => 'لا توجد تعليقات',
			'channel.writeComment' => 'اكتب تعليقاً...',
			'channel.reply' => 'رد',
			'channel.replyTo' => 'رداً على',
			'channel.like' => 'إعجاب',
			'channel.coverLabel' => 'الغلاف',
			'channel.coverSet' => 'تم التعيين كغلاف',
			'channel.linkTextPlaceholder' => 'نص الرابط',
			'channel.formatBold' => 'غامق',
			'channel.formatItalic' => 'مائل',
			'channel.formatHeading' => 'عنوان',
			'channel.formatList' => 'قائمة',
			'channel.formatQuote' => 'اقتباس',
			'channel.formatLink' => 'رابط',
			'channel.formatStrikethrough' => 'يتوسطه خط',
			'channel.preview' => 'معاينة',
			'channel.publish' => 'نشر',
			'channel.readFull' => 'قراءة النص الكامل',
			'channel.sortNewest' => 'الأحدث',
			'channel.sortPopular' => 'الأكثر رواجاً',
			'channel.titleOptional' => 'العنوان (اختياري)',
			'channel.myOrders' => 'طلباتي',
			'channel.noOrders' => 'لا توجد سجلات طلبات',
			'channel.orderDetail' => 'تفاصيل الطلب',
			'channel.orderNo' => 'رقم الطلب',
			'channel.orderAmount' => 'المبلغ',
			'channel.orderChannel' => 'القناة',
			'channel.orderStatusLabel' => 'الحالة',
			'channel.orderStatusPending' => 'في انتظار الدفع',
			'channel.orderStatusPaid' => 'مدفوع',
			'channel.orderStatusCancelled' => 'ملغى',
			'channel.orderStatusExpired' => 'منتهٍ',
			'channel.paywallUnavailable' => 'الميزات المدفوعة غير متاحة',
			'channel.paywallUnavailableHint' => 'المحتوى المدفوع لهذه القناة غير متاح بعد. عد لاحقًا.',
			'channel.orderStatusRefunded' => 'مسترد',
			'channel.orderStatusRefunding' => 'قيد الاسترداد',
			'channel.orderCreatedAt' => 'وقت الطلب',
			'channel.orderPaidAt' => 'وقت الدفع',
			'channel.orderPaymentMethod' => 'طريقة الدفع',
			'channel.orderSubscriptionPeriod' => 'مدة الاشتراك',
			'channel.orderValidUntil' => 'صالح حتى',
			'channel.orderContinuePay' => 'متابعة الدفع',
			'channel.payAlipay' => 'Alipay',
			'channel.payWechat' => 'WeChat Pay',
			'channel.payWallet' => 'رصيد المحفظة',
			'channel.refundApply' => 'طلب استرداد',
			'channel.refundConfirmTitle' => 'تأكيد الاسترداد',
			'channel.refundConfirmMessage' => 'هل أنت متأكد من طلب استرداد المبلغ لهذا الطلب؟ سيؤدي الاسترداد إلى إلغاء الاشتراك.',
			'channel.refundSuccess' => 'تم إرسال طلب الاسترداد',
			'channel.info' => 'معلومات القناة',
			'channel.settings' => 'إعدادات القناة',
			'channel.inviteAdmins' => 'دعوة المشرفين',
			'channel.shareToMyStatus' => 'مشاركة في حالتي',
			'channel.creator' => 'المنشئ',
			'channel.admin' => 'مشرف',
			'channel.editor' => 'محرر',
			'channel.privacyTitle' => 'القنوات العامة والخصوصية',
			'channel.privacyDesc' => 'يمكن لأي شخص العثور على هذه القناة ومتابعتها. رقم هويتك مخفي تمامًا عن المشتركين الآخرين ومشرفي القناة.',
			'channel.aboutThisChannel' => 'حول هذه القناة',
			'channel.changePhoto' => 'تغيير الصورة',
			'channel.addPhoto' => 'إضافة صورة',
			'channel.addDescription' => 'إضافة وصف',
			'channel.channelCreated' => ({required Object name}) => 'تم إنشاء القناة "${name}"',
			'channel.startGrowing' => ({required Object name}) => 'نمِّ القناة "${name}"',
			'channel.shareInviteText' => ({required Object name, required Object url}) => 'تابعوا قناتي "${name}" على ${url}',
			'channel.discussion' => 'المناقشة',
			'channel.joinDiscussion' => 'الانضمام إلى المناقشة',
			'channel.discussionIneligible' => 'اشترك في هذه القناة للانضمام إلى مجموعة النقاش الخاصة بها',
			'channel.essence' => 'المنشورات المميزة',
			'channel.allPosts' => 'كل المنشورات',
			'channel.editPostTags' => 'تعديل الوسوم',
			'channel.linkTitle' => 'رابط القناة',
			'channel.copyLink' => 'نسخ الرابط',
			'channel.shareLink' => 'مشاركة الرابط',
			'channel.linkAccessHint' => 'يفتح الرابط القناة، لكن الوصول والاشتراك يظلان خاضعين لأذونات القناة. قنوات المؤسسة متاحة للأعضاء المصرح لهم فقط.',
			'channel.personalChannelLabel' => 'قناة شخصية',
			'channel.enterpriseChannelLabel' => 'قناة داخلية للمؤسسة',
			'channel.subscribePending' => 'تم الاشتراك، جارٍ التحديث',
			'channel.subscribeRefresh' => 'تحديث الاشتراك',
			'channel.unseenUpdatesBanner' => ({required Object count}) => '${count} تحديثات جديدة',
			'channel.editLeaveUnsaved' => 'لم يتم حفظ التغييرات. هل تريد تجاهلها والمغادرة؟',
			'channel.avatarNotUploaded' => 'لم يتم رفع الصورة الشخصية. أعد المحاولة أو استعد الصورة قبل الحفظ.',
			'channel.restoreAvatar' => 'استعادة الصورة الشخصية',
			'chat.bankCard' => 'بطاقة بنكية',
			'chat.receivePayment' => 'استلام ودفع',
			'chat.alreadyMember' => 'عضو بالفعل',
			'chat.awaitingReply' => 'في انتظار الرد',
			'chat.businessCard' => 'بطاقة عمل',
			'chat.busyTryAgainLater' => 'الطرف الآخر مشغول، يرجى المحاولة مرة أخرى لاحقاً',
			'chat.later' => 'لاحقاً',
			'chat.peerIsTyping' => ({required Object name}) => '${name} يكتب...',
			'chat.chatHoldDownTalk' => 'اضغط مطولاً للتحدث',
			'chat.chatMessage' => 'رسالة الدردشة',
			'chat.chatSettingMute' => 'كتم الإشعارات',
			'chat.chatSettingMuted' => 'تم تمكين الكتم',
			'chat.chatSettingUnmuted' => 'تم تعطيل الكتم',
			'chat.chatStatusSending' => 'جارٍ الإرسال',
			'chat.chatStatusSent' => 'تم الإرسال',
			'chat.chatStatusDelivered' => 'تم التسليم',
			'chat.chatStatusSeen' => 'تمت القراءة',
			'chat.createGroupF2f' => 'إنشاء مجموعة وجهاً لوجه',
			'chat.displayProfile' => 'عرض ملفك الشخصي',
			'chat.file' => 'ملف',
			'chat.unknownFile' => 'ملف غير معروف',
			'chat.fileSize' => 'حجم الملف',
			'chat.forward' => 'إعادة توجيه',
			'chat.forwardTo' => 'إعادة توجيه إلى',
			'chat.forwardToFriend' => 'إعادة توجيه إلى صديق',
			'chat.forwardedToChats' => ({required Object count}) => 'تمت إعادة التوجيه إلى ${count} محادثة',
			'chat.batchForwardTargetLimit' => ({required Object max}) => 'يمكنك اختيار ${max} محادثة كحد أقصى',
			'chat.batchForwardProgress' => ({required Object completed, required Object total}) => 'جارٍ التحويل ${completed}/${total}',
			'chat.batchForwardDone' => ({required Object success, required Object failed}) => 'اكتمل التحويل: نجح ${success}، فشل ${failed}',
			'chat.batchForwardRetryFailed' => 'إعادة محاولة الفاشلة فقط',
			'chat.batchForwardLimitMessages' => ({required Object max}) => 'يمكنك تحويل ${max} رسالة كحد أقصى',
			'chat.bundleTitle' => 'سجل الدردشة',
			'chat.bundlePreview' => ({required Object count}) => '[سجل الدردشة] ${count} رسالة',
			'chat.great' => 'ممتاز جداً',
			'chat.groupFile' => 'ملفات المجموعة',
			'chat.groupFileImagePreview' => 'معاينة الصورة',
			'chat.groupFileVideoPreview' => 'معاينة الفيديو',
			'chat.groupFileAudioPreview' => 'معاينة الصوت',
			'chat.groupFileMediaPause' => 'إيقاف مؤقت',
			'chat.groupFileMediaPlay' => 'تشغيل',
			'chat.groupFileUrlMissing' => 'عنوان الملف مفقود، لا يمكن الفتح',
			'chat.groupFileUrlInvalid' => 'عنوان الملف غير صالح',
			'chat.groupFilePreview' => 'معاينة الملف',
			'chat.groupFileUnnamed' => 'ملف بدون اسم',
			_ => null,
		} ?? switch (path) {
			'chat.groupFileCategoryEmpty' => ({required Object category}) => 'لا توجد ملفات في ${category}',
			'chat.groupFileEmpty' => 'لا توجد ملفات للمجموعة',
			'chat.groupFileCategoryDoc' => 'مستندات',
			'chat.groupFileCategoryImage' => 'صور',
			'chat.groupFileCategoryVideo' => 'فيديو',
			'chat.groupFileCategoryAudio' => 'صوت',
			'chat.groupFileCategoryOther' => 'أخرى',
			'chat.groupChat' => 'دردشة جماعية',
			'chat.image' => 'صورة',
			'chat.imageMessage' => '[صورة]',
			'chat.initiateChat' => 'بدء مجموعة',
			'chat.exportMyData' => 'تصدير بياناتي',
			'chat.exportDataDesc' => 'تصدير بياناتك الشخصية وجهات الاتصال وسجل المحادثات',
			'chat.customMessage' => 'رسالة مخصصة',
			'chat.card' => 'بطاقة عمل',
			'chat.messageWasWithdrawn' => 'تم سحب رسالة',
			'chat.messageWasWithdrawnWithTitle' => ({required Object param}) => '${param} سحب رسالة',
			'chat.offline' => 'غير متصل',
			'chat.online' => 'متصل',
			'chat.paramAlreadyExist' => ({required Object param}) => '${param} موجود بالفعل',
			'chat.pin' => 'تثبيت',
			'chat.pinned' => 'تم التثبيت',
			'chat.rating' => 'تقييم',
			'chat.readAgreeParam' => ({required Object param}) => 'لقد قرأت ووافقت على ${param}',
			'chat.remindMeLater' => 'ذكرني لاحقاً',
			'chat.quickReplyManage' => 'إدارة الردود السريعة',
			'chat.quickReplyEmpty' => 'لا توجد ردود سريعة. اضغط زر الإضافة',
			'chat.quickReplyDuplicate' => 'المحتوى موجود مسبقاً',
			'chat.quickReplyMaxReached' => ({required Object max}) => 'الحد الأقصى ${max}',
			'chat.quickReplyHint' => 'أدخل المحتوى...',
			'chat.muteMember' => 'كتم العضو',
			'chat.unmuteMember' => 'إلغاء الكتم',
			'chat.muted' => 'مكتوم',
			'chat.mutedFor' => ({required Object label}) => 'كتم ${label}',
			'chat.muteUnitMinutes' => ({required Object count}) => '${count} دقيقة',
			'chat.muteUnitHours' => ({required Object count}) => '${count} ساعة',
			'chat.muteUnitDays' => ({required Object count}) => '${count} يوماً',
			'chat.youAreMuted' => 'تم كتمك',
			'chat.youAreMutedWithTime' => ({required Object minutes}) => 'تم كتمك، المتبقي ${minutes} دقيقة',
			'chat.repliedAt' => 'رد في',
			'chat.reply' => 'رد',
			'chat.resendCode' => 'إعادة إرسال رمز التحقق',
			'chat.revoke' => 'سحب',
			'chat.scanQrCodeBusinessCard' => 'مسح بطاقة عمل رمز QR',
			'chat.scanQrEntry' => 'مسح رمز QR',
			'chat.privateChat' => 'محادثة خاصة',
			'chat.sendFriendRequest' => 'إرسال طلب إضافة صديق',
			'chat.sendMsgRejected' => 'تم إرسال الرسالة، ولكن تم رفضها من قبل الطرف الآخر.',
			'chat.sendMessage' => 'إرسال رسالة',
			'chat.sendTo' => 'إرسال إلى',
			'chat.send' => _root.common.buttonSend,
			'chat.sending' => 'جارٍ الإرسال...',
			'chat.socialProfile' => 'الملف الاجتماعي',
			'chat.sureOpenTheFile' => 'هل أنت متأكد من فتح الملف؟',
			'chat.titleMessage' => 'الرسائل',
			'chat.unpin' => 'إلغاء التثبيت',
			'chat.userData' => 'بيانات المستخدم',
			'chat.video' => 'فيديو',
			'chat.videoMessage' => '[فيديو]',
			'chat.viewAttachments' => 'تصفح المرفقات',
			'chat.viewLargeImage' => 'عرض بالحجم الكامل',
			'chat.voice' => 'صوت',
			'chat.voiceMessage' => 'رسالة صوتية',
			'chat.youWithdrewAMessage' => 'قمت بسحب رسالة',
			'chat.formatCheck' => 'فحص التنسيق',
			'chat.featureRequest' => 'طلب ميزة',
			'chat.chatResend' => 'إعادة الإرسال',
			'chat.profileExportProfile' => 'تصدير الملف الشخصي',
			'chat.momentsSend' => 'إرسال',
			'chat.loginExpiredMessage' => 'انتهت صلاحية تسجيل الدخول، يرجى تسجيل الدخول مرة أخرى',
			'chat.customImage' => 'صورة مخصصة',
			'chat.burnAfterReading' => 'الحرق بعد القراءة',
			'chat.goodReadability' => 'قابلية قراءة جيدة',
			'chat.profileCompleteness' => 'اكتمال الملف الشخصي',
			'chat.tagStatistics' => 'إحصائيات العلامات',
			'chat.unsupportedMessageType' => 'نوع رسالة غير مدعوم',
			'chat.passwordMismatch' => 'كلمتا المرور غير متطابقتين',
			'chat.pleaseTryAgainLater' => 'يرجى المحاولة مرة أخرى لاحقاً',
			'chat.historyUnavailable' => 'رسائل السجل غير متاحة مؤقتاً',
			'chat.historyUnavailableHint' => 'أرشيف السجل على الخادم معطّل أو غير متاح. اضغط على إعادة المحاولة لإعادة المزامنة',
			'chat.momentsRecordVideo' => 'تسجيل فيديو',
			'chat.momentsVisibilityPrivate' => 'أنا فقط',
			'chat.momentsMediaTooManyImages' => 'يمكنك اختيار 9 صور كحد أقصى',
			'chat.momentsMediaTooManyVideos' => 'يمكنك اختيار فيديو واحد فقط',
			'chat.momentsMediaMixedImageAndVideo' => 'لا يمكن نشر الصور والفيديو معاً',
			'chat.momentsReplyPrefix' => 'رد @',
			'chat.momentsReplySeparator' => ': ',
			'chat.momentsReplyingTo' => 'رد على @{name}',
			'chat.sendNewMessage' => 'إرسال رسالة جديدة',
			'chat.markRead' => 'تعليم كمقروء',
			'chat.markUnread' => 'تعليم كغير مقروء',
			'chat.manualPendingBadge' => 'بانتظار المعالجة',
			'chat.cancelManualPending' => 'إلغاء بانتظار المعالجة',
			'chat.manualPendingOff' => 'ليس بانتظار المعالجة',
			'chat.manualPendingConflict' => ({required Object param}) => 'الحالة الحالية للخادم: ${param}',
			'chat.pleaseEnterSignature' => 'أدخل توقيعك الشخصي',
			'chat.exportProfile' => 'تصدير الملف الشخصي',
			'chat.setSignature' => 'تعيين التوقيع الشخصي',
			'chat.setAvatar' => 'تعيين الصورة الرمزية',
			'chat.fastForward' => ({required Object seconds}) => 'تقديم سريع ${seconds} ثانية',
			'chat.messageId' => 'معرف الرسالة',
			'chat.chatType' => 'نوع الدردشة',
			'chat.deletingMessage' => 'جارٍ حذف الرسالة...',
			'chat.deletingLocalMessage' => 'جارٍ حذف الرسائل المحلية...',
			'chat.quickReplyReceived' => 'تم الاستلام',
			'chat.quickReplyThanks' => 'شكراً',
			'chat.quickReplyWait' => 'انتظر قليلاً',
			'chat.groupCategoryGroupCount' => ({required Object count}) => '${count} مجموعة',
			'chat.groupAlbumCreateTitle' => 'إنشاء ألبوم مجموعة',
			'chat.groupAlbumCreated' => 'تم إنشاء الألبوم',
			'chat.profileCompleted' => 'اكتمل الملف الشخصي!',
			'chat.profileProgress' => ({required Object percent}) => '${percent}% مكتمل',
			'chat.createdAtLabel' => ({required Object time}) => 'أنشئ في: ${time}',
			'chat.expiredAtLabel' => ({required Object time}) => 'ينتهي في: ${time}',
			'chat.myReceivedTab' => 'المستلمة',
			'chat.orderStatusLabel' => ({required Object status}) => 'الحالة: ${status}',
			'chat.orderCreatedAtLabel' => ({required Object time}) => 'أنشئ في: ${time}',
			'chat.orderPaymentAtLabel' => ({required Object time}) => 'وقت الدفع: ${time}',
			'chat.orderStatusPending' => 'بانتظار الدفع',
			'chat.orderStatusPaid' => 'مدفوع',
			'chat.orderStatusRefunded' => 'تم الاسترداد',
			'chat.orderStatusExpired' => 'منتهٍ',
			'chat.defaultFileName' => 'ملف',
			'chat.fileUrlInvalid' => 'رابط الملف غير صالح',
			'chat.e2eeStatusAvailable' => 'متاح',
			'chat.e2eeGenerateNewKey' => 'إنشاء مفتاح جديد',
			'chat.e2eeGenerateNewKeyDesc' => 'إنشاء زوج مفاتيح E2EE جديد (لن يمكن فك الرسائل القديمة)',
			'chat.e2eeActivated' => 'مفعّل',
			'chat.e2eeCreatedAtLabel' => 'تاريخ الإنشاء',
			'chat.e2eeGeneratingKey' => 'جارٍ إنشاء المفتاح، انتظر...',
			'chat.e2eeNewKeyGenerated' => 'تم إنشاء زوج مفاتيح E2EE جديد!',
			'chat.webFeatureMultiDevice' => 'مزامنة الأجهزة',
			'chat.webFeatureMultiDeviceDesc' => 'بدّل بحرية بين الهاتف والكمبيوتر، وتُزامَل الرسائل لحظياً',
			'chat.webFeatureE2EE' => 'تشفير من طرف إلى طرف',
			'chat.webFeatureE2EEDesc' => 'جميع الرسائل مشفّرة من طرف إلى طرف لحماية خصوصيتك',
			'chat.webFeatureFileTransfer' => 'نقل الملفات',
			'chat.webFeatureFileTransferDesc' => 'اسحب الملف لإرساله، مع دعم صيغ متعددة',
			'chat.webQRStatusWaiting' => 'افتح ImBoy على الهاتف > الرسائل > مسح من أعلى اليمين',
			'chat.webQRStatusScanned' => 'اضغط «تأكيد الدخول» على هاتفك',
			'chat.webQRStatusVerifying' => 'جارٍ التحقق...',
			'chat.webQRStatusExpired' => 'حدّث وأعد المسح',
			'chat.e2eeErrInvalidFormat' => 'تنسيق الرسالة خاطئ، فشل التشفير',
			'chat.e2eeRecreatingKey' => 'جارٍ إعادة إنشاء المفتاح...',
			'chat.e2eeKeyRecreated' => 'تمت إعادة إنشاء المفتاح',
			'chat.e2eeRecoveryNewDeviceTitle' => 'تم رصد دخول من جهاز جديد',
			'chat.e2eeRecoveryNewDeviceBody' => 'لحماية رسائلك، تم إنشاء مفتاح تشفير جديد من طرف إلى طرف على هذا الجهاز.\nالرسائل السابقة مشفّرة بمفتاح الجهاز القديم، ولا يمكن عرضها إلا بعد استعادة المفتاح. يمكنك الاستعادة عبر "استيراد نسخة احتياطية محلية".',
			'chat.e2eeRecoveryDecryptFailedTitle' => 'تعذّر فك تشفير هذه الرسالة',
			'chat.e2eeRecoveryDecryptFailedBody' => 'هذه الرسالة مشفّرة بمفتاح جهاز آخر.\n\nإذا غيّرت الجهاز أو أعدت تثبيت التطبيق، فاستعد مفتاح التشفير لعرض الرسائل السابقة.',
			'chat.e2eeRecoveryLater' => 'لاحقاً',
			'chat.e2eeRecoveryGoRecover' => 'استعادة',
			'chat.e2eeRecoveryBannerText' => 'تم رصد رسائل سابقة مشفّرة، استعد المفتاح لعرضها. اضغط للمتابعة',
			'chat.liveRoomCreateTitle' => 'إنشاء غرفة بث مباشر',
			'chat.liveRoomCreating' => 'جارٍ الإنشاء...',
			'chat.liveRoomWatch' => 'مشاهدة البث',
			'chat.switchToVoiceInput' => 'التبديل إلى الإدخال الصوتي',
			'chat.switchToKeyboardInput' => 'التبديل إلى إدخال لوحة المفاتيح',
			'chat.extraItems' => 'إضافات',
			'chat.messageInputHint' => 'اكتب رسالة...',
			'chat.invalidMessageType' => '[رسالة غير مدعومة]',
			'chat.convertToText' => 'تحويل إلى نص',
			'chat.releaseConvertToText' => 'أفلت للتحويل إلى نص',
			'chat.voiceReleaseCancel' => 'أفلت للإلغاء',
			'chat.voiceReleaseCancelSend' => 'أفلت لإلغاء الإرسال',
			'chat.voiceSlideHint' => 'اسحب لأعلى للإلغاء / التحويل إلى نص',
			'chat.burnReadBadge' => 'يُحرق بعد القراءة',
			'chat.alipayLoginInterrupted' => 'انقطعت عملية تسجيل الدخول عبر Alipay بسبب النظام، حاول مرة أخرى',
			'chat.encryptedMessagePlaceholder' => '[رسالة مشفّرة]',
			'chat.e2eeDecryptStoreUnavailable' => 'يتعذر الوصول إلى التخزين المشفّر مؤقتاً، ولم يتم فك تشفير هذه الرسالة. يرجى إعادة تشغيل التطبيق والمحاولة مجدداً',
			'chat.invalidMessagePlaceholder' => '[رسالة غير صالحة]',
			'chat.videoCallPlaceholder' => '[مكالمة فيديو]',
			'chat.voiceCallPlaceholder' => '[مكالمة صوتية]',
			'chat.notFriendCannotSend' => 'لستما أصدقاء، لا يمكن الإرسال',
			'chat.inbox.filterDirect' => 'خاصة',
			'chat.inbox.searchHint' => 'ابحث عن الأسماء أو أحدث الرسائل',
			'chat.inbox.searchHistory' => 'البحث في سجل الرسائل',
			'chat.inbox.unreadEmpty' => 'لا توجد رسائل غير مقروءة أو معلّقة',
			'chat.inbox.emptyFilter' => 'لا توجد محادثات في هذه الفئة',
			'chat.inbox.clearFilters' => 'عرض جميع الرسائل',
			'chat.inbox.channelLoadFailed' => 'تعذّر تحميل رسائل القنوات',
			'chat.inbox.notificationSettings' => 'إعدادات الإشعارات',
			'chat.inbox.channelOnly' => 'العرض في القنوات فقط',
			'chat.inbox.channelOnlyDescription' => 'سيبقى الاشتراك والإشعارات. يمكنك إعادة العرض في الرسائل من صفحة القنوات.',
			'chat.inbox.restoreToInbox' => 'العرض في الرسائل',
			'chat.inbox.actionFailed' => 'تعذّر تنفيذ الإجراء. حاول مجددًا.',
			'chat.inbox.undo' => 'تراجع',
			'chat.inbox.openChannels' => 'فتح القنوات',
			'chat.inbox.channelEmptyDescription' => 'حدّث الاشتراكات أو أعد إظهار القنوات المخفية من صفحة القنوات.',
			'chat.multiSelect' => 'تحديد',
			'chat.multiSelectCount' => ({required Object count}) => 'تم تحديد ${count}',
			'chat.multiSelectLimit' => ({required Object count}) => 'يمكنك تحديد ${count} رسالة كحد أقصى',
			'chat.multiSelectUnavailable' => 'لا يمكن تحديد هذه الرسالة',
			'chat.multiSelectCancel' => 'إلغاء',
			'chat.multiSelectDeselectAll' => 'إلغاء التحديد الكل',
			'chat.multiSelectExport' => 'تصدير',
			'chat.multiSelectForwardEach' => 'إعادة توجيه فردي',
			'chat.multiSelectForwardBundle' => 'إعادة توجيه مجمعة',
			'chat.exportE2eeConfirmTitle' => 'تصدير المحادثة المشفرة',
			'chat.exportE2eeConfirmBody' => 'سيتجاوز المحتوى المُصدَّر البيئة المشفرة. أي شخص يحصل على الملف سيتمكن من قراءته.',
			'chat.exportConfirmOk' => 'تصدير على أي حال',
			'chat.exportConfirmCancel' => 'إلغاء',
			'chat.exportShared' => 'تمت المشاركة',
			'chat.exportFailed' => 'فشل التصدير',
			'chat.exportNothingToExport' => 'لا توجد رسائل للتصدير',
			'chat.exportPlaceholderImage' => '[صورة]',
			'chat.exportPlaceholderVoice' => '[رسالة صوتية]',
			'chat.exportPlaceholderVideo' => '[فيديو]',
			'chat.exportPlaceholderFile' => '[ملف]',
			'chat.exportPlaceholderLocation' => '[موقع]',
			'chat.exportPlaceholderExpression' => '[ملصق]',
			'chat.exportPlaceholderMessage' => '[رسالة]',
			'chat.exportLabelConversation' => 'المحادثة',
			'chat.exportLabelExportedAt' => 'وقت التصدير',
			'chat.exportLabelCount' => 'العدد',
			'chat.exportHtmlTitle' => 'سجل محادثات IMBoy',
			'chat.exportHtmlLang' => 'ar-SA',
			'chat.unknownSender' => 'مُرسل غير معروف',
			'chat.fileWithNameSize' => ({required Object name, required Object size}) => '${name} (${size})',
			'chat.voiceDurationSeconds' => ({required Object seconds}) => '${seconds} ث',
			'chat.bundleInvalidOrEmpty' => 'سجل محادثة غير صالح أو فارغ',
			'chat.bundleForwardedBy' => ({required Object name}) => 'أُعيد توجيهه بواسطة ${name}',
			'chat.retrySubmitted' => 'تم طلب إعادة الإرسال. بانتظار التأكيد.',
			'chat.retryAwaitingConfirmation' => 'لم يتم تأكيد الإرسال بعد. يُرجى عدم إعادة الإرسال.',
			'chat.chatStatusOutcomeUnknown' => 'رُفضت هذه المحاولة؛ نتيجة التسليم غير مؤكدة',
			'chat.e2eeMsgBeforeDevice' => 'أُرسلت هذه الرسالة قبل انضمام هذا الجهاز، فلا يمكن عرضها عليه',
			'chat.e2eeMsgBeforeDeviceTapHint' => 'شُفّرت هذه الرسالة دون تضمين هذا الجهاز (مثل سجلٍ قبل تغيير الجهاز) فلا يمكن فك تشفيرها هنا؛ ولا يؤثر ذلك على الرسائل الجديدة المُرسلة والمستقبَلة على هذا الجهاز',
			'common.about' => 'حول',
			'common.aboutApp' => 'حول التطبيق',
			'common.accept' => 'قبول',
			'common.acceptFriendRequest' => 'قبول طلب الصداقة',
			'common.addFriend' => 'إضافة صديق',
			'common.dataNotFound' => 'بيانات هذه الصفحة غير موجودة أو منتهية الصلاحية',
			'common.smallChange' => 'الفكّة',
			'common.addTag' => 'إضافة علامة',
			'common.addToContacts' => 'إضافة إلى جهات الاتصال',
			'common.addToDenylist' => 'إضافة إلى القائمة السوداء',
			'common.added' => 'تمت الإضافة',
			'common.addedToDenylistTips' => 'تمت الإضافة إلى القائمة السوداء، لن تتلقى رسائل من هذا المستخدم',
			'common.all' => 'الكل',
			'common.allTime' => 'جميع الأوقات',
			'common.allTypes' => 'جميع الأنواع',
			'common.allowSearchMe' => 'السماح بالبحث عني',
			'common.allowedBeSearched' => 'المستخدمون المسجلون حديثاً والسماح بالبحث عنهم',
			'common.appSizeTips' => 'يحتوي على الملفات الضرورية لتشغيل التطبيق، بما في ذلك ملفات APK ومخرجات المترجم المحسنة والمكتبات الأصلية غير المضغوطة.',
			'common.applyAddFriend' => 'طلب إضافة صديق',
			'common.awaitingVerification' => 'في انتظار التحقق',
			'common.buttonAccomplish' => 'إكمال',
			'common.buttonAdd' => 'إضافة',
			'common.buttonBack' => 'رجوع',
			'common.bindMobileAndEmailTips' => 'ربط رقم الهاتف المحمول وعنوان البريد الإلكتروني لتحسين أمان حسابك',
			'common.bindNow' => 'ربط الآن',
			'common.buttonCancel' => 'إلغاء',
			'common.buttonCreate' => 'إنشاء',
			'common.phoneInputHint' => 'أدخل رقم الهاتف',
			'common.buttonMore' => 'المزيد',
			'common.buttonRefresh' => 'تحديث',
			'common.buttonClose' => 'إغلاق',
			'common.buttonConfirm' => 'تأكيد',
			'common.buttonContinue' => 'متابعة',
			'common.buttonGotIt' => 'حسنًا',
			'common.buttonCopy' => 'نسخ',
			'common.buttonDelete' => 'حذف',
			'common.buttonLogout' => 'تسجيل الخروج',
			'common.buttonOk' => 'حسناً',
			'common.buttonRetry' => 'إعادة المحاولة',
			'common.buttonSave' => 'حفظ',
			'common.buttonSelectFromAlbum' => 'اختيار من الألبوم',
			'common.buttonSend' => 'إرسال',
			'common.buttonTakingPictures' => 'التقاط صورة',
			'common.cacheTips' => 'الذاكرة المؤقتة هي بيانات مؤقتة تُنشأ أثناء استخدام التطبيق، مسح الذاكرة المؤقتة لن يؤثر على استخدامك العادي.',
			'common.callDuration' => 'مدة المكالمة',
			'common.callEnded' => 'انتهت المكالمة',
			'common.calling' => 'جارٍ الاتصال',
			'common.returnToCall' => 'العودة إلى المكالمة الحالية',
			'common.callInProgressHint' => 'هناك مكالمة جارية بالفعل',
			'common.networkUnstable' => 'الشبكة غير مستقرة',
			'common.cancel' => _root.common.buttonCancel,
			'common.ok' => _root.common.buttonOk,
			'common.operationSuccessful' => 'تمت العملية بنجاح',
			'common.save' => _root.common.buttonSave,
			'common.reset' => 'إعادة تعيين',
			'common.clear' => 'مسح',
			'common.saveTag' => ({required Object count}) => 'حفظ العلامة (${count})',
			'common.cancelLogoutBody' => 'هذا الحساب في فترة السحب لإلغاء الحساب، إذا تم تسجيل الدخول بنجاح فسيُعتبر إنهاءً لعملية إلغاء الحساب. لمتابعة إلغاء الحساب، لا تسجل الدخول إلى IMBoy خلال 15 يوماً بعد تقديم طلب إلغاء الحساب.',
			'common.cancelLogoutTitle' => 'هل تريد إنهاء عملية إلغاء الحساب؟',
			'common.cancelled' => 'تم الإلغاء',
			'common.chatSettingBackground' => 'خلفية الدردشة',
			'common.chatSettingPinnedSuccess' => 'تم التثبيت بنجاح',
			'common.chatSettingUnpinnedSuccess' => 'تم إلغاء التثبيت',
			'common.chatSettings' => 'إعدادات الدردشة',
			'common.chatStatusFailed' => 'فشل الإرسال',
			'common.chatErrorInDenylist' => 'أنت في القائمة السوداء',
			'common.checkForUpdates' => 'التحقق من التحديثات',
			'common.clearAll' => 'مسح الكل',
			'common.clearChatRecord' => 'مسح سجل الدردشة',
			'common.complaintSuccess' => 'تم إرسال الشكوى',
			'common.complaintFailed' => 'تعذّر إرسال الشكوى، حاول لاحقاً',
			'common.confirmDeleteChatRecord' => 'هل أنت متأكد من حذف سجل الدردشة؟',
			'common.confirmRecoverSuccess' => 'تم تعديل كلمة المرور بنجاح.',
			'common.contactSetting' => 'إعدادات جهات الاتصال',
			'common.contactTags' => 'علامات جهات الاتصال',
			'common.contactInfoNotSynced' => 'جهات الاتصال غير متزامنة',
			'common.continueDownloading' => 'متابعة التنزيل',
			'common.copy' => 'نسخ',
			'common.createGroupF2fConfirmTips' => 'هؤلاء الأصدقاء سينضمون أيضاً إلى المجموعة',
			'common.createGroupF2fTips' => 'أدخل نفس الأربعة أرقام مع الأصدقاء من حولك للانضمام إلى نفس المجموعة',
			'common.delete' => _root.common.buttonDelete,
			'common.deleteCollectConfirmDesc' => 'لا يمكن التراجع عن الحذف، هل أنت متأكد من حذف هذه المفضلة؟',
			'common.deleteContact' => 'حذف جهة الاتصال',
			'common.deleteForEveryone' => 'حذف الرسالة للجميع',
			'common.deleteForMe' => 'حذف لدي',
			'common.deleteTagTips' => 'بعد حذف العلامة، لن يتم حذف جهات الاتصال الموجودة في العلامة',
			'common.deleteThisDevice' => 'حذف هذا الجهاز',
			'common.deleteThisDeviceTips' => 'بعد الحذف، ستحتاج إلى التحقق الأمني عند تسجيل الدخول التالي على هذا الجهاز.',
			'common.denylistNoteDesc' => 'المستخدمون المحظورون لا يمكنهم إرسال رسائل إليك ولا يمكنهم رؤية نشاطك. انقر على المستخدم لعرض التفاصيل.',
			'common.denylistNoteTitle' => 'شرح القائمة السوداء',
			'common.details' => 'التفاصيل',
			'common.deviceDetails' => 'تفاصيل الجهاز',
			'common.downloaded' => 'تم التنزيل',
			'common.edit' => 'تعديل',
			'common.editTag' => 'تعديل العلامة',
			'common.errorEmptyDirectory' => ({required Object param}) => '${param} فارغ',
			'common.errorFailedConnectServer' => _root.common.error,
			'common.errorHttpNotSupported' => _root.common.error,
			'common.errorInternalServer' => _root.common.error,
			'common.errorInvalid' => ({required Object param}) => '${param} غير صالح',
			'common.errorInvalidRequest' => _root.common.error,
			'common.errorLengthBetween' => ({required Object param, required Object min, required Object max}) => 'يجب أن يكون طول ${param} بين ${min} و ${max}',
			'common.errorManyRequest' => _root.common.error,
			'common.errorPassword' => 'كلمة المرور غير صحيحة',
			'common.errorRequestForbidden' => _root.common.error,
			'common.errorRequestSyntax' => _root.common.error,
			'common.errorRequired' => ({required Object param}) => '${param} مطلوب',
			'common.errorRetypePassword' => _root.common.error,
			'common.errorServerDown' => _root.common.error,
			'common.errorServerRefused' => _root.common.error,
			'common.errorUnexpected' => _root.common.error,
			'common.failedGetLatLong' => _root.common.errorNetwork,
			'common.failedGetMapTryAgain' => _root.common.errorNetwork,
			'common.failedRequestPleaseCheckNetwork' => _root.common.errorNetwork,
			'common.feedback' => 'الاقتراحات والملاحظات',
			'common.feedbackContentRequired' => 'لا يمكن أن يكون محتوى الملاحظات فارغاً',
			'common.feedbackDetails' => 'تفاصيل الاقتراحات والملاحظات',
			'common.feedbackSuccessMsg' => 'لقد تلقينا مشكلتك، وسنقوم بمعالجتها في أسرع وقت ممكن!',
			'common.followSystemTips' => 'عند التمكين، سيتم تشغيل أو إيقاف الوضع الداكن وفقاً لإعدادات النظام',
			'common.themeBrowserLocalOnly' => 'تُحفظ إعدادات المظهر في هذا المتصفح فقط، ولا تتم مزامنتها مع الأجهزة الأخرى.',
			'common.genderUpdateFailed' => 'فشل تعيين الجنس، يرجى المحاولة مرة أخرى',
			'common.groupAnnouncement' => 'إعلان المجموعة',
			'common.groupFileUploadSuccess' => 'تم رفع الملف',
			'common.groupFileUploadFailed' => 'تعذّر رفع الملف، حاول لاحقاً',
			'common.groupFileUploadRetry' => ({required Object name}) => 'إعادة محاولة رفع «${name}»',
			'common.groupFileDeleteSuccess' => 'تم حذف الملف',
			'common.groupFileDeleteFailed' => 'تعذّر الحذف، حاول لاحقاً',
			'common.groupFileUploadTooltip' => 'رفع ملف',
			'common.groupFileSearch' => 'البحث في ملفات المجموعة',
			'common.groupFileReadFailed' => 'تعذّرت قراءة الملف، أعد المحاولة',
			'common.groupFileDeleteTitle' => 'حذف ملف المجموعة',
			'common.groupFileDeleteConfirm' => ({required Object name}) => 'حذف الملف «${name}»؟',
			'common.groupFileImageLoadFailed' => 'تعذّر تحميل الصورة',
			'common.groupFileOpenFailed' => 'تعذّر فتح رابط الملف',
			'common.groupFileCategoryAll' => 'الكل',
			'common.groupFileSearchEmpty' => 'لا توجد ملفات مطابقة',
			'common.groupFileAudioLoadFailed' => 'تعذّر تحميل الصوت',
			'common.groupFileAudioLoading' => 'جارٍ تحميل الصوت...',
			'common.groupQrcodeTips' => ({required Object days, required Object date}) => 'رمز QR صالح لمدة ${days} يوماً (قبل ${date})، وسيتم تحديثه عند إعادة الدخول',
			'common.helpDocument' => 'مستند المساعدة',
			'common.incomingCall' => ({required Object param}) => 'مكالمة واردة من ${param}',
			'common.installNow' => 'التثبيت الآن',
			'common.iosAppIdUnknown' => ({required Object param}) => 'لم يتم إصدار التطبيق في AppStore أو AppID[${param}] غير موجود',
			'common.koKr' => 'الكورية (كوريا)',
			'common.languageSetting' => 'إعدادات اللغة',
			'common.lastActiveTips' => 'عندما يكون الجهاز في حالة آمنة، سيتم تمديد وقت تسجيل الدخول تلقائياً للحفاظ على استلام رسائل الأصدقاء في الوقت المناسب، وسيتم تحديث وقت النشاط الأخير في هذا الوقت.',
			'common.lastSeenJustNow' => 'تم تسجيل الدخول للتو',
			'common.lastSeenLongTimeAgo' => 'تم تسجيل الدخول منذ فترة طويلة',
			'common.lastSeenMonthsAgo' => ({required Object param}) => 'منذ ${param} شهر',
			'common.loadError' => 'فشل التحميل، يرجى المحاولة مرة أخرى',
			'common.loadMore' => 'تحميل المزيد',
			'common.loading' => 'جارٍ التحميل',
			'common.locationMessage' => 'رسالة موقع',
			'common.loginDeviceManagementTips' => 'تم تسجيل الدخول إلى حسابك على الأجهزة التالية، يمكنك حذف الأجهزة، وستحتاج إلى التحقق الأمني عند تسجيل الدخول التالي على هذه الأجهزة بعد الحذف.',
			'common.logoutFailed' => 'تعذّر تسجيل الخروج',
			'common.messageCall' => 'إرسال رسالة',
			'common.messageContent' => 'محتوى الرسالة',
			'common.messageRevoked' => 'تم سحب الرسالة',
			'common.quoteMessageNotAvailable' => 'الرسالة المشار إليها غير متاحة',
			'common.quoteMessageUnavailable' => 'قد تكون الرسالة المشار إليها منتهية الصلاحية أو خارج السجل المتاح لك. أعد المحاولة أو تحقق مع المرسل.',
			'common.quoteMessageAuthorizationUnavailable' => 'تعذر التحقق من صلاحية الوصول إلى هذه الرسالة القديمة الآن. حاول لاحقًا أو تواصل مع مسؤول المحادثة.',
			'common.quoteMessageExpired' => 'انتهت صلاحية الرسالة المشار إليها ولا يمكن استعادتها. اطلب من المرسل تأكيد محتواها.',
			'common.quoteMessageForbidden' => 'ليس لديك إذن لعرض هذه الرسالة. تواصل مع مسؤول المحادثة للتحقق من صلاحياتك.',
			'common.quoteMessageLoadFailed' => 'تعذر تحميل الرسالة. تحقق من اتصالك ثم اضغط مجددًا للمحاولة.',
			'common.quoteMessageUndecryptable' => 'لا يستطيع هذا الجهاز فك تشفير الرسالة المشار إليها. أعد المحاولة أو اطلب من المرسل إعادة إرسالها.',
			'common.microphone' => 'ميكروفون',
			'common.microphonePermissionNotObtained' => 'لم يتم الحصول على إذن الميكروفون',
			'common.moreInfo' => 'المزيد من المعلومات',
			'common.nearbyPeopleTips' => 'تبادل معلومات الاتصال مع الأشخاص القريبين واصنع أصدقاء جدد',
			'common.needContinueWorkHard' => 'بحاجة إلى الاستمرار في العمل الجاد',
			'common.networkErrorWithAction' => ({required Object param}) => 'فشل ${param}، يرجى التحقق من اتصال الشبكة',
			'common.networkException' => 'استثناء في اتصال الشبكة',
			'common.errorNetwork' => 'خطأ في الشبكة',
			'common.networkExceptionPlaseNeedNetworkToViewData' => 'حالة الشبكة غير طبيعية، تحتاج إلى تشغيل الشبكة لعرض البيانات',
			'common.newVersionDetected' => 'تم اكتشاف إصدار جديد',
			'common.newVersionDetectedWithVersion' => ({required Object param}) => 'تم اكتشاف إصدار جديد ${param}',
			'common.nextStep' => 'الخطوة التالية',
			'common.nicknameEmojiOnlyError' => 'لا يمكن أن يحتوي اللقب على رموز تعبيرية فقط',
			'common.nicknameEmptyError' => 'لا يمكن أن يكون اللقب فارغاً',
			'common.nicknameLengthError' => 'يجب أن يكون طول اللقب بين 2-24 حرفاً',
			'common.nicknameSensitiveWordError' => 'اللقب يحتوي على كلمات حساسة، يرجى إعادة الإدخال',
			'common.nicknameUpdateFailed' => 'فشل تعديل اللقب، يرجى المحاولة مرة أخرى',
			'common.nicknameWhitespaceError' => 'لا يمكن أن يحتوي اللقب على مسافات فقط',
			'common.noAvatar' => 'بدون صورة رمزية',
			'common.noBarcodeFound' => 'لم يتم العثور على الباركود!',
			'common.noContacts' => 'لا توجد جهات اتصال',
			'common.noConversationMessages' => 'لا توجد رسائل محادثة',
			'common.noData' => 'لا توجد بيانات',
			'common.noMembersInCurrentTag' => 'لا يوجد أعضاء في العلامة الحالية',
			'common.noNewFriends' => 'لا يوجد أصدقاء جدد',
			'common.noPermission' => 'لا يوجد إذن',
			'common.noReply' => 'لا يوجد رد',
			'common.noUpdateDescription' => 'لا يوجد وصف للتحديث',
			'common.notAuthorizedLatLong' => 'لم تقم بتفويض الحصول على خطوط الطول والعرض',
			'common.notLoggedIn' => 'لم تسجّل الدخول',
			'common.notBad' => 'ليس سيئاً',
			'common.notBound' => 'غير مرتبط',
			'common.notFilled' => 'غير مملوء',
			'common.notInstallAnyMapApp' => 'لم تقم بتثبيت أي تطبيق خريطة',
			'common.notReceiveCoeQ' => 'لم تستلم رمز التحقق؟',
			'common.notSet' => 'لم يتم التعيين',
			'common.notTurnedLocationService' => 'لم تقم بتشغيل خدمة الموقع',
			'common.nowNewVersion' => 'لم يتم اكتشاف إصدار جديد',
			'common.offlineNotification' => 'إشعار عدم الاتصال',
			'common.operationFailedAgainLater' => 'فشلت العملية، يرجى المحاولة مرة أخرى لاحقاً',
			'common.pauseDownloading' => 'إيقاف التنزيل مؤقتاً',
			'common.peerNoResponse' => 'لا يوجد رد من الطرف الآخر...',
			'common.permissionAcquisitionFailed' => 'فشل الحصول على الإذن',
			'common.personalCard' => 'بطاقة شخصية',
			'common.personalInformation' => 'معلومات شخصية',
			'common.pinCodeFillTips' => 'يرجى ملء جميع المربعات',
			'common.profileSettings' => 'إعدادات الملف الشخصي',
			'common.reEdit' => 'إعادة التعديل',
			'common.regionSearchHint' => 'البحث باسم المنطقة',
			'common.regionSelectedLevelHint' => ({required Object region, required Object level}) => 'المحدد: ${region} (المستوى ${level}). يمكنك الإنهاء الآن أو متابعة التحديد لمستوى أدق.',
			'common.releaseFingerCancelSending' => 'اترك إصبعك لإلغاء الإرسال',
			'common.removeContactFromTag' => 'إزالة جهة الاتصال من العلامة',
			'common.removeMember' => 'إزالة العضو',
			'common.atMentionYouTag' => '[@أنت] ',
			'common.atMentionLeftMember' => '@عضو غادر',
			'common.muteNotifications' => 'كتم الإشعارات',
			'common.muteNotificationsHint' => 'عند التفعيل لن تصلك تنبيهات الرسائل الجديدة، لكن يمكنك رؤية غير المقروء في قائمة المحادثات',
			'common.revokeExpired' => 'مرّت أكثر من دقيقتين، لا يمكن السحب',
			'common.quickReplyAddTitle' => 'رد سريع جديد',
			'common.quickReplyEditTitle' => 'تعديل رد سريع',
			'common.removeAdmin' => 'إزالة الإشراف',
			'common.setAdminConfirm' => 'هل تريد تعيين هذا العضو مشرفًا؟',
			'common.removeAdminConfirm' => 'هل تريد إزالة الإشراف من هذا العضو؟',
			'common.unmuteMemberConfirm' => 'هل تريد إلغاء كتم هذا العضو؟',
			'common.kickMemberConfirm' => 'إزالة هذا العضو من المجموعة؟',
			'common.setAdminSuccess' => 'تم تعيين المشرف',
			'common.setAdminFailed' => 'تعذّر تعيين المشرف',
			'common.removeAdminSuccess' => 'تمت إزالة الإشراف',
			'common.removeAdminFailed' => 'تعذّرت إزالة الإشراف',
			'common.muteMemberSuccess' => 'تم كتم العضو',
			'common.muteMemberFailed' => 'تعذّر كتم العضو',
			'common.unmuteMemberSuccess' => 'تم إلغاء الكتم',
			'common.unmuteMemberFailed' => 'تعذّر إلغاء الكتم',
			'common.kickMemberSuccess' => 'تمت إزالة العضو',
			'common.kickMemberFailed' => 'تعذّرت إزالة العضو',
			'common.notMuted' => 'غير مكتوم',
			'common.muteDuration' => 'مدة الكتم',
			'common.muteDuration1hour' => 'ساعة واحدة',
			'common.muteDuration1day' => 'يوم واحد',
			'common.muteDuration7days' => '7 أيام',
			'common.muteDuration5min' => '5 دقائق',
			'common.muteDuration10min' => '10 دقائق',
			'common.muteDuration30min' => '30 دقيقة',
			'common.muteDuration30days' => '30 يوماً',
			'common.muteUnitSeconds' => ({required Object count}) => '${count} ثانية',
			'common.throttleWarning' => 'محاولات كثيرة جداً، حاول لاحقاً',
			'common.throttleRetryAfter' => ({required Object seconds}) => 'محاولات كثيرة جداً، حاول بعد ${seconds} ثانية',
			'common.mutedCannotSend' => 'لا يمكن إرسال الرسائل أثناء الكتم',
			'common.resetFilters' => 'إعادة تعيين التصفية',
			'common.saveQrCode' => 'حفظ رمز QR',
			'common.saveSuccess' => 'تم الحفظ بنجاح',
			'common.scanQrcodeAddFriend' => 'امسح رمز QR أعلاه لإضافتني كصديق',
			'common.search' => 'بحث',
			'common.searchScope' => 'نطاق البحث',
			'common.searchAll' => 'كل الرسائل',
			'common.searchChatContent' => 'البحث في محتوى الدردشة',
			'common.searchChatRecord' => 'البحث في سجل الدردشة',
			'common.searchError' => 'خطأ في البحث',
			'common.searchHint' => 'أدخل كلمات مفتاحية للبحث عن الرسائل',
			'common.searchHistory' => 'سجل البحث',
			'common.searchLocation' => 'البحث عن موقع',
			'common.searchMessagesHint' => 'ابحث في محتوى الدردشة',
			'common.searchNoFound' => 'نتائج البحث فارغة :(',
			'common.searchNoResults' => 'لا توجد نتائج بحث',
			'common.noSearchHistory' => 'لا يوجد سجل بحث',
			'common.searchResults' => 'نتائج البحث',
			'common.selectAll' => 'تحديد الكل',
			'common.selectContacts' => 'اختيار جهات الاتصال',
			'common.selectedRegion' => 'المنطقة المحددة',
			'common.sendMsgNotFriendTips' => 'قام الطرف الآخر بتمكين التحقق من الصداقة، لست صديقاً له بعد. يرجى إرسال طلب التحقق من الصداقة أولاً، وبعد أن يوافق الطرف الآخر، يمكنك الدردشة.',
			'common.share' => 'مشاركة',
			'common.slideUpCancelSending' => 'اسحب إصبعك للأعلى لإلغاء الإرسال',
			'common.storagePermissionNotObtained' => 'لم يتم الحصول على إذن التخزين',
			'common.submittedAt' => 'تم الإرسال في',
			'common.sureDeleteData' => 'هل أنت متأكد من الحذف؟ لا يمكن التراجع عن الحذف.',
			'common.sureDeleteGroupChatRecord' => 'هل أنت متأكد من حذف سجل المجموعة؟',
			'common.switchEnvironment' => 'تبديل البيئة',
			'common.timeDaysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n, one: 'منذ يوم واحد', two: 'منذ يومين', few: 'منذ ${n} أيام', many: 'منذ ${n} يومًا', other: 'منذ ${n} يوم', ), 
			'common.timeHoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n, one: 'منذ ساعة واحدة', two: 'منذ ساعتين', few: 'منذ ${n} ساعات', many: 'منذ ${n} ساعةً', other: 'منذ ${n} ساعة', ), 
			'common.timeJustNow' => 'الآن',
			'common.timeMinutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n, one: 'منذ دقيقة واحدة', two: 'منذ دقيقتين', few: 'منذ ${n} دقائق', many: 'منذ ${n} دقيقةً', other: 'منذ ${n} دقيقة', ), 
			'common.tipConnectDesc' => 'لا يوجد اتصال بالشبكة',
			_ => null,
		} ?? switch (path) {
			'common.tipConnectDescWithParen' => ({required Object param}) => '(${param})',
			'common.tipDeleteContact' => ({required Object param}) => 'حذف جهة الاتصال "${param}"، وحذف سجل الدردشة مع جهة الاتصال هذه في نفس الوقت',
			'common.tipDeviceSpace' => ({required Object param1, required Object param2}) => 'تحتل ${param1}% من مساحة تخزين الجهاز (${param2})',
			'common.tipDraft' => 'مسودة',
			'common.tipFailed' => 'فشلت العملية!',
			'common.tipSuccess' => 'تمت العملية بنجاح!',
			'common.tipTips' => 'تلميح',
			'common.titleContact' => 'جهات الاتصال',
			'common.today' => 'اليوم',
			'common.unknown' => 'غير معروف',
			'common.unknownMessage' => 'رسالة غير معروفة',
			'common.updateLog' => 'سجل التحديث',
			'common.updateNow' => 'التحديث الآن',
			'common.uploading' => 'جارٍ الرفع',
			'common.uploadSuccess' => 'تم الرفع',
			'common.uploadFailed' => 'تعذّر الرفع',
			'common.userDataTips' => 'يحتوي على الملفات الضرورية لتشغيل التطبيق، وجميع بيانات السجل مثل رسائل الدردشة وعلاقات الأصدقاء.',
			'common.userDisabledOrDeleted' => 'تم تعطيل المستخدم أو حذفه',
			'common.userNotExist' => 'المستخدم غير موجود',
			'common.version' => 'الإصدار',
			'common.videoCall' => 'مكالمة فيديو',
			'common.viewAllGroupMember' => 'عرض جميع أعضاء المجموعة',
			'common.voiceCall' => 'مكالمة صوتية',
			'common.groupCall' => 'مكالمة جماعية',
			'common.callDisconnected' => 'انقطعت المكالمة',
			'common.connecting' => 'جارٍ الاتصال…',
			'common.voiceInputNotImplemented' => 'ميزة الإدخال الصوتي غير متاحة بعد',
			'common.waitingDownload' => 'في انتظار التنزيل',
			'common.waitingPeerAccept' => 'في انتظار قبول الطرف الآخر...',
			'common.warning' => 'تحذير:',
			'common.webpageLoading' => 'جارٍ تحميل صفحة الويب...',
			'common.yesterday' => 'أمس',
			'common.confirmRemoveFromDenylist' => 'هل أنت متأكد من إزالة هذا المستخدم من القائمة السوداء؟',
			'common.buttonRemove' => 'إزالة',
			'common.removedFromDenylist' => 'تمت الإزالة من القائمة السوداء',
			'common.newEmailAddress' => 'عنوان بريد إلكتروني جديد',
			'common.emailAddress' => 'عنوان البريد الإلكتروني',
			'common.enterEmailAddress' => 'يرجى إدخال عنوان البريد الإلكتروني',
			'common.getVerificationCode' => 'الحصول على رمز التحقق',
			'common.confirmChange' => 'تأكيد التغيير',
			'common.verificationCodeSentToEmail' => 'سيتم إرسال رمز التحقق إلى هذا البريد الإلكتروني، يرجى إكمال التحقق خلال فترة الصلاحية',
			'common.verificationCodeSentToMobile' => 'سيتم إرسال رمز التحقق إلى هذا الهاتف، يرجى إكمال التحقق خلال فترة الصلاحية',
			'common.sendFailed' => 'فشل الإرسال',
			'common.forceOffline' => 'إيقاف الاتصال',
			'common.forceDeviceOffline' => 'إيقاف اتصال هذا الجهاز',
			'common.forceDeviceOfflineConfirm' => 'سيتم إرسال أمر إيقاف الاتصال إلى هذا الجهاز، هل تريد المتابعة؟',
			'common.confirmForceOffline' => 'تأكيد إيقاف الاتصال',
			'common.forceOfflineCommandSent' => 'تم إرسال أمر إيقاف الاتصال',
			'common.feedbackSlogan' => 'اقتراحاتك هي الدافع لتحسيناتنا',
			'common.newFeedback' => 'ملاحظة جديدة',
			'common.feedbackHistory' => 'سجل الملاحظات',
			'common.confirmDelete' => 'تأكيد الحذف',
			'common.verificationCode' => 'رمز التحقق',
			'common.feedbackContent' => 'محتوى الملاحظات',
			'common.officialReply' => 'الرد الرسمي',
			'common.setPasswordSecurityTips' => 'لتحسين أمان الحساب ومنع عدم القدرة على تسجيل الدخول بسبب عدم القدرة على الحصول على رمز التحقق، يرجى تعيين كلمة مرور تسجيل الدخول.',
			'common.locationHidden' => 'تم إخفاء موقعك',
			'common.locationVisible' => 'تم عرض موقعك',
			'common.noNearbyPeople' => 'لا يوجد أشخاص قريبون',
			'common.clickSearchButtonToFind' => 'انقر على زر البحث أعلاه للعثور على أشخاص قريبين',
			'common.operationFailed' => _root.common.error,
			'common.featureInDevelopment' => 'الميزة قيد التطوير...',
			'common.addedToDenylist' => 'تمت الإضافة إلى القائمة السوداء',
			'common.groupAnnouncementPublish' => 'نشر إعلان',
			'common.pleaseEnterAnnouncementContent' => 'يرجى إدخال محتوى الإعلان',
			'common.selectExpirationDateOptional' => 'اختيار تاريخ انتهاء الصلاحية (اختياري)',
			'common.groupAnnouncementDeleteConfirm' => 'هل أنت متأكد من حذف هذا الإعلان؟',
			'common.groupAnnouncementDelete' => 'حذف',
			'common.groupAnnouncementLoadFailed' => 'تعذّر تحميل الإعلان، حاول لاحقاً',
			'common.groupAnnouncementPublishFailed' => 'تعذّر نشر الإعلان',
			'common.groupAnnouncementPublishSuccess' => 'تم نشر الإعلان',
			'common.groupAnnouncementDeleteFailed' => 'تعذّر حذف الإعلان',
			'common.groupAnnouncementDeleteSuccess' => 'تم حذف الإعلان',
			'common.privacyClearChatHistory' => 'مسح سجل الدردشة',
			'common.privacyClearChatHistoryConfirm' => 'هل أنت متأكد من مسح جميع سجلات الدردشة؟ هذا الإجراء لا يمكن التراجع عنه.',
			'common.privacyLogoutAccountConfirm' => 'هل أنت متأكد من إلغاء الحساب؟ سيتم حذف حسابك وجميع بياناتك بشكل دائم، ولا يمكن التراجع عن هذا الإجراء.',
			'common.privacySettings' => 'إعدادات الخصوصية',
			'common.searchSettings' => 'إعدادات البحث',
			'common.allowSearchByAccount' => 'السماح بالبحث عبر الحساب',
			'common.allowSearchByAccountDesc' => 'يمكن للمستخدمين الآخرين العثور عليك من خلال حسابك',
			'common.allowAddByPhone' => 'السماح بالإضافة عبر رقم الهاتف',
			'common.allowAddByPhoneDesc' => 'يمكن للمستخدمين الآخرين إضافتك كصديق من خلال رقم هاتفك',
			'common.allowAddByQR' => 'السماح بالإضافة عبر رمز QR',
			'common.allowAddByQRDesc' => 'يمكن للمستخدمين الآخرين إضافتك كصديق من خلال مسح رمز QR الخاص بك',
			'common.statusSettings' => 'إعدادات الحالة',
			'common.showOnlineStatus' => 'عرض الحالة عبر الإنترنت',
			'common.showOnlineStatusDesc' => 'عند الإيقاف، لا يمكن للأصدقاء رؤية حالتك عبر الإنترنت أو آخر وقت ظهور؛ توصيل الرسائل لا يتأثر',
			'common.allowNearbyVisible' => 'مرئي للأشخاص القريبين',
			'common.dataSettings' => 'إعدادات البيانات',
			'common.clearChatRecords' => 'مسح سجلات الدردشة',
			'common.clearChatRecordsDesc' => 'مسح جميع سجلات الدردشة، هذا الإجراء لا يمكن التراجع عنه',
			'common.deleteAccountAction' => 'إلغاء الحساب',
			'common.deleteAccountActionDesc' => 'حذف الحساب وجميع البيانات بشكل دائم، هذا الإجراء لا يمكن التراجع عنه',
			'common.chatHistoryCleared' => 'تم مسح سجل الدردشة',
			'common.chatDeleteMessage' => 'حذف الرسالة',
			'common.chatCopy' => 'نسخ',
			'common.chatSaveImage' => 'حفظ الصورة',
			'common.chatDeleteLocalOnly' => 'حذف محلي فقط',
			'common.chatDeleteFailed' => 'فشل الحذف',
			'common.chatNetworkErrorDeleteLocal' => 'فشل الاتصال بالشبكة، هل تريد حذف الرسائل المحلية فقط؟',
			'common.chatDeleteConfirm' => 'هل أنت متأكد من حذف هذه الرسالة؟ لا يمكن التراجع عن هذا الإجراء.',
			'common.chatDeleteOnlyLocal' => 'حذف من جانبك فقط، لا يزال مرئياً للطرف الآخر',
			'common.chatDeleteAll' => 'حذف من محادثات الجميع، لا يمكن التراجع',
			'common.chatInitFailed' => 'فشل تهيئة الدردشة',
			'common.cameraShootFailed' => 'فشل التقاط الصورة',
			'common.cameraCapture' => 'الكاميرا',
			'common.cameraModePhoto' => 'صورة',
			'common.cameraModeVideo' => 'فيديو',
			'common.cameraRetake' => 'إعادة التصوير',
			'common.cameraUse' => 'استخدام',
			'common.cameraNoDevice' => 'لا توجد كاميرا متاحة',
			'common.avatarEditAvatar' => 'تعديل الصورة الرمزية',
			'common.backgroundUseCustomColor' => 'استخدام لون مخصص',
			'common.backgroundOnlySolidColor' => 'ينطبق على الخلفية الصلبة فقط',
			'common.backgroundSelectColor' => 'اختيار اللون',
			'common.profileShareProfile' => 'مشاركة الملف الشخصي',
			'common.tagClearAllConfirm' => 'هل أنت متأكد من مسح جميع العلامات؟',
			'common.tagClearAll' => 'تأكيد المسح',
			'common.audioPlayFailed' => 'فشل التشغيل',
			'common.forcedOfflineByDevice' => ({required Object device}) => 'تم تسجيل الخروج إجبارياً من الجهاز 【${device}】',
			'common.loadingTagDataFailed' => 'فشل تحميل بيانات العلامات',
			'common.pleaseEnterContent' => 'يرجى إدخال المحتوى',
			'common.comingSoon' => 'قريباً',
			'common.backgroundTransparency' => 'شفافية الخلفية',
			'common.defaultBackground' => 'الخلفية الافتراضية',
			'common.solidColorBackground' => 'خلفية صلبة',
			'common.selectImageFailed' => 'فشل اختيار الصورة',
			'common.locationSelectNotImplemented' => 'ميزة اختيار الموقع غير متاحة بعد',
			'common.selectLocationFailed' => 'فشل اختيار الموقع',
			'common.sendCardNotImplemented' => 'ميزة إرسال بطاقة العمل غير متاحة بعد',
			'common.voiceSendFailed' => 'فشل إرسال الصوت',
			'common.featureNotImplemented' => 'الميزة غير متاحة بعد',
			'common.sendCollectionNotImplemented' => 'ميزة إرسال المفضلة غير متاحة بعد',
			'common.fileOpenNotImplemented' => 'ميزة فتح الملف غير متاحة بعد',
			'common.fileShareNotImplemented' => 'ميزة مشاركة الملف غير متاحة بعد',
			'common.retrySuccess' => 'نجحت إعادة المحاولة',
			'common.deleteSuccess' => 'نجح الحذف',
			'common.localDeleteSuccess' => 'نجح الحذف المحلي',
			'common.localDeleteFailed' => 'فشل الحذف المحلي',
			'common.revokeSuccess' => 'نجح السحب',
			'common.editContentCannotBeEmpty' => 'لا يمكن أن يكون محتوى التعديل فارغاً',
			'common.editSuccess' => 'نجح التعديل',
			'common.enabled' => 'مُمكَّن',
			'common.disabled' => 'مُعطّل',
			'common.fontSizeSettingUpdated' => 'تم تحديث إعدادات حجم الخط',
			'common.fontSizeSetting' => 'إعدادات حجم الخط',
			'common.fontTooSmallMayAffect' => 'الخط صغير جداً، قد يؤثر على القراءة',
			'common.dragSliderAdjustFontSize' => 'اسحب شريط التمرير لضبط حجم الخط',
			'common.personalInfo' => 'معلومات شخصية',
			'common.nicknameNotSet' => 'لم يتم تعيين اللقب',
			'common.basicInfo' => 'معلومات أساسية',
			'common.contactInfo' => 'معلومات الاتصال',
			'common.editTags' => 'تعديل العلامات',
			'common.quickActions' => 'إجراءات سريعة',
			'common.noNewFriendRequests' => 'لا توجد طلبات صداقة جديدة',
			'common.pleaseEnterVerificationMessage' => 'يرجى إدخال رسالة التحقق',
			'common.unknownRegion' => 'منطقة غير معروفة',
			'common.noCommonGroups' => 'لا توجد مجموعات مشتركة',
			'common.noMoreInfo' => 'لا توجد معلومات إضافية',
			'common.verificationMessage' => 'رسالة التحقق',
			'common.burnEnabledMessage' => ({required Object duration}) => 'عند التمكين: تُدمّر الرسالة تلقائياً بعد قراءتها ${duration}',
			'common.burnDisabledMessage' => 'عند التعطيل: لن تُدمّر الرسالة تلقائياً',
			'common.noGroupAnnouncement' => 'لا يوجد إعلان مجموعة',
			'common.featureComingSoon' => 'الميزة قادمة قريباً',
			'common.understood' => 'فهمت',
			'common.noProblem' => 'لا مشكلة',
			'common.onMyWay' => 'قادم الآن',
			'common.operationOptions' => 'خيارات العملية',
			'common.copyTextContent' => 'نسخ محتوى النص',
			'common.shareWithOtherFriends' => 'مشاركة مع أصدقاء آخرين',
			'common.addTagsToFavorites' => 'إضافة علامات للمفضلة',
			'common.addRemarkToFavorites' => 'إضافة ملاحظة للمفضلة',
			'common.deleteThisCollection' => 'حذف هذه المفضلة',
			'common.changeSuccess' => 'نجح التعديل',
			'common.lengthOk' => 'الطول صحيح',
			'common.confirmNewPassword' => 'تأكيد كلمة المرور الجديدة',
			'common.validationPassed' => 'نجح التحقق',
			'common.momentsContentHint' => 'شارك شيئاً...',
			'common.momentsAddMedia' => 'إضافة وسائط',
			'common.momentsAllowUidsLabel' => 'قائمة UID المسموح لهم (مفصولة بفواصل)',
			'common.momentsNoData' => 'لا توجد منشورات',
			'common.momentsDeleteConfirm' => 'حذف هذا المنشور؟',
			'common.momentsDeleteCommentConfirm' => 'حذف هذا التعليق؟',
			'common.momentsNotFound' => 'المنشور غير موجود أو لا يمكن عرضه',
			'common.momentsContentOrMediaRequired' => 'أدخل نصاً أو أضف وسائط',
			'common.momentsPublishFailed' => 'تعذّر النشر',
			'common.momentsAllowComment' => 'السماح بالتعليقات',
			'common.momentsNoComments' => 'لا تعليقات',
			'common.momentsCommentFailed' => 'تعذّر إضافة التعليق، حاول لاحقاً',
			'common.momentsDeleteFailed' => 'تعذّر الحذف، حاول لاحقاً',
			'common.momentsReportSubmitted' => 'تم إرسال الإبلاغ',
			'common.momentsReportFailed' => 'تعذّر الإبلاغ، حاول لاحقاً',
			'common.momentReportReasonSpam' => 'مزعج أو إعلانات',
			'common.momentReportReasonHarassment' => 'مضايقة',
			'common.momentReportReasonPorn' => 'محتوى إباحي',
			'common.momentReportReasonFraud' => 'احتيال',
			'common.momentReportReasonInfringement' => 'انتهاك حقوق النشر',
			'common.momentReportReasonOther' => 'أخرى',
			'common.momentReportReasonPrompt' => 'اختر السبب',
			'common.momentsLoadMoreComments' => 'المزيد من التعليقات',
			'common.momentsUploadFailed' => 'تعذّر رفع الوسائط، حاول لاحقاً',
			'common.saveFailed' => 'فشل الحفظ',
			'common.confirm' => 'تأكيد',
			'common.success' => 'نجح',
			'common.personalDisplay' => 'عرض شخصي',
			'common.personalSignature' => 'التوقيع الشخصي',
			'common.personalBackground' => 'الخلفية الشخصية',
			'common.expression' => 'رموز تعبيرية',
			'common.extendedInfo' => 'معلومات موسعة',
			'common.profession' => 'المهنة',
			'common.shareFailed' => 'تعذّرت المشاركة',
			'common.exportSuccessThenCopiedToClipboard' => ({required Object param}) => 'تم تصدير الملف الشخصي بتنسيق ${param} ونسخه إلى الحافظة',
			'common.setRegion' => 'تعيين المنطقة',
			'common.deleteOperationAbnormal' => 'استثناء في عملية الحذف، يرجى المحاولة مرة أخرى',
			'common.revoking' => 'جارٍ السحب...',
			'common.editing' => 'جارٍ التعديل...',
			'common.messageIdCannotBeEmpty' => 'معرف الرسالة فارغ، لا يمكن العمل',
			'common.startRevokeMessageFlow' => 'بدء عملية سحب الرسالة',
			'common.revokeMessageTracking' => 'تتبع سحب الرسالة',
			'common.useNewActionMechanism' => 'استخدام آلية action الجديدة',
			'common.revokeMessageSendResult' => 'نتيجة إرسال سحب الرسالة',
			'common.revokeRequestSendComplete' => 'تم إرسال طلب السحب',
			'common.revokeFailed' => 'فشل السحب',
			'common.revokeMessageException' => 'استثناء سحب الرسالة',
			'common.revokeOperationAbnormal' => 'استثناء في عملية السحب',
			'common.startEditMessageFlow' => 'بدء عملية تعديل الرسالة',
			'common.editMessageTracking' => 'تتبع تعديل الرسالة',
			'common.newContent' => 'محتوى جديد',
			'common.editMessageSendResult' => 'نتيجة إرسال تعديل الرسالة',
			'common.editRequestSendComplete' => 'تم إرسال طلب التعديل',
			'common.editFailed' => 'فشل التعديل',
			'common.editMessageException' => 'استثناء تعديل الرسالة',
			'common.editOperationAbnormal' => 'استثناء في عملية التعديل',
			'common.error' => 'خطأ',
			'common.cannotOpenWebpage' => 'لا يمكن فتح صفحة الويب',
			'common.selectImageFailedWithError' => 'فشل اختيار الصورة',
			'common.reactionAdded' => 'تمت إضافة رد فعل',
			'common.reactionCancelled' => 'تم إلغاء رد الفعل',
			'common.retryFailedPleaseCheckNetwork' => 'فشلت إعادة المحاولة، يرجى التحقق من اتصال الشبكة',
			'common.retryAbnormal' => 'استثناء في إعادة المحاولة',
			'common.deleteFailedPleaseTryAgain' => 'فشل الحذف، يرجى المحاولة مرة أخرى',
			'common.deleteFailedPleaseCheckNetwork' => 'فشل الحذف، يرجى التحقق من اتصال الشبكة',
			'common.seconds' => 'ثانية',
			'common.settingFailedPleaseTryAgain' => 'فشل التعيين، يرجى المحاولة مرة أخرى',
			'common.partialDeleteSuccess' => ({required Object success, required Object fail}) => 'نجح الحذف الجزئي: ${success} نجح، ${fail} فشل',
			'common.recordingCancelled' => 'تم إلغاء التسجيل',
			'common.pullOfflineMessagesFailed' => 'فشل سحب الرسائل غير المتصلة',
			'common.pullOfflineMessagesAbnormal' => 'استثناء سحب الرسائل غير المتصلة',
			'common.logoutRequestFailedPleaseCheckNetwork' => 'فشل طلب تسجيل الخروج، يرجى التحقق من اتصال الشبكة',
			'common.permissionOnlySupportAndroidAndIos' => 'Permission يدعم Android و IOS فقط',
			'common.retryingSend' => 'جارٍ إعادة الإرسال...',
			'common.quickReplyOk' => 'حسناً',
			'common.quickReplyOkThanks' => 'حسناً، شكراً',
			'common.noDetailedInfo' => 'لم يقم هذا المستخدم بتعيين توقيع شخصي أو تفاصيل أخرى',
			'common.noNewRegisteredUsers' => 'لا يوجد مستخدمون جدد مسجلون حالياً يرجى العودة لاحقاً للعرض',
			'common.newRegisteredUsersTip' => 'يعرض هذا المستخدمون المسجلون مؤخراً، يمكنك إضافتهم كأصدقاء بنشاط',
			'common.notificationFriendRequest' => 'طلب صداقة',
			'common.notificationFriendRequestBody' => ({required Object requesterName}) => '${requesterName} يريد إضافتك صديقاً',
			'common.notificationGroupInvite' => 'دعوة لمجموعة',
			'common.notificationGroupInviteBody' => ({required Object inviterName, required Object groupName}) => '${inviterName} يدعوك للانضمام إلى مجموعة ${groupName}',
			'common.youRevokedMessage' => 'قمت بسحب رسالة',
			'common.otherRevokedMessage' => 'قام الطرف الآخر بسحب رسالة',
			'common.networkFailureTryAgain' => 'فشل الشبكة، يرجى المحاولة مرة أخرى!',
			'common.networkNotAvailable' => 'الشبكة غير متاحة حالياً.',
			'common.pleaseCheckNetworkConnection' => 'يرجى التحقق من اتصال الشبكة الخاص بك.',
			'common.lastSeenMinutesAgo' => ({required num n}) => _root.common.timeMinutesAgo(n: n),
			'common.lastSeenHoursAgo' => ({required num n}) => _root.common.timeHoursAgo(n: n),
			'common.lastSeenDaysAgo' => ({required num n}) => _root.common.timeDaysAgo(n: n),
			'common.fontSettings' => _root.common.fontSizeSetting,
			'common.noFavoritesYet' => 'لا توجد مفضلات بعد، اذهب لإضافة بعض الرسائل المثيرة للاهتمام إلى المفضلة',
			'common.fontPreviewText' => 'هذا محتوى النص الرئيسي، يمكنك هنا رؤية تأثير أحجام الخطوط المختلفة.',
			'common.smaller' => 'أصغر',
			'common.currentFontScale' => ({required Object param1, required Object param2}) => 'الحالي: ${param1} ${param2}%',
			'common.groupAnnouncementExpiry' => ({required Object time}) => 'صالح حتى: ${time}',
			'common.groupAlbumCreateFailed' => 'تعذّر الإنشاء، حاول لاحقاً',
			'common.groupAlbumDeleteTitle' => 'حذف ألبوم المجموعة',
			'common.groupAlbumDeleteConfirm' => ({required Object name}) => 'حذف الألبوم «${name}»؟',
			'common.groupAlbumDeleted' => 'تم حذف الألبوم',
			'common.groupAlbumDeleteFailed' => 'تعذّر الحذف، حاول لاحقاً',
			'common.groupAlbumRenameFailed' => 'تعذّر التحديث، حاول لاحقاً',
			'common.groupAlbumUploadTooltip' => 'رفع صورة',
			'common.groupAlbumDeleteTooltip' => 'حذف الألبوم',
			'common.groupAlbumNoAlbum' => 'لا توجد ألبومات',
			'common.groupAlbumPhotoReadFailed' => 'تعذّرت قراءة الصورة، أعد المحاولة',
			'common.groupAlbumPhotoUploaded' => 'تم رفع الصورة',
			'common.groupAlbumPhotoUploadFailed' => 'تعذّر رفع الصورة، حاول لاحقاً',
			'common.groupAlbumUploadRetryFailed' => ({required Object count}) => 'إعادة محاولة رفع ${count} صورة فشلت',
			'common.groupAlbumPhotoUploadedPartial' => ({required Object success, required Object fail}) => 'تم رفع ${success}، فشل ${fail}',
			'common.groupAlbumCreateTooltip' => 'إنشاء ألبوم',
			'common.groupAlbumPhotoBatchDeleteTitle' => 'حذف الصور',
			'common.groupAlbumPhotoBatchDeleteConfirm' => ({required Object count}) => 'حذف الصور المحددة (${count})؟',
			'common.groupAlbumPhotoDeleteFailed' => 'تعذّر الحذف، حاول لاحقاً',
			'common.groupAlbumPhotoDeletedAll' => ({required Object count}) => 'تم حذف ${count} صورة',
			'common.groupAlbumPhotoDeletedPartial' => ({required Object success, required Object fail}) => 'تم حذف ${success}، تعذّر حذف ${fail}',
			'common.groupAlbumPhotoDeleteTitle' => 'حذف صورة',
			'common.groupAlbumPhotoDeleteConfirm' => 'حذف هذه الصورة؟',
			'common.groupAlbumPhotoDeleted' => 'تم حذف الصورة',
			'common.groupAlbumPhotoBatchDeleteTooltip' => 'حذف المحدد',
			'common.groupAlbumPhotoExitSelection' => 'إنهاء التحديد',
			'common.groupAlbumPhotoOpenFailed' => 'تعذّر فتح رابط الصورة',
			'common.groupAlbumPhotoNotFound' => 'الصورة غير موجودة أو محذوفة',
			'common.groupAlbumPhotoOpenExternal' => 'فتح داخل التطبيق',
			'common.groupAlbumPhotoCoverUpdated' => 'تم تعيينها كغلاف للألبوم',
			'common.groupAlbumPhotoCoverFailed' => 'تعذّر تعيين الغلاف، حاول لاحقاً',
			'common.groupAlbumPhotoNext' => 'التالي',
			'common.groupAlbumPhotoResolution' => 'الدقة',
			'common.groupAlbumPhotoUploader' => 'رفعها',
			'common.sectionDisplay' => 'العرض',
			'common.sectionTheme' => 'السمة',
			'common.selectLanguage' => 'اختيار اللغة',
			'common.completionSuggestions' => 'اقتراحات التحسين:',
			'common.sectionGeneral' => 'عام',
			'common.sectionPrivacySecurity' => 'الخصوصية والأمان',
			'common.sectionHelpAbout' => 'مساعدة وحول',
			'common.msgOnlyVisibleToParties' => 'الرسائل مرئية للمرسل والمستلم فقط',
			'common.msgNotEncrypted' => 'تُرسل الرسائل دون تشفير',
			'common.unreadCount' => ({required Object count}) => '${count} غير مقروءة',
			'common.durationMinutes' => ({required Object count}) => '${count} دقيقة',
			'common.durationSeconds' => ({required Object count}) => '${count} ثانية',
			'common.rechargeAmountError' => 'أدخل مبلغاً بين 0.01 و10000 يوان',
			'common.rechargeSuccess' => 'تم الشحن',
			'common.rechargeConfirm' => 'تأكيد الشحن',
			'common.transactionHistory2' => 'سجل العمليات',
			'common.noTransactionHistory' => 'لا توجد عمليات',
			'common.transactionTypeIncome' => 'شحن',
			'common.transactionTypeExpense' => 'مصروفات',
			'common.sectionLoginCredentials' => 'بيانات الدخول',
			'common.channelInvitations' => 'دعوات القناة',
			'common.acceptInvitationFailed' => 'تعذّر قبول الدعوة',
			'common.rejectInvitationFailed' => 'تعذّر رفض الدعوة',
			'common.invitationAccepted' => 'تم قبول الدعوة',
			'common.invitationRejected' => 'تم رفض الدعوة',
			'common.invitationStatusPending' => 'قيد الانتظار',
			'common.invitationStatusAccepted' => 'مقبولة',
			'common.invitationStatusRejected' => 'مرفوضة',
			'common.invitationStatusExpired' => 'منتهية',
			'common.invitationStatusCancelled' => 'ملغاة',
			'common.invitationStatusUnknown' => 'غير معروف',
			'common.noReceivedInvitations' => 'لا توجد دعوات مستلمة',
			'common.noSentInvitations' => 'لا توجد دعوات مرسلة',
			'common.processingDots' => 'جارٍ المعالجة...',
			'common.purchaseFailed' => 'تعذّر الشراء، حاول لاحقاً',
			'common.purchaseSuccess' => 'تم الشراء',
			'common.insufficientBalanceTitle' => 'رصيد غير كافٍ',
			'common.insufficientBalanceContent' => ({required Object currency, required Object balance, required Object price}) => 'رصيدك الحالي ${currency} ${balance}، المطلوب ${currency} ${price}. اشحن رصيدك أولاً.',
			'common.goRecharge' => 'اشحن الرصيد',
			'common.noOrders' => 'لا توجد طلبات',
			'common.orderDetailLoadFailed' => 'تعذّر تحميل الطلب',
			'common.orderNoLabel' => ({required Object no}) => 'رقم الطلب: ${no}',
			'common.orderStatusCancelled' => 'ملغى',
			'common.orderStatusUnknown' => 'غير معروف',
			'common.fileOpenFailed' => 'تعذّر فتح هذا الملف',
			'common.e2eeLocalBackup' => 'نسخة محلية احتياطية',
			'common.e2eeLocalBackupDesc' => 'تصدير نسخة مشفّرة إلى الجهاز أو السحابة',
			'common.e2eeDeleteKey' => 'حذف المفتاح',
			'common.e2eeDeleteKeyDesc' => 'حذف المفتاح من الجهاز (لا يمكن استعادته)',
			'common.e2eeCurrentKeyInfo' => 'المفتاح الحالي',
			'common.e2eeE2EEEnabled' => 'التشفير من طرف إلى طرف مفعّل',
			'common.e2eeNoKeyDetected' => 'لم يُعثر على مفتاح E2EE',
			'common.e2eeNoKeyDesc' => 'عليك أولاً إنشاء زوج مفاتيح أو الاستعادة من نسخة احتياطية',
			'common.e2eeAboutTitle' => 'حول التشفير من طرف إلى طرف',
			'common.e2eeInfoPoint1' => '• تُشفّر رسائلك قبل الإرسال، ولا يمكن للخادم رؤية المحتوى',
			'common.e2eeInfoPoint2' => '• عند تغيير الجهاز أو حذف المفتاح قد لا يمكن فك الرسائل القديمة',
			'common.e2eeInfoPoint3' => '• احرص على نسخ المفتاح احتياطياً بانتظام لتجنب فقدان البيانات',
			'common.e2eeExportBackup' => 'تصدير النسخة',
			'common.e2eeExportBackupDesc' => 'إنشاء نسخة احتياطية مشفّرة',
			'common.e2eeImportBackup' => 'استيراد النسخة',
			'common.e2eeImportBackupDesc' => 'استعادة المفتاح من نسخة احتياطية',
			'common.e2eeGenerateKeyConfirm' => 'إنشاء زوج مفاتيح E2EE جديد؟',
			'common.e2eeWarnOldMessagesLost' => '• لن يمكن فك الرسائل القديمة',
			'common.e2eeWarnNeedNewBackup' => '• ستحتاج إلى إنشاء نسخة احتياطية جديدة',
			'common.e2eeConfirmGenerate' => 'إنشاء',
			'common.aiPlaintextConfirmTitle' => 'محادثة غير مشفرة مع المساعد الذكي',
			'common.aiPlaintextConfirmBody' => 'الرسائل والمرفقات في هذه المحادثة ليست مشفرة طرفًا إلى طرف؛ يمكن للخادم قراءتها.',
			'common.aiPlaintextConfirmNote' => 'سيتذكر هذا الجهاز تأكيدك وسيعيد السؤال إذا تغيّرت هوية الطرف الآخر أو مفتاحه.',
			'common.aiPlaintextConfirmOk' => 'فهمت، إرسال',
			'common.aiPlaintextConfirmCancel' => 'إلغاء',
			'common.e2eeDeleteKeyConfirm' => 'حذف المفتاح الحالي؟',
			'common.e2eeWarnCannotRestore' => '• لا يمكن الاستعادة بعد الحذف',
			'common.e2eeWarnAllMsgsLost' => '• لن يمكن فك جميع رسائل E2EE',
			'common.e2eeConfirmDelete' => 'حذف',
			'common.e2eeKeyGeneratedSuccess' => 'تم إنشاء المفتاح',
			'common.e2eeDeviceIdInfo' => ({required Object id}) => 'معرّف الجهاز: ${id}',
			'common.e2eeKeyIdInfo' => ({required Object id}) => 'معرّف المفتاح: ${id}',
			'common.e2eeCreatedAtInfo' => ({required Object time}) => 'تاريخ الإنشاء: ${time}',
			'common.e2eeImportantNote' => 'ملاحظة مهمة',
			'common.e2eeWarnOldMayNotDecrypt' => '• قد لا يمكن فك الرسائل القديمة',
			'common.e2eeSuggestBackupNow' => '• ننصح بتصدير النسخة فوراً',
			'common.e2eeGoBackup' => 'إنشاء نسخة',
			'common.e2eeKeyGenerateFailed' => 'تعذّر إنشاء المفتاح، أعد المحاولة',
			'common.e2eeKeyDeleted' => 'تم حذف المفتاح',
			'common.e2eeDeleteFailed' => 'تعذّر الحذف، أعد المحاولة',
			'common.webFeatureNotification' => 'إشعارات سطح المكتب',
			'common.webFeatureNotificationDesc' => 'تصلك تنبيهات الرسائل الجديدة حتى مع إغلاق الصفحة',
			'common.webQRConfirmOnPhone' => 'أكّد الدخول على هاتفك',
			'common.webQRLoginFailed' => 'تعذّر الدخول',
			'common.webQRLoginSuccess' => 'تم الدخول',
			'common.webQRExpiresIn' => ({required Object seconds}) => 'ينتهي خلال ${seconds} ثانية',
			'common.webQRStatusFailed' => 'تعذّر الدخول، أعد المحاولة',
			'common.webQRStatusSuccess' => 'جارٍ التحويل...',
			'common.webLoginEmptyError' => 'أدخل الحساب وكلمة المرور',
			'common.webQRGenerateFailed' => 'تعذّر إنشاء رمز QR',
			'common.webQRTokenInvalid' => 'رمز الدخول غير صالح',
			'common.e2eeErrNoRecipientKey' => 'تعذّر الحصول على مفتاح جهاز الطرف الآخر، لم تُرسل الرسالة',
			'common.e2eeDecryptFailed' => 'تعذّر فك تشفير الرسالة',
			'common.e2eeDecryptFailedReasons' => 'لا يمكن فك تشفير هذه الرسالة. الأسباب المحتملة:',
			'common.e2eeDecryptReasonOtherDevice' => '• سجّلت الدخول على جهاز آخر',
			'common.e2eeDecryptReasonKeyExpired' => '• انتهت صلاحية مفتاح الجهاز',
			'common.e2eeDecryptReasonDataCorrupt' => '• تلف بيانات التطبيق',
			'common.e2eeDecryptChooseSolution' => 'اختر حلاً:',
			'common.e2eeDecryptRecreateHint' => 'ملاحظة: بعد إعادة الإنشاء، يحتاج الطرف الآخر إلى جلب مفتاحك الجديد؛ وقد لا يُعاد إرسال الرسائل المشفّرة التي لم تُسلَّم أثناء التغيير تلقائيًا. لا يتأثّر سجل الرسائل.',
			'common.e2eePeerKeyChanged' => 'تغيّر رمز الأمان لجهة الاتصال هذه (ربما أعاد تثبيت التطبيق أو غيّر الجهاز). إذا كان الأمان يهمّك، فتحقّق من هويته عبر قناة أخرى.',
			'common.e2eeDecryptActionRecreateKey' => 'إنشاء المفتاح من جديد (موصى به)',
			'common.e2eeDecryptActionRelogin' => 'إعادة تسجيل الدخول',
			'common.e2eeDecryptActionRemindLater' => 'ذكّرني لاحقاً',
			'common.e2eeBackupExportTitle' => 'تصدير نسخة E2EE',
			'common.e2eeBackupPwdCantRecover' => '• لا يمكن استرداد كلمة مرور النسخة، احفظها جيداً!',
			'common.e2eeBackupStoreMultipleNote' => '• يُفضّل حفظ النسخة في عدة أماكن آمنة (بريد، سحابة، فلاش)',
			'common.e2eeBackupPwdLabel' => 'كلمة مرور النسخة *',
			'common.e2eeBackupPwdHint' => '12 حرفاً على الأقل، أحرف كبيرة وصغيرة وأرقام ورموز',
			'common.e2eeBackupConfirmPwdLabel' => 'تأكيد كلمة المرور *',
			'common.e2eeBackupConfirmPwdHint' => 'أعد إدخال كلمة المرور',
			'common.e2eeBackupNoteLabel' => 'ملاحظة (اختياري)',
			'common.e2eeBackupNoteHint' => 'مثال: نسخة الهاتف الأساسي - يناير 2026',
			'common.e2eeBackupPwdStrengthLabel' => 'قوة كلمة المرور',
			'common.e2eeBackupPwdWeak' => 'ضعيفة - زِد التعقيد',
			'common.e2eeBackupPwdMedium' => 'متوسطة - زِد الطول أو التعقيد',
			'common.e2eeBackupPwdStrong' => 'قوية - مناسبة',
			'common.e2eeBackupPwdVeryStrong' => 'قوية جداً - آمنة',
			'common.e2eeBackupGenerateBtn' => 'إنشاء ملف النسخة',
			'common.e2eeBackupFileGenerated' => 'تم إنشاء ملف النسخة الاحتياطية!',
			'common.e2eeBackupShareBtn' => 'مشاركة عبر بريد/سحابة',
			'common.e2eeBackupShareContent' => 'هذا ملف نسخة احتياطية لمفاتيح Imboy E2EE. احفظه بأمان ولا تُطلع عليه أحداً.',
			'common.e2eeBackupErrPwdMismatch' => 'كلمتا المرور غير متطابقتين',
			'common.e2eeBackupErrNoKeyData' => 'تعذّر الحصول على بيانات المفتاح',
			'common.e2eeBackupErrExportFailed' => 'تعذّر التصدير، أعد المحاولة',
			'common.e2eeBackupErrShareFailed' => 'تعذّرت المشاركة، أعد المحاولة',
			'common.e2eeBackupExportSuccessTitle' => 'تم تصدير النسخة',
			'common.e2eeBackupExportSuccessBody' => 'تم إنشاء نسخة مفتاح E2EE بنجاح.',
			'common.e2eeBackupImportantNoteColon' => 'ملاحظة مهمة:',
			'common.e2eeBackupKeepSafe' => '• احفظ ملف النسخة وكلمة المرور بأمان',
			'common.e2eeBackupStoreMultipleLoc' => '• يُفضّل حفظ الملف في عدة أماكن آمنة',
			'common.e2eeBackupPwdCantRecoverNote' => '• لا يمكن استرداد كلمة المرور، احفظها جيداً',
			'common.e2eeBackupImportTitle' => 'استيراد نسخة E2EE',
			'common.e2eeBackupImportGuide' => 'تعليمات الاستيراد',
			'common.e2eeBackupImportReplaceKey' => '• بعد الاستيراد سيُستبدل مفتاح E2EE الحالي',
			'common.e2eeBackupImportTrustedSource' => '• تأكد أن الملف من مصدر موثوق',
			'common.e2eeBackupSelectFile' => 'اختيار ملف النسخة',
			'common.e2eeBackupSelectFileHint' => 'اختر ملف النسخة (.enc)',
			'common.e2eeBackupInfoTitle' => 'معلومات النسخة',
			'common.e2eeBackupVersionLabel' => 'الإصدار',
			'common.e2eeBackupAlgorithmLabel' => 'الخوارزمية',
			'common.e2eeBackupFileSizeLabel' => 'حجم الملف',
			'common.e2eeBackupFileBytes' => ({required Object bytes}) => '${bytes} بايت',
			'common.e2eeBackupGeneratedFile' => ({required Object name}) => 'الملف: ${name}',
			'common.e2eeBackupFileValid' => '✓ تنسيق الملف صالح',
			'common.e2eeBackupImportPwdHint' => 'أدخل كلمة المرور المحددة عند الإنشاء',
			'common.e2eeBackupImportBtn' => 'استيراد المفتاح',
			'common.e2eeBackupErrSelectFile' => 'تعذّر اختيار الملف، أعد المحاولة',
			'common.e2eeBackupErrValidateFailed' => 'فشل التحقق من الملف، تحقق من التنسيق',
			'common.e2eeBackupErrImportFailed' => 'تعذّر الاستيراد، تحقق من كلمة المرور',
			'common.e2eeBackupImportSuccessTitle' => 'تم الاستيراد',
			'common.e2eeBackupImportSuccessBody' => 'تمت استعادة مفتاح E2EE!',
			'common.e2eeBackupImportSuccessNote' => 'ملاحظة: لا يمكن قراءة السجل المقابل إلا عبر جلسات المجموعة المضمّنة في هذه النسخة الاحتياطية والمحفوظة بنجاح. لا يمكن استعادة سجل المحادثات الفردية لأن مفاتيح 1:1 لا تُنسخ احتياطيًا بين الأجهزة.',
			'common.e2eeBackupHistoryGrantTitle' => 'استعادة مفاتيح المجموعة التاريخية',
			'common.e2eeBackupHistoryGrantBody' => ({required Object count}) => 'يمنح هذا الجهاز تفويضًا منفصلًا لاستعادة ${count} من مفاتيح المجموعة وفك سجل الرسائل ضمن جيل العضوية ونطاق تسلسل الرسائل الخاص بكل مفتاح فقط. تمت استعادة مفاتيح الهوية بالفعل؛ الإلغاء يتجاوز مفاتيح المجموعة هذه.',
			'common.e2eeBackupHistoryRestoreResult' => ({required Object restored, required Object omitted}) => 'مفاتيح المجموعة التاريخية: تم تفويض واستعادة ${restored}، وتم تجاوز ${omitted}',
			'common.e2eeBackupErrAccountMismatch' => 'هذه النسخة الاحتياطية تنتمي إلى حساب آخر؛ تم رفض الاستعادة',
			'common.e2eeBackupErrStaleBackup' => 'هذه النسخة الاحتياطية أقدم من آخر استعادة ناجحة على هذا الجهاز (احتمال إعادة استخدام)؛ تم الرفض',
			'common.e2eeBackupRestorePartialTitle' => 'مكتمل جزئيًا',
			'common.e2eeBackupRestorePartialBody' => ({required Object written, required Object total}) => 'تمت استعادة مفاتيح E2EE؛ انقطعت كتابة مفاتيح المجموعة (${written}/${total} عنصرًا). أعد استيراد النسخة نفسها للمتابعة — الكتابة المتكررة آمنة',
			'common.e2eeBackupSafetyNumberChangedNote' => 'تغيّر مفتاح هوية هذا الجهاز، لذلك ستتغير أرقام الأمان مع جهات اتصالك. يرجى التحقق مجددًا',
			'common.e2eeBackupCreatedAtRow' => 'تاريخ الإنشاء',
			'common.e2eeBackupCloudUploadBtn' => 'النسخ الاحتياطي إلى السحابة',
			'common.e2eeBackupCloudUploadSuccess' => ({required Object version}) => 'تم النسخ إلى السحابة (الإصدار ${version})',
			'common.e2eeBackupErrCloudUploadFailed' => 'فشل النسخ السحابي، يرجى المحاولة مرة أخرى',
			'common.e2eeBackupCloudRestoreTitle' => 'الاستعادة من النسخة السحابية',
			'common.e2eeBackupCloudRestoreHint' => ({required Object version}) => 'تم العثور على نسخة سحابية (الإصدار ${version})',
			'common.e2eeBackupCloudRestoreBtn' => 'الاستعادة من السحابة',
			'common.e2eeBackupCloudRestoreConfirmNote' => 'ستؤدي الاستعادة إلى استبدال مفاتيح E2EE الحالية على هذا الجهاز',
			'common.e2eeBackupCloudPwdHint' => 'أدخل عبارة مرور النسخة الاحتياطية',
			'common.e2eeBackupErrNoCloudBackup' => 'لا توجد نسخة سحابية',
			'common.e2eeBackupErrCloudPwd' => 'عبارة المرور خاطئة أو النسخة تالفة',
			'common.e2eeBackupErrCloudRestoreFailed' => 'فشلت الاستعادة من السحابة، يرجى المحاولة مرة أخرى',
			'common.e2eeBackupUrlImportTitle' => 'أو الاستيراد من رابط',
			'common.e2eeBackupUrlImportHint' => 'الصق رابط ملف النسخة الاحتياطية (HTTPS فقط)؛ سيتم تنزيله والتحقق منه تلقائيًا',
			'common.e2eeBackupUrlFieldLabel' => 'رابط ملف النسخة الاحتياطية',
			'common.e2eeBackupUrlFieldHint' => 'https://...',
			'common.e2eeBackupUrlImportBtn' => 'تنزيل وتحقق',
			'common.e2eeBackupUrlDownloading' => 'جارٍ التنزيل…',
			'common.e2eeBackupErrUrlInvalid' => 'رابط غير صالح، HTTPS فقط',
			'common.e2eeBackupErrUrlDownload' => 'فشل التنزيل، تحقق من الرابط والشبكة',
			'common.e2eeBackupErrUrlTimeout' => 'انتهت مهلة التنزيل، أعد المحاولة',
			'common.e2eeBackupErrUrlTls' => 'فشل الاتصال الآمن، تعذر التحقق من شهادة الخادم',
			'common.e2eeBackupErrUrlHttp' => 'أرجع الخادم خطأ',
			'common.e2eeBackupErrUrlEmpty' => 'أرجع الخادم محتوى فارغًا',
			'common.e2eeBackupErrUrlTooLarge' => 'الملف كبير جدًا (يتجاوز حد 10 ميجابايت)',
			'common.passwordEncryptFailed' => 'تعذّر تشفير كلمة المرور',
			'common.initConfigTimeout' => 'انتهت مهلة تحميل الإعدادات: تحقق من الشبكة أو حالة الخادم',
			'common.initConfigNetworkError' => ({required Object code}) => 'عطل شبكة أو عطل خادم (HTTP ${code})',
			'common.initConfigProtocolError' => 'خطأ في بروتوكول استجابة الخادم',
			'common.initConfigFetchFailed' => 'تعذّر تحميل الإعدادات، تحقق من الشبكة',
			'common.saveFailedRetry' => 'تعذّر الحفظ، أعد المحاولة',
			'common.downloadFileNotFound' => 'ملف التنزيل غير موجود، أعد المحاولة',
			'common.downloadHashRetrying' => ({required Object retry, required Object max}) => 'فشل التحقق من الملف، إعادة التنزيل (${retry}/${max})',
			'common.downloadHashFailed' => 'فشل التحقق من الملف عدة مرات، تحقق من الشبكة وأعد المحاولة',
			'common.buttonBackHome' => 'الرئيسية',
			'common.featureNotEnabled' => 'هذه الميزة غير مفعّلة',
			'common.featureDisabledName' => ({required Object name}) => 'ميزة ${name} غير مفعّلة وغير متاحة مؤقتاً',
			'common.imageLoadFailed' => 'تعذّر التحميل',
			'common.loadFailedWithError' => ({required Object error}) => 'تعذّر التحميل: ${error}',
			'common.webAudioNotSupported' => 'لا يدعم الويب تشغيل الرسائل الصوتية',
			_ => null,
		} ?? switch (path) {
			'common.e2eeKeyRecreationFailed' => ({required Object error}) => 'تعذّر إنشاء المفتاح: ${error}',
			'common.redPacket' => 'مغلف أحمر',
			'common.transfer' => 'تحويل',
			'common.withdraw' => 'سحب',
			'common.redPacketSend' => 'إرسال مغلف',
			'common.redPacketDetail' => 'تفاصيل المغلف',
			'common.transferSend' => 'تحويل أموال',
			'common.greetingDefault' => 'كل عام وأنتم بخير وازدهار',
			'common.transferAmountYuan' => ({required Object amount}) => 'مبلغ التحويل: ${amount} يوان',
			'common.insufficientBalance' => 'رصيد غير كافٍ',
			'common.withdrawSuccess' => 'تم السحب',
			'common.withdrawConfirm' => 'تأكيد السحب',
			'common.withdrawFeeNotice' => 'تُحدَّد الرسوم ووقت الوصول وفقاً للتسوية الفعلية',
			'common.withdrawAmountError' => 'أدخل مبلغاً لا يقل عن 0.01 يوان',
			'common.withdrawAccountEmpty' => 'أدخل حساب السحب',
			'common.withdrawMethod' => 'طريقة السحب',
			'common.withdrawAmountLabel' => 'مبلغ السحب',
			'common.withdrawAlipay' => 'Alipay',
			'common.withdrawWechat' => 'WeChat',
			'common.walletBalanceLabel' => ({required Object balance}) => 'رصيد المحفظة ￥${balance}',
			'common.withdrawAccountHintAlipay' => 'حساب السحب (البريد الإلكتروني أو رقم الهاتف)',
			'common.withdrawAccountHintWechat' => 'حساب السحب (معرّف WeChat)',
			'common.withdrawAlipayFormatError' => 'يرجى إدخال بريد إلكتروني أو رقم هاتف صحيح لـ Alipay',
			'common.withdrawWechatFormatError' => 'يرجى إدخال معرّف WeChat صحيح (6-20 حرفًا، يبدأ بحرف)',
			'common.withdrawConfirmAmount' => ({required Object amount}) => 'مبلغ السحب: ￥${amount}',
			'common.withdrawConfirmMethod' => ({required Object method}) => 'طريقة السحب: ${method}',
			'common.withdrawConfirmAccount' => ({required Object account}) => 'حساب السحب: ${account}',
			'common.showPassword' => 'إظهار كلمة المرور',
			'common.hidePassword' => 'إخفاء كلمة المرور',
			'common.turnOnFlashlight' => 'تشغيل الفلاش',
			'common.turnOffFlashlight' => 'إيقاف الفلاش',
			'common.pauseScan' => 'إيقاف المسح مؤقتًا',
			'common.resumeScan' => 'استئناف المسح',
			'common.enterFullscreen' => 'الدخول لوضع ملء الشاشة',
			'common.exitFullscreen' => 'الخروج من وضع ملء الشاشة',
			'common.developer' => 'مطوّر',
			'common.fontSizeOptionSmall' => 'صغير',
			'common.fontSizeOptionNormal' => 'قياسي',
			'common.fontSizeOptionMedium' => 'متوسط',
			'common.fontSizeOptionLarge' => 'كبير',
			'common.fontSizeOptionExtraLarge' => 'كبير جدًا',
			'common.fontSizeOptionHuge' => 'ضخم',
			'common.searchFailedRetry' => 'فشل البحث، يرجى المحاولة مرة أخرى',
			'common.searchDisabledTitle' => 'بحث الرسائل غير متاح',
			'common.searchDisabledByEncryption' => 'التشفير التام مُفعّل، لذا لا يستطيع الخادم قراءة رسائلك ولا يتوفر البحث في النص الكامل',
			'common.collectedVideoFormatIncorrectCannotFindVideoUri' => 'تنسيق الفيديو غير مدعوم، لا يمكن العثور على مقطع الفيديو',
			'common.amountMustPositive' => 'يجب أن يكون المبلغ أكبر من 0',
			'common.enterAmount' => 'يرجى إدخال المبلغ',
			'common.answer' => 'قبول',
			'common.declineCall' => 'رفض',
			'common.collapse' => 'طي',
			'common.expandFull' => 'توسيع',
			'common.minimize' => 'تصغير',
			'common.me' => 'أنا',
			'common.justNow' => 'الآن',
			'common.minutesAgo' => 'دقائق مضت',
			'common.hoursAgo' => 'ساعات مضت',
			'common.timeDaysShort' => ({required Object count}) => '${count}ي',
			'common.timeHoursShort' => ({required Object count}) => '${count}س',
			'common.timeMinutesShort' => ({required Object count}) => '${count}د',
			'common.timeNowShort' => 'الآن',
			'common.reconnecting' => 'الشبكة ضعيفة، جارٍ إعادة الاتصال…',
			'common.switchCamera' => 'تبديل الكاميرا',
			'common.noHistory' => 'لا يوجد سجل',
			'common.noNewRegisteredUsersTitle' => 'لا يوجد مستخدمون مسجلون جدد',
			'common.payReceiveSuccess' => 'تم استلام المبلغ بنجاح!',
			'common.purchaseConfirming' => 'جارٍ تأكيد الدفع، تحقق من حالة الطلب لاحقاً',
			'common.uploadPartialFailed' => ({required Object count}) => 'فشل رفع ${count} عنصراً',
			'common.momentsHasFailedUploads' => 'فشل رفع بعض الوسائط، أعد المحاولة أو أزلها ثم انشر',
			'common.f2fEnteringGroup' => ({required Object count}) => 'انضم ${count} أشخاص إلى الدردشة الجماعية',
			'common.f2fSecretCode' => 'الرمز السري',
			'common.complianceKeyChangedTitle' => 'تم تغيير مفتاح تدقيق الامتثال',
			'common.complianceKeyChangedActionConfirm' => 'تأكيد التدوير',
			'common.complianceKeyChangedActionKeep' => 'تأكيد لاحقاً',
			'common.complianceKeyChangedBody' => 'المفتاح العام لتدقيق الامتثال الصادر من الخادم لا يطابق القيمة المثبتة محلياً. إذا كان هذا تدويراً مقصوداً للمفتاح من المسؤول، فانقر على «تأكيد التدوير»؛ وإلا فلا تُكمل إرسال الرسائل المشفّرة، واتصل بالمسؤول للتحقق.',
			'common.e2eeErrPeerNotOnboarded' => 'لم يسجّل الطرف الآخر الدخول على أي جهاز بعد، فلا يمكن الإرسال المشفّر مؤقتاً؛ انتظر تسجيل دخوله ثم أعد المحاولة',
			'common.e2eeRecoveryKeyTitle' => 'مفتاح الاستعادة',
			'common.e2eeRecoveryKeyCopiedAutoClear' => ({required Object seconds}) => 'تم نسخ مفتاح الاستعادة، وسيُمسَح الحافظة تلقائياً بعد ${seconds} ثانية، يرجى حفظه سريعاً',
			'common.e2eeErrAttachmentSeal' => 'فشل تغليف المرفق المشفّر، ولم يتم تحميل الملف. حاول مرة أخرى لاحقاً',
			'common.e2eeErrForwardPlaintextTarget' => 'المحادثة الهدف ليست مشفرة من الطرف إلى الطرف، لا يمكن إعادة توجيه المرفق المشفر',
			'common.e2eeErrForwardUndecryptable' => 'تعذر فك تشفير المرفق المشفر الأصلي على هذا الجهاز، فشلت إعادة التوجيه',
			'common.e2eeRetryFailedMessages' => 'إعادة محاولة الرسائل التي فشل فك تشفيرها',
			'common.e2eeRetryFailedDone' => ({required Object count}) => 'تمت إعادة محاولة ${count} رسالة فشل فك تشفيرها',
			'common.e2eeRetryFailedNone' => 'لا توجد رسائل لإعادة المحاولة',
			'common.e2eeModeStandard' => 'الوضع القياسي',
			'common.e2eeModeCompliance' => 'تشفير الامتثال',
			'common.e2eeModeStrict' => 'التشفير من الطرف إلى الطرف',
			'common.e2eeRecoveryKeySaveNote' => 'احفظ مفتاح الاستعادة هذا فوراً (بلقطة شاشة أو في مدير كلمات المرور). عند نسيان عبارة المرور، فهو الدليل الوحيد لفك تشفير النسخة الاحتياطية؛ وإذا فُقد فلن يمكن استعادة النسخة الاحتياطية أبداً.',
			'common.e2eeUseRecoveryKey' => 'إنشاء مفتاح استعادة (دليل احتياطي عند نسيان عبارة المرور)',
			'common.initConfigDecryptFailed' => 'فشل فك تشفير الإعدادات: مفتاح الأمان في التطبيق لا يطابق الخادم، يرجى تحديث إصدار التطبيق أو الاتصال بالمسؤول',
			'common.voiceSttConverting' => 'جارٍ التعرف على الصوت...',
			'common.voiceSttNotConfigured' => 'ميزة التحويل إلى نص غير مهيأة بعد',
			'common.voiceSttPreviewTitle' => 'معاينة تحويل الصوت إلى نص',
			'common.redPacketBrand' => 'مغلف IMBoy الأحمر',
			'common.redPacketDialogTitle' => 'أرسلنا لك مغلفاً أحمر',
			'common.redPacketDialogSubtitle' => 'أطيب التمنيات، وكل عام وأنتم بخير',
			'common.redPacketView' => 'عرض المغلف',
			'common.redPacketTotalAmount' => 'المبلغ الإجمالي',
			'common.redPacketSingleAmount' => 'مبلغ المغلف الواحد',
			'common.redPacketCount' => 'عدد المغلفات',
			'common.redPacketCountUnit' => 'مغلف',
			'common.redPacketCountEmpty' => 'يرجى إدخال عدد المغلفات',
			'common.redPacketCountMin' => 'يجب أن يكون عدد المغلفات 1 على الأقل',
			'common.redPacketAmountTooSmall' => 'يجب أن يكون المبلغ الإجمالي على الأقل عدد المغلفات × 0.01 يوان',
			'common.redPacketGreetingLabel' => 'رسالة / تهنئة',
			'common.redPacketCurrentLucky' => 'الوضع الحالي: مغلف الحظ',
			'common.redPacketCurrentNormal' => 'الوضع الحالي: مغلف عادي',
			'common.redPacketSwitchToLucky' => 'التحويل إلى مغلف حظ',
			'common.redPacketSwitchToNormal' => 'التحويل إلى مغلف عادي',
			'common.redPacketStuffLucky' => 'إرسال مغلف حظ',
			'common.redPacketStuffNormal' => 'إرسال من المحفظة',
			'common.redPacketFetchError' => 'خطأ في جلب تفاصيل المغلف',
			'common.redPacketFetchFailed' => 'تعذّر جلب تفاصيل المغلف',
			'common.redPacketNotFound' => 'المغلف غير موجود أو محذوف',
			'common.redPacketReceiverLabel' => ({required Object uid}) => 'المستخدم: ${uid}',
			'common.transferAmountLabel' => 'مبلغ التحويل',
			'common.transferRemarkLabel' => 'ملاحظة التحويل',
			'common.transferDefaultRemark' => 'تحويل إلى صديق',
			'common.transferConfirm' => 'تأكيد التحويل',
			'common.transferMinAmountError' => 'الحد الأدنى لمبلغ التحويل هو 0.01 يوان',
			'common.transferPending' => 'في انتظار تأكيد الطرف الآخر',
			'common.transferAccepted' => 'تم الاستلام',
			'common.transferReceiving' => 'جارٍ استلام المبلغ...',
			'common.transferRefunded' => 'تمت الإعادة',
			'common.transferTapToReceive' => 'انقر للاستلام',
			'common.retry' => 'إعادة المحاولة',
			'common.retrying' => 'جارٍ إعادة المحاولة…',
			'common.denylistResultUnknown' => 'نتيجة العملية غير معروفة. تحقق أولاً من قائمة الحظر.',
			'common.denylistLocalNotSynced' => 'عالج الخادم الطلب، لكن الحالة المحلية غير متزامنة.',
			'common.friendConfirmResultUnknown' => 'نتيجة تأكيد الصداقة غير معروفة. تحقّق من حالة الصداقة أولاً.',
			'common.legacyUploadRecoveryTitle' => 'استعادة المرفق',
			'common.legacyUploadRecoveryBody' => 'سيبقى سجل الرفع الأصلي. تحقق من سجل المحادثة أولاً؛ إذا لم تُرسل الرسالة الأصلية فاختر ملفاً لإرسال رسالة جديدة.',
			'common.legacyUploadSelectOriginal' => 'اختيار ملف وإرسال رسالة جديدة',
			'common.legacyUploadOutboxCheck' => 'قد تكون الرسالة في قائمة الإرسال بالفعل. تحقق من سجل المحادثة قبل إعادة الإرسال.',
			'common.legacyUploadRecoveryMismatch' => 'الملف المحدد غير مطابق أو يتعذر الاستعادة.',
			'common.legacyUploadRecoveryContinues' => 'تمت استعادة المرفق؛ يجري استكمال الرسالة الأصلية.',
			'common.legacyUploadReturnToOriginalPage' => 'لم يكتمل الرفع. عُد إلى الصفحة الأصلية واختر الملف مجدداً ثم أرسله.',
			'common.f2fLocationRequired' => 'فعّل إذن الموقع وخدمات الموقع، ثم حاول مجددًا مع الأصدقاء القريبين.',
			'common.f2fMemberHint' => 'اضغط على صورة صديق لعرض ملفه الشخصي وإضافته.',
			'common.pleaseSelectLocation' => 'يرجى اختيار موقع',
			'common.myLocation' => 'موقعي',
			'common.searchConversations' => 'المحادثات',
			'common.webpageLoadProblem' => 'حدثت مشكلة أثناء تحميل محتوى الصفحة. يرجى إعادة المحاولة.',
			'common.webReadOnlySettingsHint' => 'للعرض فقط على الويب. يمكنك التعديل في التطبيق.',
			'common.legacyUploadCheckLocal' => 'التحقق من حالة الإرسال المحلية',
			'common.textTooLarge' => 'يتجاوز النص 64 KiB. عدّله وحاول مرة أخرى.',
			'common.e2eeBackupDeviceKeySyncPending' => 'تنبيه: لم يكتمل بعد مزامنة هوية الجهاز، وقد يتعذر على هذا الجهاز مؤقتًا فك تشفير الرسائل الجديدة؛ وستكتمل المزامنة تلقائيًا بعد تسجيل الدخول مجددًا',
			'common.e2eeBackupSetupBlockedToast' => 'أكمل إعداد النسخ الاحتياطي للمفاتيح أولًا',
			'common.e2eeBackupSetupBody' => 'فقط بعد تعيين عبارة الاسترداد ورفع النسخة الاحتياطية إلى السحابة يمكن استعادة سجل المحادثات المشفّر عند تغيير الجهاز أو إعادة التثبيت؛ وبدون نسخة احتياطية لن يمكن فك تشفير رسائل السجل على الجهاز الجديد.',
			'common.e2eeBackupSetupBusyHint' => 'جارٍ التشفير محليًا والرفع إلى السحابة، فانتظر قليلًا؛ وعند ضعف الشبكة يمكنك النقر على «لاحقًا» أدناه للتخطي',
			'common.e2eeBackupSetupLater' => 'لاحقًا (سيبقى التذكير عند التشغيل القادم)',
			'common.e2eeBackupSetupLaterConfirmBody' => 'بدون الإعداد، لن يمكن فك تشفير سجل المحادثات المشفّر هذا ولا استعادته بعد تغيير الجهاز أو إعادة التثبيت. وسيبقى التذكير عند التشغيل القادم.',
			'common.e2eeBackupSetupLaterConfirmLeave' => 'عدم الإعداد',
			'common.e2eeBackupSetupLaterConfirmStay' => 'متابعة الإعداد',
			'common.e2eeBackupSetupLaterConfirmTitle' => 'عدم إعداد النسخة الاحتياطية؟',
			'common.e2eeBackupSetupPostponedToast' => 'تم التأجيل، وسيتكرر التذكير عند التشغيل القادم',
			'common.e2eeBackupSetupPwdHint' => 'اختر عبارة الاسترداد بنفسك، أو انقر أدناه لتوليد مفتاح استرداد عشوائي',
			'common.e2eeBackupSetupPwdTooShort' => 'يجب ألا تقل العبارة عن 8 خانات',
			'common.e2eeBackupSetupSavedNote' => 'حُفظت عبارة الاسترداد في وحدة التخزين الآمنة على هذا الجهاز؛ وعند تغيّر المفاتيح لاحقًا سيُعاد رفع النسخة الاحتياطية بها تلقائيًا دون إعادة إدخال.',
			'common.e2eeBackupSetupSubmit' => 'إكمال ورفع النسخة الاحتياطية إلى السحابة',
			'common.e2eeBackupSetupTimeoutToast' => 'انتهت مهلة الرفع، فتحقق من الشبكة ثم أعد المحاولة أو أعد الإعداد لاحقًا',
			'common.e2eeBackupSetupTitle' => 'احمِ سجلّك المشفّر',
			'common.e2eeBackupSetupUploading' => 'جارٍ الرفع…',
			'common.e2eeBackupSetupWeakHint' => 'العبارة قصيرة، ويُنصح بـ 12 خانة فأكثر، أو انقر «توليد مفتاح استرداد» أدناه لاستخدام مفتاح عشوائي',
			'common.attachmentRecoveryUnavailable' => 'تعذرت استعادة المرفق الأصلي. تم الاحتفاظ بالمهمة.',
			'common.attachmentRecoveryContinue' => 'استعادة المرفق المحدد',
			'common.attachmentRecoveryCheckSubmission' => 'تحقق مما إذا كان قد تم الإرسال في الصفحة الأصلية.',
			'common.attachmentRecoveryReselect' => 'اختر الملف مجددًا في الصفحة الأصلية.',
			'complaint.complaint' => 'شكوى',
			'complaint.e2eeConsentTitle' => 'تقديم دليل مشفّر',
			'complaint.e2eeConsentBody' => 'هذه الرسالة مشفّرة من الطرف إلى الطرف ولا يمكن للخادم الاطلاع على محتواها. سيكشف تقديم مقتطف النص محتوى الرسالة المحدد للمشرفين لمراجعة البلاغ. هل توافق؟',
			'complaint.e2eeConsentSubmit' => 'أوافق وأرسل الدليل',
			'complaint.e2eeConsentDecline' => 'الإبلاغ فقط (بدون محتوى)',
			'complaintReason.spam' => 'رسائل مزعجة',
			'complaintReason.harassment' => 'مضايقة',
			'complaintReason.inappropriate' => 'محتوى غير لائق',
			'complaintReason.other' => 'أخرى',
			'contact.blocked' => 'تم الحظر',
			'contact.applyChanges' => 'يرجى إعادة تشغيل التطبيق لتطبيق التغييرات',
			'contact.inputNewTag' => 'أدخل علامة جديدة...',
			'contact.denylist' => 'القائمة السوداء',
			'contact.denylistEmpty' => 'القائمة السوداء فارغة',
			'contact.favoriteGroupTagsEtc' => 'الأسماء وأسماء المجموعات والعلامات المفضلة',
			'contact.newFriend' => 'صديق جديد',
			'contact.recommendToFriend' => 'التوصية به للأصدقاء',
			'contact.remark' => 'ملاحظة',
			'contact.remarksTags' => 'ملاحظات وعلامات',
			'contact.selectAGroup' => 'اختيار مجموعة',
			'contact.selectFriends' => 'اختيار الأصدقاء',
			'contact.tags' => 'العلامات',
			'contact.suggestedTags' => 'علامات مقترحة',
			'contact.pleaseEnterRemark' => 'يرجى إدخال الملاحظة',
			'contact.enterRemark' => 'يرجى إدخال الملاحظة',
			'contact.pleaseEnterTags' => 'يرجى إدخال العلامات',
			'contact.momentsVisibilityFriends' => 'الأصدقاء فقط',
			'contact.tagLengthExceeded' => ({required Object param}) => 'لا يمكن أن يتجاوز طول العلامة ${param} حرف',
			'contact.maxTagsExceeded' => ({required Object param}) => 'يمكنك إضافة ${param} علامات كحد أقصى',
			'contact.selectedTags' => ({required Object param, required Object max}) => 'العلامات المحددة (${param}/${max})',
			'contact.friendRequestSent' => 'تم الإرسال',
			'contact.channelMaxTagsCount' => 'يمكنك إضافة 8 وسوم كحد أقصى',
			'contact.tagInputHint' => 'أدخل وسماً...',
			'customerService.entryTitle' => 'مساحة عمل الدعم',
			'customerService.entrySubtitle' => 'استلم المحادثات المنتظرة وعالجها',
			'customerService.title' => 'مساحة عمل الدعم',
			'customerService.tabQueued' => 'منتظرة',
			'customerService.tabActive' => 'قيد المعالجة',
			'customerService.tabClosed' => 'مغلقة',
			'customerService.countUnavailable' => '--',
			'customerService.orgSelectorLabel' => 'المؤسسة',
			'customerService.noSeatTitle' => 'لا يوجد مقعد متاح',
			'customerService.noSeatHint' => 'ليس لديك مقعد دعم مُفعّل. تواصل مع مسؤول مؤسستك لتفعيله',
			'customerService.waitingJustNow' => 'الآن',
			'customerService.waitingMinutes' => ({required Object n}) => '${n} د',
			'customerService.waitingHoursMinutes' => ({required Object h, required Object m}) => '${h} س ${m} د',
			'customerService.waitingDaysHours' => ({required Object d, required Object h}) => '${d} ي ${h} س',
			'customerService.sourceWidget' => 'الويب',
			'customerService.sourceLabel' => 'المصدر',
			'customerService.queuedEmptyTitle' => 'لا توجد محادثات منتظرة',
			'customerService.queuedEmptyHint' => 'اسحب للتحديث، وستظهر المحادثات الجديدة هنا',
			'customerService.loadingMore' => 'جارٍ تحميل المزيد…',
			'customerService.loadMoreFailed' => 'فشل تحميل المزيد. اسحب لأعلى لإعادة المحاولة',
			'customerService.noMore' => 'لا مزيد من المحادثات',
			'customerService.claimAction' => 'استلام',
			'customerService.claimSuccess' => 'تم الاستلام',
			'customerService.claimConflict' => 'قام مقعد آخر باستلام هذه المحادثة أو تغيّرت حالتها. تم تحديث قائمة الانتظار',
			'customerService.claimOffboardingRequired' => 'جارٍ تسليم المهام عند المغادرة؛ لا يمكن الاستلام حاليًا',
			'customerService.claimForbidden' => 'المقعد موقوف؛ لا يمكن الاستلام حاليًا',
			'customerService.claimFailed' => 'فشل الاستلام. حاول مجددًا لاحقًا',
			'customerService.seatAtCapacity' => 'بلغ المقعد حده الأقصى (وصل عدد المحادثات النشطة إلى الحد). أغلق محادثة نشطة أو اطلب من المسؤول رفع السعة',
			'customerService.activeEmptyTitle' => 'لا توجد محادثات قيد المعالجة',
			'customerService.activeEmptyHint' => 'استلم محادثة من قائمة الانتظار وستظهر هنا',
			'customerService.closedEmptyTitle' => 'لا توجد محادثات مغلقة',
			'customerService.closedEmptyHint' => 'تُؤرشف المحادثات المغلقة هنا',
			'customerService.loadFailedTitle' => 'فشل التحميل',
			'customerService.offlineHint' => 'الشبكة غير متاحة. تحقق من الاتصال ثم أعد المحاولة',
			'customerService.seatSuspendedNotice' => 'المقعد موقوف؛ قائمة الانتظار للعرض فقط',
			'customerService.sessionTitle' => 'محادثة الدعم',
			'customerService.channelUnavailable' => 'قناة الرسائل غير متاحة مؤقتًا، بانتظار اكتمال ربط الجلسة من الخادم',
			'customerService.visitorLabel' => 'العميل',
			'customerService.seatLabel' => 'المندوب',
			'customerService.inputHint' => 'اكتب الرد…',
			'customerService.attachAction' => 'مرفق',
			'customerService.attachUploaded' => 'تم رفع المرفق',
			'customerService.attachPreviewTitle' => 'معاينة المرفق (قناة المؤسسة الآمنة)',
			'customerService.attachUnnamedFile' => 'مرفق',
			'customerService.attachStatusUnavailable' => ({required Object size}) => 'غير متاح · ${size}',
			'customerService.attachUnsupportedType' => 'نوع الملف غير مدعوم. اختر ملفًا آخر',
			'customerService.attachBinaryNoPreview' => 'محتوى ثنائي، المعاينة غير متاحة',
			'customerService.transferAction' => 'تحويل',
			'customerService.transferTitle' => 'تحويل إلى مندوب في نفس المؤسسة',
			'customerService.transferEmpty' => 'لا توجد مقاعد دعم قابلة للتحويل في المؤسسة',
			'customerService.targetAvailable' => 'متاح',
			'customerService.targetBusy' => 'مشغول',
			'customerService.transferConfirmTitle' => 'تأكيد التحويل',
			'customerService.transferConfirmBody' => ({required Object name}) => 'تحويل المحادثة الحالية إلى ${name}؟ لن تتولاها بعد التحويل.',
			'customerService.transferSuccess' => 'تم التحويل',
			'customerService.transferConflict' => 'تغيّرت حالة المحادثة. حدّث وتحقق ثم أكّد من جديد.',
			'customerService.transferFailed' => 'فشل التحويل. حاول مجددًا لاحقًا',
			'customerService.closeAction' => 'إغلاق المحادثة',
			'customerService.closeTitle' => 'تأكيد الإغلاق',
			'customerService.closeBody' => 'بعد الإغلاق سيُدعى العميل إلى التقييم وتصبح المحادثة للقراءة فقط.',
			'customerService.closeReasonLabel' => 'السبب (اختياري)',
			'customerService.closeReasonTooLong' => ({required Object max}) => 'لا يمكن أن يتجاوز السبب ${max} حرفًا',
			'customerService.closeSuccess' => 'أُغلقت المحادثة',
			'customerService.closeConflict' => 'تغيّرت حالة المحادثة. حدّث وتحقق ثم أكّد من جديد.',
			'customerService.closeFailed' => 'فشل الإغلاق. حاول مجددًا لاحقًا',
			'customerService.waitingRatingTitle' => 'مغلقة — بانتظار تقييم العميل',
			'customerService.ratedTitle' => 'أكمل العميل تقييم هذه المحادثة',
			'customerService.ratingScoreLabel' => ({required Object score}) => 'تقييم العميل: ${score} نجوم',
			'customerService.ratingUnknownTitle' => 'حالة التقييم غير معروفة',
			'customerService.ratingTimeLabel' => ({required Object time}) => 'وقت التقييم: ${time}',
			'customerService.readOnlySuspended' => 'المقعد موقوف؛ قناة الرسائل للقراءة فقط وتوقّف الاستلام والإرسال في الخلفية',
			'customerService.offboardingRequired' => 'جارٍ تسليم المهام عند المغادرة؛ حُوّلت المعالجة وهذه المحادثة للقراءة فقط',
			'customerService.closedReadonly' => 'المحادثة مغلقة، والمحتوى للعرض فقط',
			'customerService.ratedReadonly' => 'المحادثة مكتملة بالتقييم، والمحتوى للعرض فقط',
			'customerService.sendFailed' => 'فشل الإرسال. حاول مجددًا لاحقًا',
			'customerService.sendConflict' => 'تغيّرت حالة الجلسة؛ حُدّثت أحدث حالة لك',
			'customerService.attachUploadFailed' => 'فشل رفع المرفق. أعد المحاولة',
			'customerService.transferredAway' => 'حُوّلت هذه المحادثة إلى مندوب آخر وهي للقراءة فقط لديك',
			'customerService.presenceMenuLabel' => 'حالة المندوب',
			'customerService.presenceUnavailable' => 'الحالة غير متاحة',
			'customerService.seatDisabledNotice' => 'المقعد متوقف',
			'customerService.presenceStatusOnline' => 'متصل',
			'customerService.presenceStatusAway' => 'بعيد',
			'customerService.presenceStatusBusy' => 'مشغول',
			'customerService.presenceStatusOffline' => 'غير متصل',
			'customerService.presenceAwayAction' => 'تعيين كبعيد',
			'customerService.presenceResumeAction' => 'استئناف الوضع التلقائي',
			'customerService.presenceCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} محادثة',
			'customerService.unreadBadgeLabel' => ({required Object n}) => '${n} غير مقروءة',
			'customerService.actionDraftWarning' => 'توجد مسودة غير مُرسلة؛ تأكيد هذا الإجراء لا يرسلها.',
			'customerService.actionSendingWarning' => 'رسالة قيد الإرسال؛ انتظر الحالة النهائية وتحقق قبل التأكيد.',
			'customerService.actionUploadingWarning' => 'مرفق قيد الرفع؛ انتظر الحالة النهائية وتحقق قبل التأكيد.',
			'customerService.actionUnconfirmedWarning' => 'لا تزال هناك رسائل غير مؤكدة؛ تحقق من نتائجها أولًا، فلا يمكن تنفيذ إجراءات الجلسة حاليًا.',
			'customerService.attachSave' => 'حفظ الملف',
			'customerService.attachSaved' => 'تم حفظ الملف',
			'customerService.attachSaveFailed' => 'فشل الحفظ. يمكنك إعادة المحاولة.',
			'customerService.attachPreparing' => 'جارٍ تحضير المرفق',
			'customerService.attachPresigning' => 'جارٍ طلب إذن الرفع',
			'customerService.attachUploading' => ({required Object sent, required Object total}) => 'جارٍ رفع البايتات: ${sent} / ${total}',
			'customerService.attachConfirming' => 'جارٍ تأكيد الملف المرفوع',
			'customerService.attachCancelled' => 'أُلغي المرفق قبل بدء الرفع',
			'customerService.attachUnknown' => 'نتيجة الرفع لم تُؤكد بالكامل. لم تُجرَ إعادة محاولة تلقائية ولم تُرسل أي رسالة.',
			'customerService.attachRetry' => 'إعادة محاولة رفع المرفق',
			'customerService.attachCancel' => 'إيقاف خطوات الرفع التالية',
			'customerService.attachTooLarge' => 'يجب ألا يكون المرفق فارغًا وألا يتجاوز 25 ميبيبايت.',
			'customerService.attachPreviewTruncated' => 'يُعرض جزء من النص فقط؛ ويحتفظ الملف المحفوظ بالمحتوى الكامل.',
			'customerService.attachUploadedNotSent' => 'رُفع المرفق لكن نتيجة إرسال الرسالة لم تُؤكد بعد. تحقق من نتيجة الإرسال ولا تُعد الرفع.',
			'customerService.attachUploadStopped' => 'لم يكتمل رفع المرفق وأُوقفت الخطوات التالية. تحقق من الأذونات وحالة الجلسة ثم اختر الملف من جديد.',
			'customerService.newMessagesJump' => 'رسائل جديدة · الانتقال إلى الأحدث',
			'customerService.governance.title' => 'حوكمة الدعم',
			'customerService.governance.scopeNote' => 'هذه واجهة حوكمة المؤسسة (owner/admin)؛ وقرار 403 من الخادم هو الفصل النهائي في الصلاحيات.',
			'customerService.governance.limitCardTitle' => 'حصة المقاعد',
			'customerService.governance.limitUnlimited' => 'غير محدود',
			'customerService.governance.limitValueLabel' => ({required Object used, required Object limit}) => '${used}/${limit} مقعدًا',
			'customerService.governance.limitAtCapacity' => 'بلغت الحد',
			'customerService.governance.limitAdjustAction' => 'تعديل الحصة',
			'customerService.governance.limitAdjustTitle' => 'تعديل حصة المقاعد',
			'customerService.governance.limitInputLabel' => 'حد المقاعد (عدد صحيح موجب، فارغ = بلا حد)',
			'customerService.governance.limitClearAction' => 'إزالة الحد (بلا حد)',
			'customerService.governance.limitInvalidInput' => 'أدخل عددًا صحيحًا موجبًا',
			'customerService.governance.limitSaved' => 'حُدّثت الحصة',
			'customerService.governance.seatsSectionTitle' => 'المقاعد',
			'customerService.governance.seatsEmpty' => 'لا توجد مقاعد بعد',
			'customerService.governance.seatEnabledBadge' => 'مُفعّل',
			'customerService.governance.seatSuspendedBadge' => 'موقوف',
			'customerService.governance.seatIdentityLabel' => ({required Object identity}) => 'مقعد ${identity}',
			'customerService.governance.seatCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} محادثة',
			'customerService.governance.seatLoadMore' => 'تحميل المزيد',
			'customerService.governance.suspendAction' => 'إيقاف المقعد',
			'customerService.governance.resumeAction' => 'تفعيل المقعد',
			'customerService.governance.suspendConfirmTitle' => 'إيقاف هذا المقعد؟',
			'customerService.governance.suspendConfirmBody' => 'لا يمكن للمقاعد الموقوفة استلام محادثات جديدة؛ والمحادثات الجارية لا تتأثر ويمكن التفعيل في أي وقت.',
			'customerService.governance.actionDone' => 'نُفّذ الإجراء',
			'customerService.governance.actionFailed' => 'فشل الإجراء. حاول مجددًا لاحقًا',
			'customerService.governance.errorForbidden' => 'لا توجد صلاحية حوكمة: حوكمة الدعم متاحة لمالك المؤسسة ومسؤوليها فقط',
			'customerService.governance.errorNoDefaultWorkspace' => 'لم تُعيَّن مساحة عمل افتراضية للمؤسسة؛ فلا يمكن تحديد نطاق حوكمة الدعم',
			'customerService.governance.errorLoadFailed' => 'فشل التحميل',
			'customerService.governance.errorWithCode' => ({required Object msg, required Object code}) => '${msg} (الرمز ${code})',
			'customerService.governance.seatLimitExceededHint' => ({required Object used, required Object limit}) => 'امتلأت حصة المقاعد: المستخدم ${used}/${limit}، ولا يمكن إضافة مقاعد (seat_limit_exceeded)',
			'customerService.governance.retry' => 'إعادة المحاولة',
			'discovery.findNearbyPeople' => 'البحث عن أشخاص قريبين',
			'discovery.moment' => 'اللحظات',
			'discovery.nearbyPeopleExplain' => 'يمكن للمستخدمين القريبين عرض ملفك الشخصي وإرسال رسائل إليك. قد يساعدك هذا في العثور على أصدقاء جدد، لكنه قد يجذب أيضاً الكثير من الاهتمام. يمكنك إيقاف مشاركة ملفك الشخصي في أي وقت.\nرقم هاتفك سيتم إخفاؤه.',
			'discovery.peopleNearby' => 'أشخاص قريبون',
			'discovery.scanResult' => 'نتيجة المسح',
			'discovery.myChannels' => 'قنواتي',
			'discovery.otherUsersCanFindMe' => 'يمكن للمستخدمين الآخرين العثور علي من خلال البحث',
			'discovery.momentsDenyUidsLabel' => 'قائمة UID المخفي عنهم (مفصولة بفواصل)',
			'discovery.moments' => 'اللحظات',
			'discovery.momentsWriteComment' => 'اكتب تعليقاً...',
			'discovery.momentsVisibility' => 'الظهور',
			'discovery.momentsVisibilityPublic' => 'عام',
			'discovery.momentsVisibilityPartial' => 'بعض الأشخاص',
			'discovery.momentsVisibilityExclude' => 'إخفاء عن...',
			'discovery.momentsDraftRestored' => 'تمت استعادة المسودة الأخيرة',
			'discovery.momentsFeedStale' => 'خطأ في الشبكة، يتم عرض المحتوى المخزّن مؤقتاً',
			'discovery.momentActionLike' => 'إعجاب',
			'discovery.momentActionCancelLike' => 'إلغاء الإعجاب',
			'discovery.momentActionComment' => 'تعليق',
			'discovery.momentActionDelete' => 'حذف',
			'discovery.momentActionReport' => 'إبلاغ',
			'discovery.momentActionCancel' => 'إلغاء',
			'discovery.momentLikedBy' => ({required Object names}) => 'أعجب ${names}',
			'discovery.momentAndOthersLiked' => ({required Object names, required Object count}) => '${names} و${count} آخرون أعجبوا',
			'discovery.momentContentPlaceholder' => 'بماذا تفكر...',
			'discovery.momentShowFull' => 'عرض الكل',
			'discovery.momentCollapse' => 'طي',
			'discovery.momentsDraftKeepTitle' => 'حفظ المسودة؟',
			'discovery.momentsDraftKeepMessage' => 'يمكنك المتابعة في المرة القادمة',
			'discovery.momentsDraftDiscard' => 'عدم الحفظ',
			'discovery.momentsDraftKeep' => 'حفظ',
			'discovery.openChannel' => 'فتح القناة',
			'discovery.paidChannelLocked' => 'محتوى القناة المدفوعة مقفل',
			'discovery.webQRScanned' => 'تم المسح',
			'discovery.momentActionMore' => 'المزيد من الإجراءات',
			'discovery.momentLikesCountOnly' => ({required Object count}) => '${count} أعجبوا',
			'discovery.momentLocation' => 'الموقع الحالي',
			'discovery.momentLocationNone' => 'عدم عرض الموقع',
			'discovery.momentAtWho' => 'من تريد تنبيهه؟',
			'discovery.momentAtReminded' => ({required Object name}) => 'نبّهت ${name}',
			'discovery.momentAtRemindedMore' => ({required Object name, required Object count}) => 'نبّهت ${name} و${count} آخرين',
			'discovery.momentAtCount' => ({required Object count}) => '${count} أشخاص',
			'enterpriseAnnouncements.title' => 'إعلانات المؤسسة',
			'enterpriseAnnouncements.nextPage' => 'الصفحة التالية',
			'enterpriseApp.title' => 'تطبيق المؤسسة',
			'enterpriseApp.badgeAppDelegated' => 'أرسله التطبيق',
			'enterpriseApp.badgeHumanDelegated' => 'شخص عبر التطبيق',
			'enterpriseApp.badgeSystemSent' => 'إشعار النظام',
			'enterpriseApp.originTitle' => 'مصدر الرسالة',
			'enterpriseApp.originSenderApplication' => 'أرسله التطبيق (Application)',
			'enterpriseApp.originSenderHuman' => 'أُرسلت نيابة عن شخص (Human sender)',
			'enterpriseApp.originSenderSystem' => 'أرسله النظام (System)',
			'enterpriseApp.originApplicationId' => ({required Object id}) => 'التطبيق المصدر ${id}',
			'enterpriseApp.originSystemId' => ({required Object id}) => 'النظام المصدر ${id}',
			'enterpriseApp.originHosted' => 'مستضاف لدى المؤسسة (ليس محادثة شخصية)',
			'enterpriseApp.originLabelSender' => 'مصدر المرسل',
			'enterpriseApp.originLabelEncryption' => 'التشفير',
			'enterpriseApp.originNonE2ee' => 'غير مشفّر من الطرف إلى الطرف',
			'enterpriseApp.originE2ee' => 'مشفّر من الطرف إلى الطرف (شخص مباشرة)',
			'enterpriseApp.originMismatchTitle' => 'مصدر غير متسق',
			'enterpriseApp.originMismatchHint' => 'تحمل هذه الرسالة مصدر تطبيق مؤسسي وحمولة مشفّرة من الطرف إلى الطرف في الوقت نفسه. تُعرض كرسالة مؤسسية غير مشفّرة، ولا تُعتبر رسالة مشفّرة أرسلها شخص مباشرة.',
			'enterpriseApp.originUnrecognized' => 'علامة المصدر غير معروفة؛ تُعرض كغير مشفّرة',
			'enterpriseApp.actionDetails' => 'التفاصيل',
			'enterpriseApp.cardLinkBadge' => 'بطاقة رابط',
			'enterpriseApp.cardLinkOpen' => 'فتح الرابط',
			'enterpriseApp.cardActionBadge' => 'بطاقة إجراء',
			'enterpriseApp.cardActionOpen' => 'تنفيذ الإجراء',
			'enterpriseApp.cardActionUnavailable' => 'لا يوجد إجراء قابل للتنفيذ بعد',
			'enterpriseApp.cardPayloadInvalid' => 'محتوى البطاقة غير متاح',
			'enterpriseApp.groupTitle' => 'مجموعة المؤسسة',
			'enterpriseApp.groupArchivedBadge' => 'مؤرشفة',
			'enterpriseApp.groupActionArchive' => 'أرشفة',
			'enterpriseApp.groupArchiveTitle' => 'أرشفة مجموعة المؤسسة',
			'enterpriseApp.groupArchiveHint' => 'الأرشفة أحادية الاتجاه: تصبح المجموعة غير مرئية لجميع واجهات المؤسسة ولا يمكن استعادتها.',
			'enterpriseApp.groupActionRename' => 'تغيير اسم المجموعة',
			'enterpriseApp.groupRenameHint' => 'اسم المجموعة الجديد',
			'enterpriseApp.groupMembersTitle' => 'الأعضاء والأدوار',
			'enterpriseApp.groupRoleMember' => 'عضو',
			'enterpriseApp.groupRoleGuest' => 'ضيف',
			'enterpriseApp.groupRoleAdmin' => 'مسؤول',
			'enterpriseApp.groupRoleOwner' => 'المالك',
			'enterpriseApp.groupRoleViceOwner' => 'نائب المالك',
			'enterpriseApp.groupRoleOwnerLocked' => 'لا يمكن تغيير دور المالك ولا منحه عبر التطبيق',
			'enterpriseApp.groupOverLimit' => 'عدد الأعضاء يتجاوز حد الصفحة؛ تم إيقاف التحميل',
			'enterpriseApp.groupEmpty' => 'لا توجد مجموعات مؤسسة',
			'enterpriseApp.directoryTitle' => 'بحث الأعضاء',
			'enterpriseApp.directoryHint' => 'البحث بالاسم أو الرقم الوظيفي',
			'enterpriseApp.directoryEmpty' => 'لا يوجد أعضاء مطابقون',
			'enterpriseApp.directoryBounded' => 'دليل محدود: صفحات فقط، بلا تصدير كامل',
			'enterpriseApp.directoryLoadMore' => 'تحميل المزيد',
			'enterpriseApp.directoryEnd' => 'نهاية القائمة',
			'enterpriseApp.retentionTitle' => 'استبقاء المرفقات',
			'enterpriseApp.retentionUntil' => ({required Object time}) => 'يبقى حتى ${time}',
			'enterpriseApp.holdNone' => 'غير موقوف',
			'enterpriseApp.holdHeld' => 'موقوف',
			'enterpriseApp.holdReason' => ({required Object reason}) => 'سبب الإيقاف: ${reason}',
			'enterpriseApp.purgeLive' => 'غير محذوف',
			'enterpriseApp.purgePurged' => 'محذوف',
			'enterpriseApp.retentionNoDelete' => 'لا يمكن حذف سجلات الحوكمة',
			'enterpriseApp.retentionExtendOnly' => 'يمكن تمديد مدة الاستبقاء فقط، ولا يمكن تقصيرها',
			'enterpriseApp.purgeBlockedHold' => 'الإيقاف سارٍ؛ الحذف ممنوع',
			'enterpriseApp.purgeBlockedRetention' => 'لم تنتهِ مدة الاستبقاء؛ الحذف ممنوع',
			'enterpriseApp.purgeBlockedPurged' => 'محذوف بالفعل؛ لا يمكن التراجع',
			'enterpriseApp.actionRetry' => 'إعادة المحاولة',
			'enterpriseApp.actionSignIn' => 'تسجيل الدخول من جديد',
			'enterpriseApp.error400Title' => 'الطلب مرفوض',
			'enterpriseApp.error400Hint' => 'المحتوى المُرسل غير مقبول. راجعه ثم أعد المحاولة.',
			'enterpriseApp.error401Title' => 'انتهت صلاحية تسجيل الدخول',
			'enterpriseApp.error401Hint' => 'سجّل الدخول من جديد ثم أعد المحاولة.',
			'enterpriseApp.error403Title' => 'التطبيق معطّل',
			'enterpriseApp.error403Hint' => 'هذا التطبيق أو مؤسسته معطّلة. تواصل مع مسؤول المؤسسة.',
			'enterpriseApp.error403ScopeTitle' => 'نطاق الصلاحيات غير كافٍ',
			'enterpriseApp.error403ScopeHint' => 'بيانات الاعتماد الحالية لا تملك النطاق المطلوب لهذه العملية.',
			'enterpriseApp.error403BoundaryTitle' => 'خارج حدود المؤسسة',
			'enterpriseApp.error403BoundaryHint' => 'هذا المورد لا ينتمي إلى مؤسسة التطبيق الحالي أو مساحة عمله.',
			'enterpriseApp.error404Title' => 'المورد غير موجود',
			'enterpriseApp.error404Hint' => 'المورد غير موجود أو خارج نطاق مؤسستك المتاح.',
			'enterpriseApp.error409Title' => 'تعارض في العملية',
			'enterpriseApp.error409Hint' => 'إرسال مكرر أو تغيّرت الحالة. حدِّث ثم أعد المحاولة.',
			'enterpriseApp.error422IdentityTitle' => 'الهوية غير مرتبطة',
			'enterpriseApp.error422IdentityHint' => 'هذا العضو لم تُربط به هوية مؤسسية خارجية بعد. اربطها أولًا.',
			'enterpriseApp.error429Title' => 'طلبات كثيرة جدًا',
			'enterpriseApp.error429Hint' => 'تم بلوغ حد معدّل واجهة المؤسسة. أعد المحاولة لاحقًا.',
			'enterpriseApp.error500Title' => 'خطأ داخلي في الخدمة',
			'enterpriseApp.error500Hint' => 'الخدمة غير مستقرة مؤقتًا. أعد المحاولة لاحقًا.',
			'enterpriseApp.error503Title' => 'الخدمة غير متاحة',
			'enterpriseApp.error503Hint' => 'بوابة أمان خدمة المؤسسة مغلقة. أعد المحاولة لاحقًا.',
			'enterpriseApp.errorUnboundTitle' => 'لم تُربط قناة مؤسسية في هذا الإصدار',
			'enterpriseApp.errorUnboundHint' => 'تتطلب واجهات حوكمة المؤسسة بيانات اعتماد Root على مستوى النظام، وهي لا تُضمَّن في العميل أبدًا. اطلب من مسؤول النشر ربط قناة.',
			'enterpriseApp.errorNetworkTitle' => 'الشبكة غير متاحة',
			'enterpriseApp.errorNetworkHint' => 'تحقق من الاتصال ثم أعد المحاولة.',
			'enterpriseApp.errorUnknownTitle' => 'نتيجة غير معروفة',
			'enterpriseApp.errorUnknownHint' => 'أعادت الخدمة نتيجة غير معروفة. أعد المحاولة لاحقًا.',
			'enterpriseOa.title' => 'OA',
			'enterpriseOa.statusLoading' => 'جارٍ الاتصال بمساحة العمل المؤسسية…',
			'enterpriseOa.statusErrorTitle' => 'تعذّر تحميل OA',
			'enterpriseOa.statusErrorHint' => 'خطأ في الشبكة أو الخدمة غير متاحة مؤقتًا. حاول مرة أخرى لاحقًا.',
			'enterpriseOa.statusExpiredTitle' => 'انتهت صلاحية تسجيل الدخول',
			'enterpriseOa.statusExpiredHint' => 'انتهت صلاحية رمز تسجيل الدخول الموحّد لـ OA أو تم استخدامه بالفعل. يرجى تسجيل الدخول مرة أخرى.',
			'enterpriseOa.statusLoggedOutTitle' => 'تم تسجيل الخروج من OA',
			'enterpriseOa.statusLoggedOutHint' => 'انتهت جلسة OA. يلزم تسجيل دخول موحّد جديد.',
			'enterpriseOa.statusMismatchTitle' => 'تم حظر الانتقال خارج OA المؤسسي',
			'enterpriseOa.statusMismatchHint' => 'تم اكتشاف انتقال إلى عنوان غير مصرّح به. تم إيقاف التحميل لحماية حسابك.',
			'enterpriseOa.statusMismatchBlockedHost' => ({required Object host}) => 'محظور: ${host}',
			'enterpriseOa.statusOa401Title' => 'جلسة OA غير مصرّح بها',
			'enterpriseOa.statusOa401Hint' => 'أرجعت خدمة OA خطأ عدم التصريح. يرجى تسجيل الدخول مرة أخرى.',
			'enterpriseOa.actionRetry' => 'إعادة المحاولة',
			'enterpriseOa.actionRestartSso' => 'تسجيل الدخول مرة أخرى',
			'enterpriseOa.webviewSlotHint' => 'حاوية صفحة OA (التكامل في W3)',
			'enterpriseOa.badgeDelegated' => 'عبر OA',
			'enterpriseOa.markerNoE2ee' => 'مستضاف مؤسسيًا · بدون تشفير طرف إلى طرف',
			'enterpriseOa.senderVia' => ({required Object origin}) => 'أُرسل عبر ${origin}',
			'enterpriseOa.ssoIssuing' => 'جارٍ طلب رمز تسجيل الدخول الموحد…',
			'enterpriseOa.ssoCountdown' => ({required Object seconds}) => 'الرمز صالح لمدة ${seconds} ثانية. يرجى تسجيل الدخول قريبًا.',
			'enterpriseOa.workbenchTitle' => 'مساحة العمل',
			'enterpriseOa.inboundTitle' => 'تسجيل الدخول بهوية OA',
			'enterpriseOa.startInbound' => 'التحقق من الهوية عبر OA',
			'enterpriseOa.accountChoice' => 'اربط حساب IMBoy موجوداً أو اختر صراحة إنشاء حساب جديد.',
			'enterpriseOa.confirmLink' => 'تأكيد ربط الحساب الحالي',
			'enterpriseOa.useExistingAccount' => 'الدخول إلى حساب IMBoy موجود',
			'enterpriseOa.confirmCreate' => 'تأكيد إنشاء حساب IMBoy جديد',
			'enterpriseOa.apps' => 'التطبيقات',
			'enterpriseOa.ssoInboundTitle' => 'تسجيل الدخول بحساب جهة خارجية',
			'enterpriseOa.ssoStartInbound' => 'تسجيل الدخول باستخدام حساب مؤسستك',
			'error.restartRequired' => 'إعادة تشغيل مطلوبة',
			'error.pleaseCheckNetwork' => 'يرجى التحقق من إعدادات الشبكة الخاصة بك.',
			'error.networkTroubleshootingStep1' => '1. افتح إعدادات الهاتف وقم بإبقاء مفتاح Wi-Fi قيد التشغيل.',
			'error.networkTroubleshootingStep2' => '2. افتح إعدادات الهاتف - عام - بيانات الهاتف المحمول، وقم بإبقاء مفتاح بيانات الهاتف المحمول قيد التشغيل.',
			'error.networkTroubleshootingStep3' => '3. إذا كنت لا تزال غير قادر على الاتصال بالشبكة، يرجى التحقق مما إذا كان Wi-Fi المتصل بالهاتف متصلاً بالإنترنت أو استشارة مشغل الشبكة.',
			'error.suggestCheckNetwork' => 'يُقترح التحقق من إعدادات الشبكة.',
			'error.e2eeErrTimeout' => 'انتهت مهلة التشفير، تحقق من الشبكة وأعد المحاولة',
			_ => null,
		} ?? switch (path) {
			'error.e2eeErrNetwork' => 'خطأ شبكة، فشل التشفير، لم تُرسل الرسالة',
			'error.e2eeErrPolicyNotReady' => 'سياسة التشفير من الطرف إلى الطرف ليست جاهزة بعد، حاول مرة أخرى لاحقاً',
			'error.liveRoomTitleRequired' => 'أدخل العنوان',
			'group.enterSameGroup' => 'انضم إلى نفس المجموعة مع الأصدقاء من حولك',
			'group.enterTheGroup' => 'الانضمام إلى هذه المجموعة',
			'group.groupAlias' => 'لقبي في هذه المجموعة',
			'group.groupAlbum' => 'ألبوم المجموعة',
			'group.groupDissolve' => 'حلّ الدردشة الجماعية',
			'group.groupLeave' => 'مغادرة الدردشة الجماعية',
			'group.groupMembers' => 'أعضاء الدردشة الجماعية',
			'group.groupName' => 'اسم الدردشة الجماعية',
			'group.mutualGroupsWithHer' => 'المجموعات المشتركة بيني وبينه',
			'group.groupOwner' => 'Owner',
			'group.groupAdmin' => 'Admin',
			'group.groupGuest' => 'ضيف',
			'group.setAdmin' => 'تعيين مشرفًا',
			'group.selectGroup' => 'اختيار مجموعة',
			'group.sureToDissolveGroup' => 'هل أنت متأكد من حل هذه المجموعة؟',
			'group.sureToLeaveGroup' => 'هل أنت متأكد من مغادرة هذه المجموعة؟',
			'group.groupAlbumNameHint' => 'أدخل اسم الألبوم',
			'group.groupAlbumRenameTitle' => 'إعادة تسمية الألبوم',
			'group.groupAlbumRenamed' => 'تمت إعادة تسمية الألبوم',
			'group.groupAlbumUnnamed' => 'ألبوم بدون اسم',
			'group.groupAlbumPhotoCount' => ({required Object count}) => '${count} صورة',
			'group.groupAlbumPhotoIdMissing' => 'معرّف الصورة مفقود، لا يمكن عرض التفاصيل',
			'group.groupAlbumPhotoListTitle' => 'صور الألبوم',
			'group.groupAlbumPhotoSelectedCount' => ({required Object count}) => 'محدد: ${count}',
			'group.groupAlbumPhotoEmpty' => 'لا توجد صور',
			'group.groupAlbumPhotoUrlMissing' => 'عنوان الصورة مفقود، لا يمكن الفتح',
			'group.groupAlbumPhotoUrlInvalid' => 'عنوان الصورة غير صالح',
			'group.groupAlbumPhotoDetailTitle' => 'تفاصيل الصورة',
			'group.groupAlbumPhotoSetCover' => 'تعيين كغلاف',
			'group.groupAlbumPhotoPrev' => 'السابق',
			'group.groupAlbumPhotoLikeCount' => 'الإعجابات',
			'group.groupAlbumPhotoCommentCount' => 'التعليقات',
			'group.groupAlbumPhotoMyLike' => 'إعجابي',
			'group.groupAlbumPhotoIdLabel' => 'معرّف الصورة',
			'group.e2eeKeyManagement' => 'إدارة مفاتيح E2EE',
			'group.e2eeKeyManagementSubtitle' => 'نسخ احتياطي واستعادة وإدارة مفاتيح التشفير من طرف إلى طرف',
			'group.e2eeTitle' => 'التشفير من طرف إلى طرف',
			'group.e2eeEnableConfirm' => 'بعد التفعيل، سيتم تشفير رسائل المجموعة من طرف إلى طرف ولن تُقرأ إلا على أجهزة الأعضاء. لا يمكن التراجع عن هذا الإجراء. هل تريد التفعيل؟',
			'group.groupInfo' => 'معلومات الدردشة الجماعية',
			'group.groupMemberRoleLabel' => 'عضو',
			'group.noMemberWithRole' => ({required Object roleName}) => 'لا يوجد ${roleName}',
			'group.moreActions' => 'المزيد من الإجراءات',
			'group.touchContactAddMember' => 'انقر على جهة الاتصال لإضافتها كعضو في المجموعة',
			'group.groupCreated' => 'تم إنشاء الدردشة الجماعية',
			'group.groupCreatedSuccess' => 'تم إنشاء الدردشة الجماعية بنجاح، ودعوتك إلى إكمال معلومات المجموعة أو الدخول مباشرة إلى الدردشة الجماعية',
			'group.enterGroupChat' => 'الدخول إلى الدردشة الجماعية',
			'group.perfectionGroupInfo' => 'إكمال معلومات المجموعة',
			'group.transferAndLeave' => 'نقل الملكية والمغادرة',
			'group.sureToTransferAndLeave' => 'ستنقل ملكية المجموعة وتغادرها. هل تريد المتابعة؟',
			'group.transferredButLeaveFailed' => 'تم نقل الملكية، لكن فشلت المغادرة. حاول مجددًا',
			'group.noEligibleSuccessor' => 'لا يوجد عضو متاح للنقل',
			'group.searchLoadedMembers' => 'البحث في الأعضاء المحمّلين فقط',
			'groupCategory.title' => 'مجلدات المجموعات',
			'groupCategory.createCategory' => 'إنشاء مجلد',
			'groupCategory.categoryName' => 'اسم المجلد',
			'groupCategory.noCategory' => 'لا توجد مجلدات',
			'groupCategory.deleteCategory' => 'حذف المجلد',
			'groupCategory.deleteCategoryConfirm' => 'حذف هذا المجلد؟ لن تُحذف المجموعات.',
			'groupCategory.categoryDeleted' => 'تم حذف المجلد',
			'groupCategory.renameCategory' => 'إعادة تسمية المجلد',
			'groupCategory.categoryRenamed' => 'تمت إعادة تسمية المجلد',
			'groupCategory.renameFailed' => 'تعذّرت إعادة التسمية، أعد المحاولة',
			'groupCategory.deleteFailed' => 'تعذّر الحذف، أعد المحاولة',
			'groupCategory.categoryDetailTip' => 'يمكن إدارة مجموعات هذا المجلد عبر «نقل إلى مجلد» في قائمة المجموعات',
			'groupDiscovery.title' => 'اكتشاف المجموعات',
			'groupDiscovery.searchHint' => 'البحث عن مجموعات عامة',
			'groupDiscovery.allCategories' => 'الكل',
			'groupDiscovery.sortPopular' => 'الأكثر رواجاً',
			'groupDiscovery.sortNewest' => 'الأحدث',
			'groupDiscovery.emptyTitle' => 'لا توجد مجموعات عامة حالياً، عُد لاحقاً',
			'groupDiscovery.searchEmpty' => 'لا توجد مجموعات عامة مطابقة',
			'groupList.attrAll' => 'الكل',
			'groupList.attrOwner' => 'أنشأتها',
			'groupList.attrManager' => 'أديرها',
			'groupList.attrJoin' => 'أنضم إليها',
			'groupList.refresh' => 'تحديث',
			'groupSchedule.title' => 'جدول المجموعة',
			'groupSchedule.createSchedule' => 'إنشاء فعالية',
			'groupSchedule.scheduleTitle' => 'العنوان',
			'groupSchedule.selectDate' => 'اختيار التاريخ',
			'groupSchedule.selectTime' => 'اختيار الوقت',
			'groupSchedule.location' => 'الموقع',
			'groupSchedule.noSchedule' => 'لا توجد فعاليات',
			'groupSchedule.startTime' => 'البدء',
			'groupSchedule.endTime' => 'الانتهاء',
			'groupSchedule.participants' => 'المشاركون',
			'groupSchedule.statusCancelled' => 'ملغى',
			'groupSchedule.statusInProgress' => 'جارٍ',
			'groupSchedule.statusNotStarted' => 'لم يبدأ بعد',
			'groupSchedule.statusEnded' => 'انتهى',
			'groupSchedule.cancelSuccess' => 'تم إلغاء الفعالية',
			'groupSchedule.cancelFailed' => 'تعذّر الإلغاء، حاول لاحقاً',
			'groupSchedule.confirmAttend' => 'تأكيد الحضور',
			'groupSchedule.declineAttend' => 'لن أحضر',
			'groupSchedule.cancelSchedule' => 'إلغاء الفعالية',
			'groupSchedule.scheduleIdMissing' => 'معرّف الفعالية مفقود، لا يمكن عرض التفاصيل',
			'groupSchedule.untitledSchedule' => 'موعد بدون عنوان',
			'groupSchedule.cardViewAndAttend' => 'عرض التفاصيل وتأكيد الحضور',
			'groupSchedule.allParticipants' => ({required Object count}) => 'جميع المشاركين (${count})',
			'groupSchedule.attendSummary' => ({required Object attending, required Object total}) => 'يشارك ${attending}/${total}',
			'groupSchedule.cardViewDetail' => 'عرض التفاصيل',
			'groupSchedule.collapseParticipants' => 'طي',
			'groupSchedule.duration' => ({required Object minutes}) => 'المدة المتوقعة ${minutes} دقيقة',
			'groupSchedule.hintToday' => 'اليوم',
			'groupSchedule.hintTomorrow' => 'غدًا',
			'groupSchedule.organizer' => 'المنظّم',
			'groupSchedule.participantAttending' => 'شارك',
			'groupSchedule.participantDeclined' => 'رفض',
			'groupSchedule.participantPending' => 'بانتظار الرد',
			'groupSchedule.remindBefore' => ({required Object minutes}) => 'تذكير قبل البدء بـ ${minutes} دقيقة',
			'groupSchedule.sectionLater' => 'لاحقًا',
			'groupSchedule.sectionThisWeek' => 'هذا الأسبوع',
			'groupSchedule.sectionToday' => 'اليوم',
			'groupSchedule.startsHint' => ({required Object hint, required Object time}) => 'يبدأ ${hint} الساعة ${time}',
			'groupTag.title' => 'وسوم المجموعة',
			'groupTag.addTag' => 'إضافة وسم',
			'groupTag.tagName' => 'اسم الوسم',
			'groupTag.noTag' => 'لا توجد وسوم',
			'groupTag.removeTitle' => 'إزالة الوسم',
			'groupTag.removeConfirm' => 'إزالة هذا الوسم؟',
			'groupTask.title' => 'المهام',
			'groupTask.createTask' => 'إنشاء مهمة',
			'groupTask.editTask' => 'تعديل المهمة',
			'groupTask.taskTitle' => 'عنوان المهمة',
			'groupTask.taskDescription' => 'وصف المهمة',
			'groupTask.deadline' => 'الموعد النهائي',
			'groupTask.noDeadline' => 'بلا موعد نهائي',
			'groupTask.noTask' => 'لا توجد مهام',
			'groupTask.all' => 'الكل',
			'groupTask.pending' => 'قيد التنفيذ',
			'groupTask.completed' => 'مكتملة',
			'groupTask.taskSubmitted' => 'تم إرسال المهمة',
			'groupTask.submitTask' => 'إرسال المهمة',
			'groupTask.overdue' => 'متأخرة',
			'groupTask.daysLeft' => ({required Object days}) => 'الموعد النهائي بعد ${days} يوماً',
			'groupTask.hoursLeft' => ({required Object hours}) => 'الموعد النهائي بعد ${hours} ساعة',
			'groupTask.dueSoon' => 'الموعد قريب',
			'groupTask.submitFailed' => 'تعذّر الإرسال، حاول لاحقاً',
			'groupTask.pendingReview' => 'قيد المراجعة',
			'groupTask.taskIdMissing' => 'معرّف المهمة مفقود، لا يمكن عرض التفاصيل',
			'groupTask.taskIdMissingSubmit' => 'معرّف المهمة مفقود، لا يمكن الإرسال',
			'groupTask.publishedAt' => ({required Object time}) => 'نُشر ${time}',
			'groupTask.completedAt' => ({required Object time}) => 'اكتمل في ${time}',
			'groupVote.title' => 'استطلاعات المجموعة',
			'groupVote.createVote' => 'إنشاء استطلاع',
			'groupVote.voteTitle' => 'سؤال الاستطلاع',
			'groupVote.noVote' => 'لا توجد استطلاعات',
			'groupVote.voteEnded' => 'انتهى التصويت',
			'groupVote.totalVotes' => ({required Object count}) => 'إجمالي ${count} صوتاً',
			'groupVote.voteSuccess' => 'تم التصويت',
			'groupVote.cancelVoteSuccess' => 'تم إلغاء التصويت',
			'groupVote.eachOptionPerLine' => 'خيار واحد في كل سطر',
			'groupVote.statusInProgress' => 'جارٍ',
			'groupVote.updateVote' => 'تعديل الاستطلاع',
			'groupVote.cancelMyVote' => 'إلغاء تصويتي',
			'groupVote.voteIdMissing' => 'معرّف الاستطلاع مفقود، لا يمكن عرض التفاصيل',
			'groupVote.participantCount' => ({required Object count}) => 'المشاركون: ${count}',
			'groupVote.singleChoice' => 'خيار واحد',
			'groupVote.multipleChoice' => 'خيارات متعددة',
			'groupVote.endVote' => 'إنهاء التصويت',
			'groupVote.alreadyVoted' => 'تم التصويت',
			'groupVote.selectedCount' => ({required Object count}) => 'تم اختيار ${count}',
			'groupVote.voteCount' => ({required Object count}) => '${count} صوت',
			'main.totalAssets' => 'إجمالي الأصول',
			'main.album' => 'ألبوم',
			'main.appSize' => 'حجم التطبيق',
			'main.arSa' => 'العربية (السعودية)',
			'main.audio' => 'صوت',
			'main.barcodeFound' => 'تم العثور على الباركود!',
			'main.botQianFan' => 'روبوت Qianfan',
			'main.liveRoomWhipLabel' => 'عنوان بث WHIP',
			'main.liveRoomWhepLabel' => 'عنوان استقبال WHEP',
			'main.cache' => 'الذاكرة المؤقتة',
			'main.camera' => 'تصوير',
			'main.changeParam' => ({required Object param}) => 'تعديل ${param}',
			'main.chooseFromAlbum' => 'اختيار من الألبوم',
			'main.clean' => 'تنظيف',
			'main.codeSentToParam' => ({required Object param}) => 'تم إرسال رمز التحقق إلى ${param}',
			'main.collected' => 'تمت الإضافة إلى المفضلة',
			'main.completed' => 'مكتمل',
			'main.copied' => 'تم النسخ',
			'main.darkModel' => 'الوضع الداكن',
			'main.deDd' => 'الألمانية (ألمانيا)',
			'main.disable' => 'تعطيل',
			'main.enUs' => 'الإنجليزية (الولايات المتحدة)',
			'main.enable' => 'تمكين',
			'main.expired' => 'منتهية الصلاحية',
			'main.e2eeCollectRotating' => 'يجري تدوير المفاتيح، حاول مجددًا لاحقًا',
			'main.e2eeCollectUnsupported' => 'الخادم لا يدعم بعد المفضلة المشفرة من الطرف إلى الطرف، يرجى ترقية الخادم',
			'main.favorites' => 'المفضلة',
			'main.female' => 'أنثى',
			'main.followSystem' => 'اتباع النظام',
			'main.frFr' => 'الفرنسية (فرنسا)',
			'main.from' => 'من',
			'main.good' => 'رائع',
			'main.hangup' => 'إنهاء المكالمة',
			'main.iAm' => 'أنا',
			'main.itIt' => 'الإيطالية (إيطاليا)',
			'main.jaJp' => 'اليابانية (اليابان)',
			'main.keepSecret' => 'سري',
			'main.lastActiveTime' => 'آخر نشاط',
			'main.lastSeenHide' => 'إخفاء الحالة عبر الإنترنت',
			'main.lastSeenNever' => 'لم يسجل الدخول أبداً',
			'main.lastSeenWeeksAgo' => ({required Object param}) => 'منذ ${param} أسبوع',
			'main.lastSeenExactTime' => ({required Object param}) => 'آخر اتصال ${param}',
			'main.licenseAgreement' => 'اتفاقية ترخيص البرنامج والخدمة',
			'main.loudspeaker' => 'مكبر صوت',
			'main.makeYourselfInvisible' => 'اجعل نفسك غير مرئي',
			'main.makeYourselfVisible' => 'اجعل نفسك مرئياً',
			'main.male' => 'ذكر',
			'main.manage' => 'إدارة',
			'main.markStar' => 'إضافة إلى المفضلة',
			'main.multiSelect' => 'تحديد متعدد',
			'main.myFavorites' => 'مفضلاتي',
			'main.myLive' => 'بثي المباشر',
			'main.name' => 'الاسم',
			'main.numUnit' => ({required Object param}) => '${param} عنصر',
			'main.openInBrowser' => 'فتح في المتصفح',
			'main.or' => 'أو',
			'main.otherParty' => 'الطرف الآخر',
			'main.packageSize' => 'حجم الحزمة',
			'main.peerHasHungUp' => 'قام الطرف الآخر بإنهاء المكالمة',
			'main.play' => 'تشغيل',
			'main.pleaseInputParam' => ({required Object param}) => 'يرجى إدخال ${param}',
			'main.pleaseSelect' => 'يرجى الاختيار',
			'main.quote' => 'اقتباس',
			'main.recentlyUsed' => 'استخدمت مؤخراً',
			'main.releaseEnd' => 'اترك للإنهاء',
			'main.memberDetail' => 'تفاصيل العضو',
			'main.replied' => 'تم الرد',
			'main.ringing' => 'جارٍ الرنين...',
			'main.ruRu' => 'الروسية (روسيا)',
			'main.selectedCount' => ({required Object count}) => 'تم التحديد (${count})',
			'main.selected' => 'تم التحديد',
			'main.sent' => 'تم الإرسال',
			'main.sentByMe' => 'أرسلته',
			'main.setParam' => ({required Object param}) => 'تعيين ${param}',
			'main.setting' => 'الإعدادات',
			'main.siginQ' => 'لديك حساب بالفعل؟',
			'main.source' => 'المصدر',
			'main.speakingTooShort' => 'مدة التحدث قصيرة جداً',
			'main.speed' => 'السرعة',
			'main.stillNeeded' => 'لا يزال مطلوباً',
			'main.storageSpace' => 'مساحة التخزين',
			'main.text' => 'نص',
			'main.thisWeek' => 'هذا الأسبوع',
			'main.titleMine' => 'أنا',
			'main.tooBad' => 'سيء جداً',
			'main.tryAgainQ' => 'هل تريد المحاولة مرة أخرى؟',
			'main.type' => 'النوع',
			'main.unanswered' => 'لم يتم الرد',
			'main.unnamed' => 'بدون اسم',
			'main.usedSpace' => 'المساحة المستخدمة',
			'main.you' => 'أنت',
			'main.zhCn' => 'الصينية المبسطة',
			'main.zhHant' => 'الصينية التقليدية',
			'main.bound' => 'تم الربط',
			'main.correct' => 'صحيح',
			'main.pendingInput' => 'في انتظار الإدخال',
			'main.lengthCheck' => 'فحص الطول',
			'main.bugReport' => 'تقرير خطأ',
			'main.deleting' => 'جارٍ الحذف...',
			'main.publish' => 'نشر',
			'main.privacyPolicy' => 'سياسة الخصوصية',
			'main.termsOfService' => 'شروط الخدمة',
			'main.saving' => _root.common.loading,
			'main.systemDefault' => 'الافتراضي للنظام',
			'main.gradientBlue' => 'تدرج أزرق',
			'main.gradientPurple' => 'تدرج بنفسجي',
			'main.copiedToClipboard' => 'تم النسخ إلى الحافظة',
			'main.destroyTime' => 'وقت التدمير',
			'main.previewEffect' => 'معاينة التأثير',
			'main.thisIsTitleText' => 'هذا نص عنوان',
			'main.thisIsAuxiliaryText' => 'هذا نص توضيحي مساعد',
			'main.toBeCompleted' => 'يجب إكماله',
			'main.availableCount' => 'قابل للاختيار',
			'main.mostUsed' => 'الأكثر استخداماً',
			'main.school' => 'المدرسة',
			'main.hobbiesAndInterests' => 'الهوايات والاهتمامات',
			'main.interests' => 'الاهتمامات',
			'main.selectFromAlbum' => 'اختيار من الألبوم',
			'main.volumeUp' => 'زيادة الصوت',
			'main.volumeDown' => 'خفض الصوت',
			'main.fastRewind' => ({required Object seconds}) => 'ترجيع سريع ${seconds} ثانية',
			'main.pleaseTryAgain' => 'يرجى المحاولة مرة أخرى',
			'main.secret' => 'سري',
			'main.takePhoto' => 'التقاط صورة',
			'main.deletingInProgressPleaseWait' => 'جارٍ الحذف، يرجى الانتظار...',
			'main.collecting' => 'جارٍ الإضافة إلى المفضلة...',
			'main.user' => 'مستخدم',
			'main.recommended' => 'مُوصى به',
			'main.larger' => 'أكبر',
			'main.fillIn' => 'ملء',
			'main.msgProtectedByComplianceKey' => 'الرسائل محمية بمفتاح الامتثال',
			'main.inviterLabel' => ({required Object uid}) => 'الداعي: ${uid}',
			'main.inviteeLabel' => ({required Object uid}) => 'المدعو: ${uid}',
			'main.mySentTab' => 'المُرسلة',
			'main.reject' => 'رفض',
			'main.myOrders' => 'طلباتي',
			'main.purchaseUnlockHint' => 'بعد الشراء يُفتح سجل رسائل القناة والتحديثات القادمة.',
			'main.payingDots' => 'جارٍ الدفع...',
			'main.purchaseAndUnlock' => 'شراء وفتح',
			'main.orderDetail' => 'تفاصيل الطلب',
			'main.orderAmountLabel' => ({required Object currency, required Object amount}) => 'المبلغ: ${currency} ${amount}',
			'main.channelPriceLabel' => ({required Object currency, required Object amount}) => 'السعر: ${currency} ${amount}',
			'main.e2eeKeyRecoveryTitle' => 'إدارة مفاتيح التشفير من طرف إلى طرف',
			'main.e2eeRecoveryMethods' => 'طرق استعادة المفتاح',
			'main.e2eeDangerousOps' => 'إجراءات خطرة',
			'main.e2eeKeyIdLabel' => 'معرّف المفتاح',
			'main.e2eeWarnIrreversible' => '• هذا الإجراء غير قابل للتراجع',
			'main.e2eeWarnNeedRestoreOrNew' => '• يجب الاستعادة من نسخة أو إنشاء مفتاح جديد',
			'main.gotIt' => 'فهمت',
			'main.webQRLoggingIn' => 'جارٍ الدخول...',
			'main.webQRExpired' => 'انتهت صلاحية رمز QR',
			'main.webQRRefresh' => 'تحديث رمز QR',
			'main.webSwitchToQR' => 'الدخول برمز QR',
			'main.e2eeErrDefault' => 'فشل التشفير من طرف إلى طرف، لم تُرسل الرسالة',
			'main.e2eeErrPeerDeviceNotReady' => 'لم تكتمل إعدادات الأمان على أجهزة بعض الأعضاء، لم تُرسل الرسالة؛ يُرجى المحاولة لاحقاً',
			'main.liveRoomTitleLabel' => 'عنوان الغرفة',
			'main.liveRoomTitleHint' => 'أدخل عنوان الغرفة',
			'main.lightModel' => 'الوضع الفاتح',
			'main.e2eeErrComplianceChanged' => 'تغيّر مفتاح تدقيق الامتثال، ولم تُرسل الرسالة. أكّد تدوير المفتاح ثم أعد المحاولة',
			'main.e2eeErrComplianceUnavailable' => 'مفتاح الامتثال غير متاح حالياً، ولم تُرسل الرسالة. حاول لاحقاً',
			'main.e2eeErrComplianceExpired' => 'انتهت صلاحية مفتاح الامتثال، يرجى التواصل مع المسؤول',
			'main.complianceKeyRotationConfirmed' => 'تم تأكيد تدوير مفتاح الامتثال، يمكنك إعادة إرسال الرسالة',
			'main.complianceKeyRotationNoPending' => 'لا يوجد تغيير مفتاح في انتظار التأكيد',
			'main.e2eeErrDeviceNotReady' => 'لم تكتمل التهيئة الأمنية لهذا الجهاز. سجّل الخروج ثم سجّل الدخول من جديد وأعد المحاولة',
			'main.e2eeErrProtocolMismatch' => 'هناك خلل في إعداد بروتوكول التشفير. حدّث التطبيق ثم أعد المحاولة',
			'main.e2eeErrPeerSuiteUnsupported' => 'جهاز الطرف الآخر لا يدعم حزمة التشفير المطلوبة، ولم يتم إرسال الرسالة؛ اطلب منه تحديث التطبيق ثم أعد المحاولة',
			'main.e2eeErrSessionExportFailed' => 'تعذّر إنشاء مفتاح جلسة المجموعة. حاول لاحقاً',
			'main.complianceKeyInfoTitle' => 'مفتاح تدقيق الامتثال',
			'main.complianceKeyInfoServerKey' => 'المفتاح العام الصادر من الخادم',
			'main.complianceKeyInfoLocalPin' => 'التثبيت المحلي (TOFU)',
			'main.complianceKeyInfoKeyId' => 'معرّف المفتاح (ID)',
			'main.complianceKeyInfoAlgorithm' => 'الخوارزمية',
			'main.complianceKeyInfoFingerprint' => 'بصمة المفتاح العام',
			'main.complianceKeyInfoFetchedAt' => 'وقت الجلب',
			'main.complianceKeyInfoPinnedAt' => 'وقت التثبيت',
			'main.complianceKeyInfoPinnedNone' => 'لم يُثبَّت بعد (سيُثبَّت تلقائياً عند الجلب التالي)',
			'main.complianceKeyInfoChangedWarning' => '⚠️ المفتاح العام للامتثال الصادر من الخادم لا يطابق التثبيت المحلي! إذا لم يكن هذا تدويراً مقصوداً من المسؤول، فتواصل مع المسؤول فوراً وأوقف إرسال الرسائل المشفّرة.',
			'main.complianceKeyInfoRefreshFailed' => 'فشل الجلب، تحقق من الشبكة ثم أعد المحاولة',
			'main.complianceKeyInfoHint' => 'يُستخدم مفتاح تدقيق الامتثال للتشفير المزدوج في وضع compliance_e2ee. إذا اختلفت البصمة أعلاه عن البصمة التي أعلنها المسؤول، فقد يكون الخادم قد عُبث به.',
			'main.safetyNumberTitle' => 'التحقق من رمز الأمان',
			'main.safetyNumberHint' => 'قارن رمز الأمان مع الطرف الآخر وجهاً لوجه أو عبر الهاتف. إذا تطابق الرمزان فهذا يعني أن اتصالكما ليس خاضعاً لتنصت وسيط؛ وإذا اختلف فأوقف المحادثة فوراً وتحقق من هوية الطرف الآخر عبر قناة أخرى. تُحفظ حالة التحقق على هذا الجهاز فقط.',
			'main.safetyNumberCopy' => 'نسخ',
			'main.safetyNumberCopied' => 'تم النسخ',
			'main.safetyNumberMarkVerified' => 'وضع علامة تم التحقق',
			'main.safetyNumberMarkedVerified' => 'تم وضع علامة تم التحقق',
			'main.safetyNumberPeerDevice' => 'جهاز الطرف الآخر',
			'main.safetyNumberNoDevices' => 'لم يفعّل الطرف الآخر التشفير من طرف إلى طرف بعد',
			'main.safetyNumberVerifyFailed' => 'تعذّر الحصول على رمز الأمان. حاول لاحقاً',
			'main.safetyNumberReporting' => 'جارٍ الإبلاغ عن نتيجة التحقق...',
			'main.safetyNumberReportRejected' => 'رفض الخادم حدث التحقق هذا (التوقيع أو الصلاحية غير مطابقين)، ولم تُوضع العلامة',
			'main.safetyNumberReportUnavailable' => 'تعذّر الحصول على معلومات الجهاز، ولم يُرسل الإبلاغ',
			'main.safetyNumberVerified' => '✓ تم التحقق',
			'main.safetyNumberNotVerified' => 'غير مُتحقق',
			'main.safetyNumberDeviceCount' => ({required Object count}) => '${count} أجهزة',
			'main.complianceKeyNotConfigured' => 'لم يتم تكوين مفتاح تدقيق الامتثال لهذا النشر',
			'main.mineContent' => 'المحتوى الخاص بي',
			'main.mineCommonEntries' => 'الوصول السريع',
			'main.mineManagementSupport' => 'الإدارة والدعم',
			'main.mineSettingsSupport' => 'الإعدادات والدعم',
			'main.mineStorageUsage' => 'إدارة الاستخدام',
			'mention.mentionAll' => 'الجميع',
			'mention.mentionAllHint' => 'إشعار جميع أعضاء المجموعة',
			'mention.noMatchedMember' => 'لا يوجد أعضاء مطابقون',
			'mention.title' => '@إشارات',
			'mention.noMention' => 'لا توجد إشارات',
			'mention.allRead' => 'تمت قراءة الكل',
			'mention.mentionAllDenied' => 'للمشرفين فقط استخدام @الجميع',
			'mention.navInfoMissing' => 'معلومات موقع الرسالة مفقودة، لا يمكن الانتقال',
			'mention.pickButtonTooltip' => '@إشارة إلى عضو',
			'momentFriendPicker.confirm' => 'موافق',
			'momentFriendPicker.confirmWithCount' => ({required Object count}) => 'موافق(${count})',
			'momentFriendPicker.selectedCount' => ({required Object count}) => 'تم اختيار ${count}',
			'momentFriendPicker.emptyFriends' => 'لا يوجد أصدقاء',
			'momentFriendPicker.tagLoadFailed' => 'تعذّر تحميل الوسوم',
			'momentFriendPicker.searchHint' => 'ابحث عن أصدقاء',
			'momentNotify.title' => 'التفاعلات',
			'momentNotify.emptyTitle' => 'لا توجد إشعارات جديدة',
			'momentNotify.emptyHint' => 'تظهر هنا إعجابات الأصدقاء وتعليقاتهم على لحظاتك',
			'momentNotify.actionLike' => 'أعجب بلحظتك',
			'momentNotify.actionComment' => 'علّق',
			'momentNotify.markAllRead' => 'قراءة الكل',
			'momentNotify.clearAll' => 'مسح الكل',
			'momentNotify.clearConfirmTitle' => 'مسح كل الإشعارات؟',
			'momentNotify.clearConfirmMessage' => 'لا يمكن التراجع عن هذا الإجراء',
			'momentNotify.confirm' => 'موافق',
			'momentNotify.cancel' => 'إلغاء',
			'momentNotify.delete' => 'حذف',
			'momentNotify.loadFailed' => 'تعذّر التحميل، حاول لاحقاً',
			'organization.common.moreActions' => 'المزيد من الإجراءات',
			'organization.common.rename' => 'إعادة تسمية',
			'organization.common.close' => 'إغلاق',
			'organization.common.reload' => 'إعادة تحميل',
			'organization.common.createFailed' => 'فشل الإنشاء',
			'organization.common.addFailed' => 'فشل الإضافة',
			'organization.common.confirmArchive' => 'تأكيد الأرشفة',
			'organization.common.forbidden403' => 'لا تملك صلاحية تنفيذ هذا الإجراء (403)',
			'organization.common.noMembers' => 'لا يوجد أعضاء',
			'organization.common.targetUidHint' => 'UID المستخدم الآخر (رقم)',
			'organization.common.uidMustBePositive' => 'يجب أن يكون UID المستخدم عدداً صحيحاً موجباً',
			'organization.common.loading' => 'جارٍ التحميل…',
			'organization.common.loadMore' => 'تحميل المزيد',
			'organization.common.orgStatusPending' => 'قيد المراجعة',
			'organization.common.orgStatusRejected' => 'لم تجتز المراجعة',
			'organization.home.createOrg' => 'إنشاء منظمة',
			'organization.home.orgNameLabel' => 'اسم المنظمة (1-200 حرفاً)',
			'organization.home.createFailedWith' => ({required Object msg, required Object code}) => 'فشل الإنشاء: ${msg} (${code})',
			'organization.home.createSubmittedPendingReview' => 'تم الإرسال. بانتظار مراجعة فريق العمليات؛ يمكن استخدام المؤسسة بشكل طبيعي بعد الموافقة',
			'organization.home.tabOrg' => 'المنظمات',
			'organization.home.myInvitations' => 'دعواتي',
			'organization.home.emptyHint' => 'لم تنضم إلى أي منظمة بعد\nاسحب للأسفل للتحديث أو أنشئ منظمة من الزر في أعلى اليمين',
			'organization.detail.leaveOrg' => 'مغادرة المؤسسة',
			'organization.detail.leaveOrgBody' => 'تُلغي المغادرة الوصول إلى دليل المؤسسة ومجموعاتها وقنواتها وملفاتها. تبقى ملفات المؤسسة محفوظة. يلزم الحصول على دعوة للانضمام مجددًا.',
			'organization.detail.leaveFailed' => 'تعذرت المغادرة',
			'organization.detail.leaveOwnerHint' => 'انقل ملكية المؤسسة قبل المغادرة',
			'organization.detail.leaveCleanupFailed' => 'تمت المغادرة ولكن تعذر مسح التفضيلات المحلية. أعد التشغيل وتحقق من المساحة المختارة',
			'organization.detail.title' => 'تفاصيل المنظمة',
			'organization.detail.notFound' => 'المنظمة غير موجودة',
			'organization.detail.archiveOrg' => 'أرشفة المنظمة',
			'organization.detail.archiveConfirmBody' => 'بعد الأرشفة تدخل المنظمة في وضع القراءة فقط، وتُرفض جميع عمليات الكتابة (fail-closed)، ولا يمكن فك القفل إلا بالاستعادة (restore). لن يتم حذف الأعضاء ولا البيانات.',
			'organization.detail.restoreOrg' => 'استعادة المنظمة',
			'organization.detail.restoreConfirmBody' => 'بعد الاستعادة تعود المنظمة إلى الحالة active وتُتاح عمليات الكتابة من جديد.',
			'organization.detail.confirmRestore' => 'تأكيد الاستعادة',
			'organization.detail.restoreFailed' => 'فشلت الاستعادة',
			'organization.detail.archiveFailed' => 'فشلت الأرشفة',
			'organization.detail.renameOrgTitle' => 'إعادة تسمية المنظمة',
			'organization.detail.renameOrgLabel' => 'اسم المنظمة (1-200 حرفاً)',
			'organization.detail.renameAction' => 'تغيير الاسم',
			'organization.detail.renameFailed' => 'فشلت إعادة التسمية',
			'organization.detail.deletionPreflight' => 'فحص مسبق لحذف الحساب',
			'organization.detail.deletionPreflightDesc' => 'اعرض مجالات الاعتماد التي تمنع حذف هذا الحساب',
			'organization.detail.observedAt' => ({required Object ts}) => 'وقت الملاحظة: ${ts}',
			'organization.detail.factDomains' => ({required Object domains}) => 'مجالات الاعتماد المشمولة: ${domains}',
			'organization.detail.noBlockers' => 'لا توجد عوائق',
			'organization.detail.blockers' => 'العوائق:',
			'organization.detail.factUnavailable' => 'حقائق مجالات الاعتماد غير متاحة، ورُفض الفحص المسبق للحذف (fail-closed)',
			'organization.detail.preflightFailed' => ({required Object msg, required Object code}) => 'فشل الفحص المسبق: ${msg} (${code})',
			'organization.detail.myRoleAndStatus' => ({required Object role, required Object status}) => 'دوري: ${role} · الحالة: ${status}',
			'organization.detail.archivedBadge' => 'المنظمة مؤرشفة (قراءة فقط)',
			'organization.detail.archivedHint' => 'أثناء الأرشفة تُرفض جميع عمليات الكتابة، ولا يتاح إلا الاستعادة',
			'organization.detail.defaultWsSet' => ({required Object id}) => 'مساحة العمل الافتراضية (Workspace): ${id}',
			'organization.detail.defaultWsUnset' => 'مساحة العمل الافتراضية (Workspace): غير محددة',
			'organization.detail.defaultWsNote' => 'حقيقة إشارة فقط؛ لا تعني أي عضوية في أي workspace',
			'organization.detail.memberList' => 'قائمة الأعضاء',
			'organization.detail.memberListRestricted' => 'قائمة الأعضاء (يراها owner/admin فقط)',
			'organization.detail.invitationManage' => 'إدارة الدعوات',
			'organization.detail.invitationManageRestricted' => 'إدارة الدعوات (owner/admin فقط)',
			'organization.detail.deptEntry' => 'دليل الأقسام',
			'organization.detail.deptEntryRestricted' => 'دليل الأقسام (الإدارة للمصرّح لهم فقط)',
			'organization.detail.more' => 'المزيد',
			'organization.detail.archiveEntrySubtitle' => 'يدخل وضع القراءة فقط؛ يمكن استعادته في أي وقت',
			'organization.detail.restoreEntrySubtitle' => 'العودة إلى الحالة active',
			'organization.members.title' => 'الأعضاء',
			'organization.members.loadMoreFailed' => ({required Object err}) => 'فشل تحميل المزيد: ${err}',
			'organization.members.changeRole' => 'تغيير الدور',
			'organization.members.changeRoleBody' => ({required Object name, required Object from, required Object to}) => 'سيتم تغيير دور «${name}» من ${from} إلى ${to}.',
			'organization.members.confirmChange' => 'تأكيد التغيير',
			'organization.members.changeRoleFailed' => 'فشل تغيير الدور',
			'organization.members.removeMember' => 'إزالة العضو',
			'organization.members.removeMemberBody' => ({required Object name}) => 'سيتم إخراج «${name}» من هذه المنظمة. لن يتم حذف حسابه.',
			'organization.members.confirmRemove' => 'تأكيد الإزالة',
			'organization.members.removeFailed' => 'فشلت الإزالة',
			'organization.members.transferOwner' => 'نقل الملكية',
			'organization.members.transferOwnerBody' => ({required Object name}) => 'للمنظمة مالك واحد فقط (C04): أكّد تعيين «${name}» مالكاً،\nوسيتم تخفيضك إلى مسؤول/عضو عادي. يؤثر هذا الإجراء مباشرة في السيطرة على المنظمة.',
			'organization.members.confirmTransfer' => 'تأكيد النقل',
			'organization.members.transferFailed' => 'فشل النقل',
			'organization.members.demoteToMember' => 'تخفيض إلى عضو',
			'organization.members.promoteToAdmin' => 'ترقية إلى مسؤول',
			'organization.members.transferOwnerTo' => ({required Object name}) => 'نقل الملكية إلى «${name}»',
			'organization.members.ownerCannotChangeHere' => 'لا يمكن تغيير Owner هنا؛ استخدم «نقل الملكية»',
			'organization.members.viewDetail' => 'عرض الملف',
			'organization.members.suspendMember' => 'تعليق العضو',
			'organization.members.suspendBody' => ({required Object name}) => 'تعليق وصول ${name} إلى هذه المؤسسة (فوري؛ لا يؤثر على حسابه الشخصي أو مؤسساته الأخرى). يمكن استعادته في أي وقت.',
			'organization.members.confirmSuspend' => 'تأكيد التعليق',
			'organization.members.suspendFailed' => 'فشل التعليق',
			'organization.members.restoreMember' => 'استعادة العضو',
			'organization.members.restoreBody' => ({required Object name}) => 'استعادة وصول ${name} إلى هذه المؤسسة.',
			'organization.members.confirmRestoreMember' => 'تأكيد الاستعادة',
			'organization.members.restoreFailed' => 'فشلت الاستعادة',
			'organization.members.offboardMember' => 'إنهاء العضوية (نهائي)',
			'organization.members.offboardBody' => ({required Object name}) => 'سيغادر ${name} هذه المؤسسة: removed حالة نهائية لا رجعة فيها، وإعادة الانضمام تتطلب دعوة جديدة.',
			'organization.members.confirmOffboard' => 'تأكيد الإنهاء',
			'organization.members.offboardFailed' => 'فشل الإنهاء',
			'organization.members.empty' => 'لا يوجد أعضاء',
			'organization.invitations.inviteMember' => 'دعوة عضو',
			'organization.invitations.invitationCreated' => 'تم إنشاء الدعوة',
			'organization.invitations.tokenOnceNotice' => 'يُعرض رمز الاستلام (token) هذه المرة فقط؛ انسخه فوراً وسلّمه للمستلم خارج التطبيق:',
			'organization.invitations.tokenCopied' => 'تم نسخ الرمز',
			'organization.invitations.copyToken' => 'نسخ الرمز',
			'organization.invitations.inviteFailed' => ({required Object msg, required Object code}) => 'فشلت الدعوة: ${msg} (${code})',
			'organization.invitations.acceptTitle' => 'قبول الدعوة',
			'organization.invitations.acceptBody' => ({required Object orgId}) => 'بالموافقة ستنضم إلى المؤسسة ${orgId}.\nالدعوة للاستخدام مرة واحدة؛ والعضوية يقررها الخادم.',
			'organization.invitations.confirmAccept' => 'قبول',
			'organization.invitations.acceptFailed' => 'فشل القبول',
			'organization.invitations.rejectTitle' => 'رفض الدعوة',
			'organization.invitations.rejectBody' => 'بعد الرفض تدخل الدعوة في حالة نهائية ولا يمكن قبولها مجدداً.',
			'organization.invitations.confirmReject' => 'تأكيد الرفض',
			'organization.invitations.rejectFailed' => 'فشل الرفض',
			'organization.invitations.revokeTitle' => 'إلغاء الدعوة',
			'organization.invitations.revokeBody' => 'بعد الإلغاء تدخل الدعوة في حالة نهائية، ولن يتمكن المستخدم المستهدف من قبولها بالرمز.',
			'organization.invitations.confirmRevoke' => 'تأكيد الإلغاء',
			'organization.invitations.revokeFailed' => 'فشل الإلغاء',
			'organization.invitations.myInvitations' => 'دعواتي',
			'organization.invitations.manageInvitations' => 'إدارة الدعوات',
			'organization.invitations.createInvitation' => 'إنشاء دعوة',
			'organization.invitations.empty' => 'لا توجد دعوات',
			'organization.invitations.emptyRecord' => 'لا توجد سجلات دعوات',
			_ => null,
		} ?? switch (path) {
			'organization.invitations.orgLine' => ({required Object orgId}) => 'المنظمة ${orgId}',
			'organization.invitations.invitationLine' => ({required Object invitationId}) => 'الدعوة ${invitationId}',
			'organization.invitations.targetLine' => ({required Object targetUserId, required Object subtitle}) => 'الهدف ${targetUserId} · ${subtitle}',
			'organization.invitations.acceptNotice' => 'انقر على الدعوة لقبولها مباشرة — لا حاجة إلى رمز؛\nوبعد القبول يكون القرار في العضوية للخادم.',
			'organization.invitations.revokeAction' => 'إلغاء',
			'organization.invitations.acceptAction' => 'قبول الدعوة',
			'organization.invitations.rejectAction' => 'رفض',
			'organization.departments.title' => 'إدارة الأقسام',
			'organization.departments.statusLine' => ({required Object status}) => 'الحالة: ${status}',
			'organization.departments.memberUidLine' => ({required Object userId}) => 'العضو ${userId}',
			'organization.departments.viewForbiddenDetail' => 'لا تملك صلاحية عرض هذا القسم (للأعضاء العاملين في هذه المنظمة فقط)',
			'organization.departments.viewForbidden' => 'لا تملك صلاحية العرض (للأعضاء العاملين في هذه المنظمة فقط)',
			'organization.departments.loadFailedWith' => ({required Object msg, required Object code}) => 'فشل تحميل القسم: ${msg} (${code})',
			'organization.departments.loadFailed' => ({required Object err}) => 'فشل تحميل القسم: ${err}',
			'organization.departments.createSubHere' => 'إنشاء قسم فرعي هنا',
			'organization.departments.movePickParent' => 'نقل (اختيار قسم أب جديد)',
			'organization.departments.addMemberByUid' => 'إضافة عضو (بمعرّف UID)',
			'organization.departments.archiveDept' => 'أرشفة القسم',
			'organization.departments.createRootDept' => 'إنشاء قسم جذري',
			'organization.departments.deptNameLabel' => 'اسم القسم',
			'organization.departments.createUnder' => ({required Object parent}) => 'إنشاء داخل «${parent}»',
			'organization.departments.renameDept' => 'إعادة تسمية القسم',
			'organization.departments.newNameLabel' => 'الاسم الجديد',
			'organization.departments.renameFailed' => 'فشلت إعادة التسمية',
			'organization.departments.moveDept' => 'نقل القسم',
			'organization.departments.rootLevel' => 'جذر المؤسسة',
			'organization.departments.moveFailed' => 'فشل النقل',
			'organization.departments.addDeptMember' => 'إضافة عضو إلى القسم',
			'organization.departments.archiveConfirmBody' => ({required Object name}) => 'بعد أرشفة «${name}» يدخل القسم في وضع القراءة فقط (تُحفظ العضويات).',
			'organization.departments.archiveFailed' => 'فشلت الأرشفة',
			'organization.departments.emptyWithHint' => 'لا توجد أقسام، أنشئ قسماً من الزر في أعلى اليمين',
			'organization.departments.empty' => 'لا توجد أقسام',
			'organization.departments.emptySubtitle' => 'نموذج الانتساب المتعدد: يمكن للعضو الواحد الانتماء إلى عدة أقسام؛ ويجب أن يكون عضو القسم أولاً عضواً في هذه المنظمة.',
			'organization.departments.casConflictHint' => 'تم تعديل القسم بشكل متزامن؛ تم تحديث أحدث شجرة الأقسام، يرجى إعادة المحاولة.',
			'organization.departments.expandNode' => ({required Object name}) => 'توسيع "${name}"',
			'organization.departments.collapseNode' => ({required Object name}) => 'طي "${name}"',
			'organization.departments.removeMemberUid' => ({required Object userId}) => 'إزالة العضو ${userId}',
			'organization.departments.removeMemberConfirm' => ({required Object userId, required Object name}) => 'سيتم إزالة العضو ${userId} من "${name}". لن يتأثر عضويته في المنظمة ووضعه في الأقسام الأخرى (نموذج الانتساب المتعدد).',
			'organization.departments.removeMemberFailed' => 'فشل إزالة عضو القسم',
			'organization.departments.confirmRemoveMember' => 'تأكيد الإزالة',
			'organization.departments.setDeptAdmin' => ({required Object userId}) => 'تعيين ${userId} مشرفاً للقسم',
			'organization.departments.unsetDeptAdmin' => ({required Object userId}) => 'إلغاء إشراف القسم عن ${userId}',
			'organization.departments.setAdminFailed' => 'فشل تعيين مشرف القسم',
			'organization.departments.memberGovernActions' => 'إجراءات حوكمة الأعضاء',
			'organization.picker.title' => 'تبديل المؤسسة',
			'organization.picker.switchEnterprise' => 'تبديل المؤسسة',
			'organization.picker.switchFailed' => 'فشل التبديل',
			'organization.picker.switchFailedRecovered' => 'فشل التبديل، تمت استعادة الاختيار السابق',
			'organization.picker.noneSelected' => 'لم يتم اختيار مؤسسة',
			'organization.picker.emptyHint' => 'لم تنضم إلى أي مؤسسة بعد.\nاضغط «الانضمام إلى مؤسسة» أدناه وأدخل رمز الدعوة',
			'organization.picker.joinEnterprise' => 'الانضمام إلى مؤسسة',
			'organization.picker.joinOrgIdLabel' => 'معرّف المؤسسة',
			'organization.picker.joinOrgIdHint' => 'يتم الحصول عليه من مسؤول المؤسسة (معرّف رقمي)',
			'organization.picker.joinOrgIdInvalid' => 'أدخل معرّف مؤسسة صالحًا (رقمي)',
			'organization.picker.joinCodeLabel' => 'رمز دعوة المؤسسة',
			'organization.picker.joinSubmit' => 'انضمام',
			'organization.picker.joinInvalidCode' => 'رمز دعوة المؤسسة غير صالح أو ملغى',
			'organization.picker.joinExpiredCode' => 'انتهت صلاحية رمز دعوة المؤسسة',
			'organization.picker.joinFailed' => ({required Object msg}) => 'فشل الانضمام: ${msg}',
			'organization.picker.joinScanQr' => 'الانضمام بمسح رمز QR',
			'organization.picker.joinCodeOnlyHint' => 'أدخل رمز الدعوة المكوّن من 8 أحرف',
			'organization.picker.joinConfirmTitle' => 'تأكيد الانضمام',
			'organization.picker.joinConfirmWith' => ({required Object name}) => 'أنت على وشك الانضمام إلى "${name}"',
			'organization.picker.joinConfirmWithRole' => ({required Object name, required Object role}) => 'الانضمام إلى "${name}" بصفتك ${role}؟',
			'organization.picker.joinRoleMember' => 'عضو عادي',
			'organization.picker.joinRoleAdmin' => 'مسؤول',
			'organization.picker.joinConfirmSubmit' => 'تأكيد',
			'organization.picker.joinBack' => 'رجوع',
			'organization.picker.joinQrHint' => 'وجّه الكاميرا نحو رمز QR لدعوة المؤسسة',
			'organization.picker.joinQrInvalid' => 'رمز QR ليس دعوة مؤسسة صالحة',
			'organization.inviteColleagues.title' => 'دعوة الزملاء',
			'organization.inviteColleagues.tabInvite' => 'دعوة',
			'organization.inviteColleagues.tabPossible' => 'زملاء محتملون',
			'organization.inviteColleagues.wechatInvite' => 'دعوة عبر WeChat',
			'organization.inviteColleagues.wechatInviteHint' => 'أرسل رمز الدعوة إلى أصدقاء WeChat؛ ينضمون عبر imboy',
			'organization.inviteColleagues.faceToFace' => 'دعوة وجهاً لوجه',
			'organization.inviteColleagues.faceToFaceHint' => 'امسح رمز QR أو أدخل رمز الدعوة',
			'organization.inviteColleagues.fromWechatGroup' => 'إضافة من مجموعات WeChat',
			'organization.inviteColleagues.fromWechatGroupHint' => 'شارك رمز الدعوة في مجموعة WeChat',
			'organization.inviteColleagues.shareText' => ({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}] يدعوك للانضمام إلى imboy\nرمز الدعوة: ${code} (صالح لمدة 7 أيام)\nللانضمام عبر الرابط: ${inviteUrl}\nافتح تطبيق imboy وأدخل الرمز في الدليل > الانضمام إلى المؤسسة',
			'organization.inviteColleagues.shareToWechat' => 'مشاركة الدعوة إلى WeChat',
			'organization.inviteColleagues.copyInviteCode' => 'نسخ رمز الدعوة',
			'organization.inviteColleagues.codeValidityHint' => 'رمز الدعوة صالح لمدة 7 أيام؛ إعادة التوليد تلغي الرمز القديم فوراً',
			'organization.inviteColleagues.possibleLoadFailed' => 'فشل تحميل الزملاء المحتملين، يرجى إعادة المحاولة',
			'organization.inviteColleagues.revokeFailed' => 'فشل الإلغاء، يرجى المحاولة لاحقاً',
			'organization.inviteColleagues.guideCodeMissing' => 'لا يوجد رمز دعوة نشط؛ اطلب أولاً من مسؤول المؤسسة إنشاء رمز',
			'organization.inviteColleagues.possibleEmptyCta' => 'دعوة الزملاء',
			'organization.inviteColleagues.codeLoadFailed' => 'فشل تحميل رمز الدعوة، يرجى إعادة المحاولة',
			'organization.inviteColleagues.codeMissingHint' => 'لا يوجد رمز دعوة نشط؛ أنشئ رمزاً للمشاركة',
			'organization.inviteColleagues.generateCode' => 'إنشاء رمز',
			'organization.inviteColleagues.generateForbidden' => 'يمكن لمسؤولي المؤسسة فقط إنشاء رمز الدعوة',
			'organization.inviteColleagues.possibleEmpty' => 'لا يوجد زملاء في انتظار',
			'organization.inviteColleagues.possibleEmptyHint' => 'ادعُ زملاءك للانضمام',
			'organization.inviteColleagues.invitedBy' => ({required Object name}) => 'دعوة من ${name}',
			'organization.inviteColleagues.invitedAt' => ({required Object time}) => 'دُعي في ${time}',
			'organization.inviteColleagues.revoke' => 'إلغاء',
			'organization.inviteColleagues.revokeTitle' => 'إلغاء الدعوة',
			'organization.inviteColleagues.revokeBody' => ({required Object name}) => 'إلغاء دعوة "${name}"؟',
			'organization.inviteColleagues.revoked' => 'تم إلغاء الدعوة',
			'organization.inviteColleagues.groupStep1' => 'شارك رمز الدعوة في مجموعة WeChat الخاصة بك',
			'organization.inviteColleagues.groupStep2' => 'ينسخ الزملاء الرمز ويفتحون تطبيق imboy',
			'organization.inviteColleagues.groupStep3' => 'أدخل الرمز في الدليل > الانضمام إلى المؤسسة',
			'organization.inviteColleagues.codeLabelWith' => ({required Object code}) => 'رمز الدعوة: ${code}',
			'organization.inviteQr.orgQrcode' => 'رمز QR للمؤسسة',
			'organization.inviteQr.title' => 'دعوة الأعضاء',
			'organization.inviteQr.entryHint' => 'اعرض رمز QR أو شارك رمز الدعوة؛ ينضم الآخرون بالمسح أو الإدخال',
			'organization.inviteQr.scanHint' => 'يمكن للآخرين مسح هذا الرمز بماسح imboy الضوئي للانضمام إلى المؤسسة',
			'organization.inviteQr.codeLabel' => 'رمز دعوة المؤسسة',
			'organization.inviteQr.expiresWith' => ({required Object date}) => 'صالح حتى ${date}',
			'organization.inviteQr.generate' => 'إنشاء رمز دعوة',
			'organization.inviteQr.generateFirst' => 'لا يوجد رمز نشط. الرمز المُنشأ صالح لمدة 7 أيام؛ يمكن الانضمام بمسحه أو إدخاله.',
			'organization.inviteQr.regenerate' => 'إعادة الإنشاء',
			'organization.inviteQr.regenerateTitle' => 'إعادة إنشاء رمز الدعوة؟',
			'organization.inviteQr.regenerateBody' => 'سيُلغى الرمز الحالي فورًا؛ ولن تعمل رموز QR والرموز التي تمت مشاركتها.',
			'organization.inviteQr.generateFailed' => 'فشل إنشاء رمز الدعوة، حاول لاحقًا',
			'organization.inviteQr.loadFailed' => 'فشل تحميل رمز الدعوة',
			'organization.inviteQr.notAdmin' => 'يمكن لمالك/مسؤول المؤسسة فقط إدارة رموز الدعوة',
			'organization.inviteQr.copyCode' => 'نسخ الرمز',
			'organization.inviteQr.copied' => 'تم نسخ رمز الدعوة',
			'organization.inviteQr.inviteDisabledPending' => 'المؤسسة بانتظار المراجعة؛ لا يمكن دعوة الأعضاء إلا بعد اجتيازها',
			'organization.directory.currentMembersSection' => 'المرتبطون المباشرون',
			'organization.directory.structureSection' => 'الهيكل التنظيمي',
			'organization.directory.title' => 'الدليل',
			'organization.directory.deptSection' => 'الأقسام',
			'organization.directory.allMembersSection' => 'جميع الأعضاء',
			'organization.directory.membersRestricted' => 'قائمة الأعضاء الكاملة مرئية لمسؤولي المؤسسة فقط؛ يمكنك فتح قسم لعرض أعضائه.',
			'organization.directory.imProfileEntry' => 'عرض ملف IM',
			'organization.directory.myDepartmentsSection' => 'إداراتي',
			'organization.directory.membersSection' => 'الأعضاء',
			'organization.directory.memberCountWith' => ({required Object count}) => '${count} أعضاء',
			'organization.directory.searchHint' => 'البحث في الإدارات أو الأعضاء',
			'organization.directory.emptyDepartments' => 'لا توجد إدارات فرعية',
			'organization.directory.emptyMembers' => 'لا يوجد أعضاء',
			'organization.directory.emptySearch' => 'لا توجد نتائج',
			'organization.directory.switchVerifyFailed' => 'المؤسسة المستهدفة غير متاحة أو لم تعد عضوًا فيها',
			'organization.directory.switchShellFailed' => 'فشل تحميل مساحات العمل للمؤسسة الجديدة',
			'organization.directory.inviteColleaguesRow' => 'دعوة الزملاء...',
			'organization.directory.memberTotal' => ({required Object count}) => '${count} أعضاء في المجموع',
			'organization.memberDetail.roleLabel' => 'دور المؤسسة',
			'organization.memberDetail.roleRestricted' => 'مرئي لمسؤولي المؤسسة فقط',
			'organization.memberDetail.accountLabel' => 'حساب الدخول',
			'organization.memberDetail.joinedLabel' => 'تاريخ الانضمام',
			'organization.memberDetail.workspacesTitle' => 'مساحات العمل المصرّح بها',
			'organization.memberDetail.workspacesEmpty' => 'لا يملك هذا العضو أي مساحة عمل في هذه المؤسسة بعد',
			'organization.memberDetail.workspacesFailed' => 'فشل تحميل مساحات العمل المصرّح بها',
			'organization.manage.renameWorkspace' => 'إعادة تسمية مساحة العمل',
			'organization.manage.renameWorkspaceTitle' => ({required Object name}) => 'إعادة تسمية "${name}"',
			'organization.manage.wsMembersEntry' => 'إدارة الأعضاء',
			'organization.manage.renameGroup' => 'إعادة تسمية',
			'organization.manage.renameGroupTitle' => ({required Object name}) => 'إعادة تسمية "${name}"',
			'organization.manage.groupGovernance' => 'الأعضاء والأدوار',
			'organization.manage.renameChannel' => 'إعادة تسمية',
			'organization.manage.channelAdmins' => 'المشرفون',
			'organization.manage.channelSubscribersEntry' => 'المشتركون',
			'organization.manage.entry' => 'إدارة المؤسسة',
			'organization.manage.entryRestricted' => 'إدارة المؤسسة (للمسؤولين فقط)',
			'organization.manage.title' => 'إدارة المؤسسة',
			'organization.manage.orgNotFound' => 'المؤسسة غير موجودة أو لا تملك صلاحية عرضها',
			'organization.manage.roleLine' => ({required Object role}) => 'دوري: ${role}',
			'organization.manage.readOnlyHint' => 'بيانات المؤسسة للقراءة فقط؛ إجراءات الإدارة متاحة للمالك أو المسؤول',
			'organization.manage.workspaceOwnerHint' => 'تُعرض فقط مساحات العمل التي تملكها؛ أما إجراءات مستوى المؤسسة (إنشاء مساحة عمل، تعيين الافتراضية) فتحتاج إلى مالك المؤسسة أو أحد المسؤولين.',
			'organization.manage.forbiddenTitle' => 'لا تملك صلاحية الإدارة',
			'organization.manage.forbiddenBody' => 'إدارة المؤسسة متاحة للمالك والمسؤولين فقط. اطلب من المسؤول تعديل دورك عند الحاجة.',
			'organization.manage.workspaceSection' => 'مساحات العمل',
			'organization.manage.createWorkspace' => 'مساحة عمل جديدة',
			'organization.manage.workspaceNameHint' => 'اسم مساحة العمل',
			'organization.manage.workspaceEmpty' => 'لا توجد مساحات عمل بعد',
			'organization.manage.workspaceEmptyHint' => 'لم تنضم بعد إلى أي مساحة عمل في هذه المؤسسة. أنشئ واحدة من الزر أعلى اليمين.',
			'organization.manage.workspaceScopeNote' => 'تُعرض فقط مساحات العمل التي انضممت إليها؛ أما غيرها في المؤسسة فلا يظهر هنا.',
			'organization.manage.defaultBadge' => 'مساحة العمل الافتراضية',
			'organization.manage.notDefaultBadge' => 'ليست الافتراضية',
			'organization.manage.archivedBadge' => 'مؤرشفة',
			'organization.manage.ownerBadge' => 'أنا المالك',
			'organization.manage.memberBadge' => 'أنا عضو',
			'organization.manage.setDefault' => 'تعيين كمساحة عمل افتراضية',
			'organization.manage.archiveWorkspace' => 'أرشفة مساحة العمل',
			'organization.manage.archiveWorkspaceTitle' => ({required Object name}) => 'أرشفة 「${name}」؟',
			'organization.manage.archiveWorkspaceBody' => 'بعد الأرشفة تصبح مساحة العمل للقراءة فقط وتتوقف مجموعاتها وقنواتها عن الكتابة. إن كانت مساحة العمل الافتراضية للمؤسسة فحدِّد بديلاً أولاً. يمكن التراجع عن الأرشفة.',
			'organization.manage.restoreWorkspace' => 'استعادة مساحة العمل',
			'organization.manage.resourceSection' => 'المجموعات والقنوات',
			'organization.manage.resourceNeedsWorkspace' => 'تحتاج إلى مساحة عمل أولاً لإدارة المجموعات والقنوات.',
			'organization.manage.resourceLoadFailed' => ({required Object err}) => 'فشل التحميل: ${err}',
			'organization.manage.retry' => 'إعادة المحاولة',
			'organization.manage.groupSection' => 'مجموعات المؤسسة',
			'organization.manage.createGroup' => 'مجموعة جديدة',
			'organization.manage.creationRecoveryUnavailable' => 'نتيجة الإنشاء غير معروفة، حاول لاحقاً',
			'organization.manage.groupCreatedRenamePending' => ({required Object gid}) => 'تم إنشاء المجموعة (ID: ${gid})، ولكن لم يُحفظ الاسم',
			'organization.manage.groupNameHint' => 'اسم المجموعة',
			'organization.manage.groupEmpty' => 'لا توجد مجموعات مؤسسة بعد',
			'organization.manage.groupMembers' => ({required Object count}) => 'الأعضاء ${count}',
			'organization.manage.dissolveGroup' => 'حل المجموعة',
			'organization.manage.dissolveGroupTitle' => ({required Object name}) => 'حل 「${name}」؟',
			'organization.manage.dissolveGroupBody' => 'الحل غير قابل للتراجع؛ تنتهي العضوية لكن تبقى الرسائل السابقة وسجلات التدقيق.',
			'organization.manage.channelSection' => 'قنوات المؤسسة',
			'organization.manage.createChannel' => 'قناة جديدة',
			'organization.manage.channelNameHint' => 'اسم القناة',
			'organization.manage.channelPolicyNote' => 'قنوات المؤسسة مجانية وغير عامة دائماً: لا تظهر في الاستكشاف العام، ويشترك الأعضاء عبرها من مساحة العمل.',
			'organization.manage.channelEmpty' => 'لا توجد قنوات مؤسسة بعد',
			'organization.manage.channelSubscribers' => ({required Object count}) => 'المشتركون ${count}',
			'organization.manage.createChannelFailed' => 'فشل إنشاء القناة',
			'organization.manage.archiveChannel' => 'أرشفة القناة',
			'organization.manage.archiveChannelTitle' => ({required Object name}) => 'أرشفة 「${name}」؟',
			'organization.manage.archiveChannelBody' => 'بعد الأرشفة تخرج القناة من الواجهات العامة ولن يراها الأعضاء. يمكن التراجع عن الأرشفة.',
			'organization.manage.restoreChannel' => 'استعادة',
			'organization.manage.archivedChannelSection' => 'القنوات المؤرشفة',
			'organization.contactEntry.browserEntry' => 'فتح الدليل',
			'organization.contactEntry.loadFailed' => 'فشل تحميل بيانات المؤسسة',
			'organization.hub.adminCsGovernance' => 'حوكمة الدعم',
			'organization.hub.adminCsGovernanceDesc' => 'حصة المقاعد · تفعيل/إيقاف المقاعد',
			'organization.hub.sectionResources' => 'موارد المؤسسة',
			'organization.hub.sectionAdmin' => 'منطقة المسؤول',
			'organization.hub.zoneMembers' => 'الأعضاء',
			'organization.hub.zoneMembersDesc' => 'الدليل · استعراض حسب القسم',
			'organization.hub.zoneDepartments' => 'الأقسام',
			'organization.hub.zoneDepartmentsDesc' => 'دليل الأقسام والتسلسل',
			'organization.hub.zoneGroups' => 'المجموعات',
			'organization.hub.zoneGroupsDesc' => 'مجموعات المؤسسة · عبر إدارة المؤسسة',
			'organization.hub.zoneChannels' => 'القنوات',
			'organization.hub.zoneChannelsDesc' => 'قنوات المؤسسة · عبر إدارة المؤسسة',
			'organization.hub.zoneTools' => 'الأدوات',
			'organization.hub.zoneToolsDesc' => 'مساحات العمل · المشاريع والتعاون',
			'organization.hub.zoneOrgTools' => 'أدوات المؤسسة',
			'organization.hub.zoneOrgToolsDesc' => 'مشاريع ومهام مساحات العمل المصرح بها في هذه المؤسسة',
			'organization.hub.adminMembers' => 'إدارة الأعضاء',
			'organization.hub.adminMembersDesc' => 'الأدوار · إزالة الأعضاء',
			'organization.hub.adminInvitations' => 'إدارة الدعوات',
			'organization.hub.adminInvitationsDesc' => 'إنشاء الدعوات وإلغاؤها',
			'organization.hub.adminManage' => 'إدارة المؤسسة',
			'organization.hub.adminManageDesc' => 'مساحات العمل · المجموعات · القنوات',
			'organization.wsMembers.title' => ({required Object ws}) => 'أعضاء مساحة العمل · ${ws}',
			'organization.wsMembers.invite' => 'دعوة أعضاء',
			'organization.wsMembers.inviteHint' => 'الدعوة عبر المعالج الحالي (لمالك مساحة العمل فقط)',
			'organization.wsMembers.readOnlyHint' => 'عرض للقراءة فقط؛ عمليات الكتابة لمالك مساحة العمل وحده.',
			'organization.wsMembers.memberCount' => ({required Object count}) => 'الأعضاء ${count}',
			'organization.wsMembers.notFound' => 'مساحة العمل غير موجودة أو غير متاحة لك',
			'organization.wsMembers.roleOwner' => 'المالك',
			'organization.wsMembers.roleMember' => 'عضو',
			'organization.wsMembers.roleGuest' => 'ضيف',
			'organization.wsMembers.changeRole' => 'تغيير الدور',
			'organization.wsMembers.setRoleMember' => 'تعيين كعضو',
			'organization.wsMembers.setRoleGuest' => 'تعيين كضيف',
			'organization.wsMembers.transferOwner' => 'نقل الملكية',
			'organization.wsMembers.transferOwnerTitle' => ({required Object name}) => 'نقل ملكية "${name}"؟',
			'organization.wsMembers.transferOwnerBody' => 'بعد النقل لن تكون المالك؛ تنتقل صلاحيات الإدارة للطرف الآخر ويمكن نقلها مجددًا.',
			'organization.wsMembers.removeMember' => 'إزالة العضو',
			'organization.wsMembers.removeTitle' => ({required Object name}) => 'إزالة "${name}"؟',
			'organization.wsMembers.removeBody' => 'سيغادر العضو مساحة العمل؛ إذا كان لا يزال يملك مشاريع أو لديه مهام مفتوحة سيرفض الخادم العملية ويسرد التعارضات.',
			'organization.wsMembers.archivedReadOnly' => 'مساحة العمل مؤرشفة: عمليات كتابة الإدارة معطلة من الخادم.',
			'organization.tools.title' => 'أدوات المؤسسة',
			'organization.tools.titleWithOrg' => ({required Object name}) => '${name} · أدوات المؤسسة',
			'organization.tools.scopeNote' => 'تُعرض فقط مساحات العمل التي انضممت إليها في هذه المؤسسة ومشاريعها؛ المهام والمعالم داخل صفحة المشروع.',
			'organization.tools.archivedNote' => 'المؤسسة مؤرشفة: منطقة الأدوات للقراءة فقط.',
			'organization.tools.workspaceEmpty' => 'لا توجد مساحات عمل منضم إليها',
			'organization.tools.workspaceEmptyHint' => 'مساحات العمل في هذه المؤسسة التي لم تنضم إليها لا تظهر هنا.',
			'organization.tools.projectCount' => ({required Object count}) => 'المشاريع ${count}',
			'organization.tools.projectsEmpty' => 'لا توجد مشاريع',
			'organization.tools.projectsError' => ({required Object err}) => 'فشل تحميل المشاريع: ${err}',
			'organization.tools.moreInWorkspaceShell' => 'استعراض كل مساحات العمل',
			'organization.tools.moreInWorkspaceShellHint' => 'فتح مبدّل مساحات العمل العام (بين المؤسسات).',
			'organization.chart.zoomIn' => 'تكبير',
			'organization.chart.zoomOut' => 'تصغير',
			'organization.chart.fit' => 'ملاءمة النافذة',
			'organization.chart.expand' => 'توسيع الأقسام الفرعية',
			'organization.chart.collapse' => 'طي الأقسام الفرعية',
			'organization.chart.gestureHint' => 'اسحب للتنقل · اقرص للتكبير والتصغير',
			'organization.chart.directMembers' => ({required Object count}) => 'المرتبطون المباشرون: ${count}',
			'organization.experienceUi.cleanupRecordLabel' => 'السجلّات',
			'organization.experienceUi.cleanupResourcesTruncated' => 'يُعرض أول 20 عنصرًا فقط؛ وبعد المعالجة حدّث وتحقق من الباقي.',
			'organization.experienceUi.openPersonalTalkRecords' => 'عرض سجلّات اللقاءات المباشرة الشخصية',
			'organization.experienceUi.talkRecordCleanupPendingBody' => 'حُذفت السجلّات ولم يكتمل تنظيف الملفات بعد. يمكن عرض التقدم الفعلي؛ ولا يمكن تخطي قواعد الاستبقاء أو حماية المعالجة يدويًا.',
			'organization.experienceUi.talkRecordCleanupPendingTitle' => 'لا يزال تنظيف ملفات الصوت جاريًا',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingBody' => 'سلّم أولًا مسؤولية إدارة سجلّات اللقاءات المباشرة للمؤسسة. ولا يرفع التسليم إشارات الهويات التاريخية تلقائيًا.',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingTitle' => 'لم تُسلَّم سجلّات اللقاءات المباشرة للمؤسسة بعد',
			'organization.experienceUi.talkRecordPersonalPendingBody' => 'عالج أولًا سجلّات لقاءاتك المباشرة الشخصية ثم أعد فحص شروط حذف الحساب.',
			'organization.experienceUi.talkRecordPersonalPendingTitle' => 'سجلّات اللقاءات المباشرة الشخصية قيد المعالجة',
			'organization.experienceUi.talkRecordRetainedIdentityPendingBody' => 'لا تزال السجلّات التاريخية تشير إلى هذه الهوية، فلا يمكن إتمام حذف الحساب حاليًا. ولا يضمن تسليم السجلّات رفع هذه الإشارات.',
			'organization.experienceUi.talkRecordRetainedIdentityPendingTitle' => 'إشارات الهويات التاريخية قيد التحقق',
			'organization.experienceUi.unknownBlockerTitle' => 'لا تزال هناك بنود قيد المعالجة',
			'organization.experienceUi.viewTalkRecordCleanup' => 'عرض تقدم التنظيف',
			'organization.experienceUi.switchSpace' => 'تبديل المساحة',
			'organization.experienceUi.personalSpace' => 'المساحة الشخصية',
			'organization.experienceUi.enterpriseSpaces' => 'مساحات المؤسسة',
			'organization.experienceUi.currentSpace' => 'المساحة الحالية',
			'organization.experienceUi.enterpriseInfo' => 'بيانات المؤسسة',
			'organization.experienceUi.collaborationSpace' => 'مساحات التعاون',
			'organization.experienceUi.groupContent' => 'محتوى المجموعات',
			'organization.experienceUi.groupCollaboration' => 'التعاون في المجموعات',
			'organization.experienceUi.defaultWorkspace' => 'مساحة العمل الافتراضية',
			'organization.experienceUi.defaultAvailable' => 'تم الإعداد',
			'organization.experienceUi.defaultUnknown' => 'غير متاح مؤقتًا',
			'organization.experienceUi.defaultHint' => 'انضم إلى مساحة العمل المعنية للدخول إليها؛ الإعداد الافتراضي لا يمنح صلاحية الوصول تلقائيًا.',
			'organization.experienceUi.accountCheck' => 'فحوصات قبل حذف الحساب',
			'organization.experienceUi.workspaceContext' => ({required Object name}) => 'مساحة العمل: ${name}',
			'organization.experienceUi.noIntro' => 'لا يوجد وصف',
			'passport.loginHistoryToggle' => 'إظهار سجل تسجيل الدخول',
			'passport.hintEmail' => 'أدخل بريدك الإلكتروني',
			'passport.hintMobile' => 'أدخل رقم هاتفك',
			'passport.hintPassword' => 'أدخل كلمة المرور',
			'passport.hintVerifyCode' => 'أدخل رمز التحقق',
			'passport.getVerifyCode' => 'احصل على الرمز',
			'passport.oneKeyLogin' => 'تسجيل الدخول بنقرة واحدة',
			'passport.qrCodeExpired' => 'انتهت صلاحية رمز QR، امسحه ضوئياً من جديد',
			'passport.qrCodeUsed' => 'تم استخدام رمز QR هذا بالفعل',
			'passport.qrLoginCancelled' => 'تم إلغاء تسجيل الدخول',
			'passport.qrLoginConfirming' => 'جارٍ تسجيل الدخول...',
			'passport.qrLoginCancelledByMe' => 'تم إلغاء تسجيل الدخول',
			'passport.qrConnecting' => 'جارٍ الاتصال...',
			'passport.qrWebLoginTitle' => 'تأكيد تسجيل الدخول عبر الويب',
			'passport.qrWebLoginDesc' => 'يرجى تأكيد ما إذا كنت تريد تسجيل الدخول إلى هذا الحساب على الويب',
			'passport.qrLoginAction' => 'تأكيد تسجيل الدخول',
			'passport.qrLoginLoggedIn' => 'تم تسجيل الدخول',
			'passport.qrLoginSuccess' => 'تم تسجيل الدخول بنجاح',
			'passport.alipayNotSupportedWeb' => 'تسجيل الدخول عبر Alipay غير مدعوم على الويب',
			'passport.oneKeyNotSupportedWeb' => 'تسجيل الدخول بنقرة واحدة غير مدعوم على الويب',
			'passport.oneKeyInitFailed' => 'فشل تهيئة تسجيل الدخول بنقرة واحدة، حاول لاحقًا',
			'passport.oneKeyNoSimCard' => 'الشبكة الحالية غير مدعومة أو لا توجد شريحة SIM في الهاتف',
			'passport.cannotGetScreenSize' => 'تعذر الحصول على حجم الشاشة',
			'passport.oneKeyFailedRetry' => 'فشل تسجيل الدخول بنقرة واحدة، تحقق من الشبكة وحاول مجددًا',
			'splash.slogan' => 'تواصل بحرية وبدون قيود',
			'talkRecord.uploadProgressRegister' => 'جارٍ تحضير الرفع',
			'talkRecord.uploadProgressUpload' => 'جارٍ رفع الصوت',
			'talkRecord.uploadProgressConfirm' => 'جارٍ تأكيد الصوت',
			'talkRecord.uploadProgressSubmitting' => 'جارٍ إرسال الحفظ',
			'talkRecord.uploadProgressCompleted' => 'تم الإرسال؛ معالجة الصوت قيد الانتظار',
			'talkRecord.uploadProgressFailed' => 'الرفع غير مكتمل؛ يمكن إعادة المحاولة',
			'talkRecord.uploadProgressParts' => ({required Object confirmed, required Object total}) => 'المقاطع المؤكدة: ${confirmed}/${total}',
			'talkRecord.aiServicesTitle' => 'خدمات الذكاء الاصطناعي',
			'talkRecord.aiServicesSubtitle' => 'استخدم حسابات API الخاصة بك. يفرض المزوّدون رسوم الاستخدام.',
			'talkRecord.aiMinimaxTitle' => 'MiniMax',
			'talkRecord.aiZhipuTitle' => 'نموذج Zhipu GLM-5.3-Flash',
			'talkRecord.aiMinimaxPurpose' => 'تفريغ الصوت وتسميات مؤقتة للمتحدثين',
			'talkRecord.aiZhipuPurpose' => 'مسودات الملخصات والقرارات والإجراءات',
			'talkRecord.aiConfigured' => 'تم الإعداد على هذا الجهاز',
			'talkRecord.aiNotConfigured' => 'غير مُعدّ',
			'talkRecord.aiLoading' => 'جارٍ قراءة إعدادات الجهاز…',
			'talkRecord.aiDeviceOnlyNotice' => 'تُحفظ المفاتيح مشفّرة لهذا الحساب على هذا الجهاز فقط. لا تُرفع إلى IMBoy ولا تُضمّن في النسخ السحابية أو نقل الجهاز. أعد إدخالها على الجهاز الجديد.',
			'talkRecord.aiEnterprisePolicyNotice' => 'حفظ المفتاح لا يسمح بالمعالجة الخارجية. تحتاج تسجيلات المؤسسة إلى سماح سياسة المؤسسة والموافقة على كل طلب معالجة.',
			'talkRecord.aiMaxNotice' => 'يُستخدم API العام من Zhipu بفوترة منفصلة. لا تغطي خطة Coding Plan Max السنوية هذا الاستخدام تلقائيًا. ستُرسل النصوص المفرّغة إلى Zhipu.',
			'talkRecord.aiAudioExternalNotice' => 'يُرسل الصوت إلى MiniMax للتفريغ وقد تترتب رسوم. الحد لكل طلب 500 ثانية و50 ميغابايت؛ يتحقق مسار المعالجة من الصوت ويقسّمه.',
			'talkRecord.aiValidationNotice' => 'الحفظ لا يتحقق من المفتاح ولا يرسل صوتًا أو نصًا. قد يكون التحقق الفعلي مدفوعًا ويتطلب تأكيدًا منفصلًا.',
			'talkRecord.aiAccountChanged' => 'تغيّر الحساب أو الخادم. ارجع وافتح الصفحة مجددًا. مُسحت المدخلات.',
			'talkRecord.aiCredentialChanged' => 'تغيّرت إعدادات الجهاز أو لم تكتمل. أعد إدخال المفتاح وحفظه، أو ارجع وحاول مجددًا.',
			'talkRecord.aiInvalidKey' => 'أدخل من 16 إلى 4096 حرف ASCII من دون مسافات أو فواصل أسطر أو أحرف تحكم.',
			'talkRecord.aiStorageFailed' => 'تعذّرت قراءة التخزين الآمن أو الكتابة إليه. الإعداد غير مؤكّد. حاول مجددًا؛ لن يُستخدم تخزين بنص صريح.',
			'talkRecord.aiUnsupportedPlatform' => 'لم يتم التحقق من التخزين الآمن على هذه المنصة بعد. حفظ المفاتيح غير متاح.',
			'talkRecord.aiKeyPlaceholder' => 'أدخل مفتاح API',
			'talkRecord.aiReplacePlaceholder' => 'أدخل مفتاح API جديدًا؛ لا تتم تعبئة المفتاح المحفوظ مسبقًا',
			'talkRecord.aiSaveAction' => 'حفظ على هذا الجهاز',
			'talkRecord.aiReplaceAction' => 'استبدال مفتاح الجهاز',
			'talkRecord.aiDeleteAction' => 'حذف مفتاح الجهاز',
			'talkRecord.aiSaving' => 'جارٍ الحفظ…',
			'talkRecord.aiSaved' => 'تم الحفظ على هذا الجهاز. لم يتم التحقق من المفتاح بعد.',
			'talkRecord.aiDeleted' => 'حُذفت إعدادات الجهاز. تبقى التسجيلات والنتائج الحالية محفوظة.',
			'talkRecord.aiReplaceTitle' => 'هل تريد استبدال مفتاح الجهاز؟',
			'talkRecord.aiReplaceNotice' => 'يستبدل إعداد هذا الحساب لهذه الخدمة على هذا الجهاز فقط. لا تتأثر الحسابات الأخرى أو التسجيلات المحفوظة.',
			'talkRecord.aiDeleteTitle' => 'هل تريد حذف مفتاح الجهاز؟',
			'talkRecord.aiDeleteNotice' => 'يوقف الطلبات الجديدة لهذه الخدمة. تبقى التسجيلات والنتائج محفوظة. لا يمكن سحب الطلبات التي أُرسلت إلى المزوّد.',
			'talkRecord.aiCancel' => 'إلغاء',
			'talkRecord.aiDoubaoTitle' => 'خدمة Doubao Speech 2.0',
			'talkRecord.aiDoubaoPurpose' => 'تحويل الصوت إلى نص وتسميات مؤقتة للمتحدثين',
			'talkRecord.aiDoubaoExternalNotice' => 'يُرسل الصوت إلى Volcengine Doubao Speech للتفريغ وقد تُفرض رسوم من المزوّد. اضبط مفتاح API على هذا الجهاز؛ لا تُستخدم مفاتيح MiniMax مجددًا.',
			'talkRecord.aiDoubaoPendingNotice' => 'لم يتم ربط تفريغ Doubao بعد. يمكن حاليًا حفظ إعدادات الجهاز فقط. الحفظ لا يتحقق من الاتصال ولا يفعّل التفريغ.',
			'talkRecord.aiProviderPending' => 'لا يزال المزوّد يعالج الطلب. حُفظ التقدم. تابع لاحقًا للاستعلام دون إعادة إرسال الصوت.',
			'talkRecord.aiProviderCancel' => 'إيقاف التفريغ',
			'talkRecord.aiProviderCancelNotice' => 'يلغي صلاحيات IMBoy للمصدر والعمليات. لا يضمن إيقاف معالجة المزوّد أو استرداد الرسوم.',
			'talkRecord.aiProviderResubmit' => 'إرسال الصوت مجددًا',
			'talkRecord.aiProviderResubmitNotice' => 'ينشئ تفريغًا جديدًا وقد يسبب رسومًا مكررة. يبقى الطلب الأصلي. هل تؤكد إعادة الإرسال والموافقة على هذه المعالجة؟',
			'talkRecord.aiProviderCancelled' => 'توقف التفريغ. تم الاحتفاظ بالصوت الموجود.',
			'talkRecord.aiProviderResumePreparation' => 'متابعة إعداد التفريغ',
			'talkRecord.aiProviderResumeNotice' => 'لم تُرسل المهمة الأصلية إلى المزوّد. أعد تجهيز مصدر الصوت وفق الأذونات والموافقة الحالية.',
			'talkRecord.actionDelete' => 'حذف السجل',
			'talkRecord.actionExport' => 'تصدير النص',
			'talkRecord.actionPendingIntegration' => 'سيُربط هذا الإجراء في إصدار لاحق (تُفتح المشاركة/التصدير/الحذف بعد تكامل الوحدات المعنية)، والنسخة الحالية توفر المدخل فقط.',
			'talkRecord.actionShare' => 'إدارة المشاركة',
			'talkRecord.aiAsrOptionalNotice' => 'التفريغ بالذكاء الاصطناعي ميزة اختيارية، ويمكن حاليًا استخدام MiniMax المُعد. التسجيل وحده لا يحتاج أي مفتاح ذكاء اصطناعي.',
			'talkRecord.aiAsrProvider' => 'خدمة التفريغ',
			'talkRecord.aiProcessSummarize' => 'تلخيص على هذا الجهاز / متابعة',
			'talkRecord.aiProcessTranscribe' => 'تفريغ على هذا الجهاز / متابعة',
			'talkRecord.aiProcessingBalance' => 'رصيد المزوّد غير كافٍ. حُفظ التقدم وأُوقفت العملية؛ ولن تُعاد تلقائيًا.',
			'talkRecord.aiProcessingComplete' => 'أُرسلت النتيجة، فتحقق من النص الأصلي ومسودة الملخص.',
			'talkRecord.aiProcessingConsent' => 'لا يُرسل التطبيق الطلبات ولا يستعلم إلا في المقدمة. بعد قبول المزوّد قد تستمر المعالجة والفوترة خارج التطبيق. يُعاد التحقق من الأذونات والموافقة الحالية في كل خطوة. عند وجود معرّف مهمة لدى المزوّد يُستعلم فقط؛ وبدونه مع جهالة النتيجة يتوقف الإرسال دون إعادة تلقائية. وتنبيهات هذا الجهاز لا تضمن حدًا أقصى لمصروفات الحساب.',
			'talkRecord.aiProcessingKeyInvalid' => 'رفض المزوّد المفتاح. تحقق من إعداد هذا الجهاز في الإعدادات → خدمات الذكاء الاصطناعي؛ أُوقفت العملية ولن تُعاد تلقائيًا.',
			'talkRecord.aiProcessingRunning' => 'جارٍ المعالجة على هذا الجهاز، فأبقِ هذه الصفحة مفتوحة.',
			'talkRecord.aiProcessingStopped' => 'أُوقفت المعالجة وبقي التسجيل محفوظًا. تحقق من مفتاح هذا الجهاز وأذوناته وإعداداته والمدخلات؛ وإذا كان قد أُرسل دون تأكيد النتيجة فلن يُعاد الاستدعاء تلقائيًا.',
			'talkRecord.aiProcessingUnknown' => 'نتيجة المزوّد مجهولة وقد تكون فوّرت بالفعل. أُوقف الإرسال؛ ويجب التحقق يدويًا من المصروفات والتنفيذ الأصلي دون إعادة إرسال مباشرة.',
			'talkRecord.aiUnknownRecoveryConfirm' => 'تم التحقق، وأقبل احتمال فوترة مزدوجة',
			'talkRecord.aiUnknownRecoveryIntents' => 'رقم الكتلة / رقم الطلب المجهول',
			'talkRecord.aiUnknownRecoveryNotice' => 'لا يمكن التحقق من نتيجة الطلبات القديمة التالية وتكاليفها، وقد تكون فوّرت بالفعل. بعد التأكيد يُنشأ تنفيذ جديد لنفس المهمة ويُطلب مجددًا الكتل غير المؤكدة فقط، مع احتمال فوترة مزدوجة؛ وتبقى وقائع المجاهيل الأصلية ونتائجها محفوظة. والإلغاء لا يرسل طلب استعادة.',
			'talkRecord.aiUnknownRecoveryRun' => 'التنفيذ الأصلي',
			'talkRecord.aiUnknownRecoveryTitle' => 'تحقق من التنفيذ المجهول وأعد الطلب',
			'talkRecord.barControlsUnavailable' => 'توفر وحدة التسجيل أزرار التحكم، والنسخة الحالية عرض تجريبي فقط',
			'talkRecord.barExpandHint' => 'عرض حالة التسجيل',
			'talkRecord.barInterrupted' => 'انقطع التسجيل · الاستئناف يدوي',
			'talkRecord.barOriginOrgFallback' => 'مساحة المؤسسة',
			'talkRecord.barOriginPersonal' => 'المساحة الشخصية',
			'talkRecord.barOriginPrefix' => 'من',
			'talkRecord.barPaused' => 'متوقف مؤقتًا، ولا يُحتسب في مدة التسجيل',
			'talkRecord.barRecording' => 'جارٍ التسجيل · حفظ محلي على مقاطع',
			'talkRecord.changeConfirmAction' => 'تأكيد التغيير',
			'talkRecord.changeConfirmClearParticipants' => 'ستُمسح اختيارات المشاركين غير المنطبقة على الموقع الجديد',
			'talkRecord.changeConfirmKeepTitle' => 'سيُحتفظ بالعنوان والملاحظات المعبأة',
			'talkRecord.changeConfirmRecheck' => 'سيعاد التحقق من طريقة المعالجة وفق قدرات الموقع الجديد',
			'talkRecord.changeConfirmTarget' => ({required Object name}) => 'سيُحفظ في: ${name}',
			'talkRecord.changeConfirmTitle' => 'تغيير مكان الحفظ',
			'talkRecord.cleanupBlockedHoldBody' => 'حُذف السجل والمرفق محمي بحجز قانوني (Hold)؛ وسيستمر التنظيف بعد رفع الحجز.',
			'talkRecord.cleanupBlockedHoldTitle' => 'محمي بحجز قانوني',
			'talkRecord.cleanupBlockedRetentionBody' => 'حُذف السجل والمرفق محمي بقواعد الاستبقاء؛ وسيستمر التنظيف بعد انتهاء مدة الاستبقاء.',
			'talkRecord.cleanupBlockedRetentionTitle' => 'مدة الاستبقاء لم تنتهِ بعد',
			'talkRecord.cleanupCompleteBody' => 'اكتمل تنظيف السجل والمرفقات.',
			'talkRecord.cleanupCompleteTitle' => 'اكتمل التنظيف',
			'talkRecord.cleanupFailedBody' => 'لم يكتمل تنظيف المرفقات. حدّث الحالة؛ وعند استيفاء الشروط يمكن إعادة محاولة التنظيف.',
			'talkRecord.cleanupFailedTitle' => 'فشل التنظيف',
			'talkRecord.cleanupNoneBody' => 'لم يدخل السجل بعد في مسار التنظيف.',
			'talkRecord.cleanupNoneTitle' => 'لم يُقدَّم للتنظيف',
			'talkRecord.cleanupPendingBody' => 'قُدِّم إلى قائمة التنظيف؛ ولا يعني دخول القائمة حذف بايتات المرفقات فعلًا.',
			'talkRecord.cleanupPendingTitle' => 'التنظيف جارٍ',
			'talkRecord.cleanupProcessorUnconfirmed' => 'لا تزال مهمة المعالجة في طور التوقف أو التحقق، ولم يُؤكَّد تنظيف نسخ الصوت المؤقتة. حدّث لمتابعة التقدم.',
			'talkRecord.cleanupRetainedBody' => 'لا تزال بعض المرفقات مُشارًا إليها من أعمال أخرى مشروعة ولن تُحذف ماديًا حاليًا.',
			'talkRecord.cleanupRetainedTitle' => 'لا تزال المرفقات مُشارًا إليها من أعمال أخرى',
			'talkRecord.cleanupRetryAccepted' => 'قُدِّمت إعادة المحاولة وجارٍ قراءة أحدث حالة تنظيف؛ ودخول القائمة لا يعني حذف المرفق.',
			'talkRecord.cleanupRetryAction' => 'إعادة محاولة التنظيف',
			'talkRecord.cleanupRetryFailedBody' => 'فشلت إعادة محاولة التنظيف. حاول مجددًا لاحقًا.',
			'talkRecord.cleanupRetryPartial' => 'تُعاد المحاولة للمرفقات المستنفدة والمسموح بتنظيفها فقط؛ وتظل المرفقات المحمية محفوظة.',
			'talkRecord.cleanupRetryProtected' => 'لا يزال المرفق محميًا بحجز أو استبقاء أو مراجع صحيحة أخرى، فلا يمكن فرض التنظيف.',
			'talkRecord.cleanupRetryReconcile' => 'مطابقة نفس طلب إعادة المحاولة',
			'talkRecord.cleanupRetryRefreshFailed' => 'تعذّرت قراءة أحدث حالة، فحدّث وتحقق.',
			'talkRecord.cleanupRetryUnavailable' => 'يتعذر حاليًا تأكيد صلاحية إعادة محاولة التنظيف، فحدّث الحالة.',
			'talkRecord.cleanupRetryUnknown' => 'نتيجة التقديم لم تُؤكد بعد. حدّث وتحقق أولًا؛ وإعادة التقديم تعيد استخدام نفس الطلب.',
			'talkRecord.cleanupRetryWaiting' => 'لم تتحقق شروط إعادة المحاولة بعد. حدّث الحالة بعد انتهاء صلاحية قدرات الرفع أو المراجع الأخرى.',
			'talkRecord.cleanupRetrying' => 'جارٍ إعادة المحاولة…',
			'talkRecord.cleanupUnknownBody' => 'تعذّر جلب حالة التنظيف، فحدّث وأعد المحاولة.',
			'talkRecord.cleanupUnknownTitle' => 'حالة التنظيف مجهولة',
			'talkRecord.cleanupWriteOutcomeUnknown' => 'نتيجة كتابة المرفقات لم تُؤكد بعد ولم يكتمل التنظيف. سيحتفظ النظام بحالة الحماية ويتحقق المشغّلون منها؛ وحدّث لمتابعة التقدم.',
			'talkRecord.collabParticipantsCount' => ({required Object count}) => 'تم اختيار ${count} من الأشخاص',
			'talkRecord.collabParticipantsEmpty' => 'لم يُختر أي مشاركين',
			'talkRecord.collabParticipantsLabel' => 'المشاركون',
			'talkRecord.collabParticipantsUnavailable' => 'دليل المشاركين لم يُربط بعد؛ أنشئ السجل ثم امنح المشاركة.',
			'talkRecord.collabSectionSubtitle' => 'اختياري، ويُطبَّق على سجلّات المؤسسة فقط',
			'talkRecord.collabSectionTitle' => 'معلومات التعاون',
			'talkRecord.confirmProcessingUpload' => 'الموافقة على المعالجة والرفع',
			'talkRecord.contextOrgFallback' => 'المؤسسة الحالية',
			'talkRecord.contextPersonal' => 'المساحة الشخصية',
			'talkRecord.contextSectionTitle' => 'المساحة الحالية',
			'talkRecord.createRecord' => 'إنشاء سجل',
			'talkRecord.deleteBackToList' => 'العودة إلى القائمة',
			'talkRecord.deleteCleanupSectionTitle' => 'حالة تنظيف المرفقات',
			'talkRecord.deleteConfirmAction' => 'حذف',
			'talkRecord.deleteConfirmBodyPoint1' => 'بعد الحذف لن يُعرض نص السجل ولا ملخصه.',
			'talkRecord.deleteConfirmBodyPoint2' => 'يبدأ الحذف بإلغاء وصول الجميع؛ والنسخ المصدَّرة أو المحفوظة سابقًا لا يمكن استرجاعها.',
			'talkRecord.deleteConfirmBodyPoint3' => 'تُنظَّف المرفقات وفق قواعد الاستبقاء والمراجع؛ وتقديم التنظيف لا يعني حذف البايتات فورًا.',
			'talkRecord.deleteConfirmDialogContent' => 'بعد الحذف لن يُعرض النص؛ والنسخ المصدَّرة أو المحفوظة سابقًا لا يمكن استرجاعها.',
			'talkRecord.deleteConfirmTitle' => 'تأكيد حذف هذا السجل؟',
			'talkRecord.deleteConflictHint' => 'حدّث المستخدمون الآخرون السجل، فحدّث ثم أعد المحاولة.',
			'talkRecord.deleteDeleting' => 'جارٍ الحذف…',
			'talkRecord.deleteFailedBody' => 'فشل الحذف. حاول مجددًا لاحقًا.',
			'talkRecord.deleteOnlyOwner' => 'لا يمكن حذف السجل إلا منشئه.',
			'talkRecord.deleteRefreshStatus' => 'تحديث حالة التنظيف',
			'talkRecord.deleteStatusFixtureHint' => 'مرحلة المكوّنات: حالة التنظيف من أمثلة تجريبية، والتقدم الفعلي يأتي بعد التكامل.',
			'talkRecord.deleteStatusNoContentHint' => 'لم يعد يُعرض محتوى السجل.',
			'talkRecord.deleteStatusTitle' => 'حُذف السجل',
			'talkRecord.deleteTitle' => 'حذف السجل',
			'talkRecord.detailNoSpeechBody' => 'بقي التسجيل محفوظًا. لا يحتوي هذا التسجيل على كلام قابل للتفريغ.',
			'talkRecord.detailNoSpeechTitle' => 'لم يُكتشف كلام قابل للتفريغ',
			'talkRecord.detailRecordOnlyBody' => 'لم يُطلب التفريغ؛ فلا نص أصلي ولا ملخص حاليًا. يمكن الاستماع إلى التسجيل، وترقية التفريغ متاحة بعد الاجتماع.',
			'talkRecord.detailRecordOnlyTitle' => 'هذا السجل يحفظ التسجيل فقط',
			'talkRecord.detailTranscribeFailedBodyEditor' => 'فشل التفريغ ويظل التسجيل قابلًا للاستماع. يمكنك إعادة محاولة التفريغ.',
			'talkRecord.detailTranscribeFailedBodyViewer' => 'فشل التفريغ ويظل التسجيل قابلًا للاستماع. اطلب من المنشئ إعادة المحاولة.',
			'talkRecord.detailTranscribeFailedTitle' => 'فشل التفريغ',
			'talkRecord.detailTranscribeRetry' => 'إعادة محاولة التفريغ',
			'talkRecord.detailTranscribingBody' => 'سيُعرض النص الأصلي هنا بعد توليده؛ ولا تُعرض مدة إنجاز متوقعة أثناء المعالجة.',
			'talkRecord.detailTranscribingTitle' => 'التفريغ جارٍ',
			'talkRecord.durationLabel' => 'المدة',
			'talkRecord.emptyNeverCreatedSubtitle' => 'بعد التواصل وجهًا لوجه، احفظ هنا التسجيل والتفريغ',
			'talkRecord.emptyNeverCreatedTitle' => 'لا توجد سجلّات لقاءات مباشرة بعد',
			'talkRecord.emptyNoMatchSubtitle' => 'لا نتائج وفق التصفية أو كلمات البحث الحالية، فعدّل ثم أعد المحاولة',
			'talkRecord.emptyNoMatchTitle' => 'لا سجلّات مطابقة',
			'talkRecord.entrySubtitleOrg' => 'سجلّات تعاون الفريق للاجتماعات واللقاءات',
			'talkRecord.entrySubtitlePersonal' => 'تسجيلات وتفريغات التواصل وجهًا لوجه',
			'talkRecord.entryTitle' => 'سجلّات اللقاءات المباشرة',
			'talkRecord.exportBlockedInstancePolicy' => 'لم تُفعّل قدرة التصدير على هذه النسخة، فلا يمكن التصدير حاليًا.',
			'talkRecord.exportBlockedNoGrant' => 'دورك الحالي لا يملك إذن التصدير؛ ويتطلب التصدير تفويضًا من المنشئ أو سياسة تسمح به.',
			'talkRecord.exportBlockedOrgPolicy' => 'عطّلت سياسة المؤسسة التصدير، فلا يمكن التصدير حاليًا.',
			'talkRecord.exportBlockedUnknown' => 'تعذّر تأكيد سياسة التصدير الحالية، فلا يمكن التصدير حاليًا.',
			'talkRecord.exportCapabilitySectionTitle' => 'قدرات التصدير',
			'talkRecord.exportConflictHint' => 'حدّث المستخدمون الآخرون السجل، فحدّث ثم أعد المحاولة.',
			'talkRecord.exportDownload' => 'حفظ الملف المصدَّر',
			'talkRecord.exportDownloadCancelled' => 'أُلغي الحفظ، ويمكن الحفظ مجددًا.',
			'talkRecord.exportDownloadFailed' => 'فشل التنزيل أو الحفظ، أعد المحاولة',
			'talkRecord.exportDownloadReady' => 'حُفظ الملف؛ وهو نسخة مستقلة، وإلغاء الأذونات لا يحذف هذه النسخة.',
			'talkRecord.exportDownloading' => 'جارٍ التنزيل والتحضير للحفظ…',
			'talkRecord.exportExpiredBody' => 'انتهت صلاحية رابط التنزيل، فأعد توليد التصدير.',
			'talkRecord.exportExpiredTitle' => 'انتهت صلاحية التصدير',
			'talkRecord.exportExpiresAt' => ({required Object date}) => 'صالح حتى ${date}',
			'talkRecord.exportFailedBody' => 'فشل توليد التصدير، أعد المحاولة.',
			'talkRecord.exportFixtureHint' => 'مرحلة المكوّنات: رابط التنزيل مثال تجريبي ولا يُنتج ملفًا حقيقيًا.',
			'talkRecord.exportFormatHint' => 'يحتوي التصدير على النصوص فقط، دون الصوت ومعلومات المشاركين غير المصرّح بها.',
			'talkRecord.exportFormatMd' => 'Markdown .md',
			'talkRecord.exportFormatSectionTitle' => 'صيغة التصدير',
			'talkRecord.exportFormatTxt' => 'نص عادي .txt',
			'talkRecord.exportGenerate' => 'توليد التصدير',
			'talkRecord.exportGenerating' => 'جارٍ التوليد…',
			'talkRecord.exportIndependentCopyAck' => 'أدركت أن النسخة المستقلة المصدَّرة لا يمكن استرجاعها',
			'talkRecord.exportIndependentCopyBody' => 'يولّد التصدير نسخة مستقلة؛ ولا يمكن بعد التوليد استرجاعها بحذف السجل أو إلغاء الأذونات.',
			'talkRecord.exportIndependentCopyTitle' => 'تنبيه النسخة المستقلة',
			'talkRecord.exportQueuedBody' => 'قُدِّم طلب التوليد؛ ودخول القائمة لا يعني اكتمال التوليد، فحدّث الحالة لاحقًا.',
			'talkRecord.exportQueuedTitle' => 'التصدير في قائمة الانتظار',
			'talkRecord.exportReadyBody' => 'يمكن تنزيل الملف المصدَّر؛ ورابط التنزيل صالح لمدة قصيرة ويحتاج التوليد مجددًا بعد انتهائه.',
			'talkRecord.exportReadyTitle' => 'التصدير جاهز',
			'talkRecord.exportRefreshState' => 'تحديث الحالة',
			'talkRecord.exportRegenerate' => 'إعادة التوليد',
			'talkRecord.exportRemaining' => ({required Object minutes}) => 'متبقٍ نحو ${minutes} دقيقة',
			'talkRecord.exportTitle' => 'تصدير النص',
			_ => null,
		} ?? switch (path) {
			'talkRecord.fieldTitleLabel' => 'العنوان',
			'talkRecord.fieldTitlePlaceholder' => 'اختياري، لتسهيل الوصول لاحقًا',
			'talkRecord.filterAll' => 'الكل',
			'talkRecord.filterOwned' => 'أنشأتها',
			'talkRecord.filterShared' => 'مُشاركة معي',
			'talkRecord.grantEditCandidateEmpty' => 'لا يوجد مرشحون للتخويل',
			'talkRecord.grantEditCandidateSearchHint' => 'ابحث بالاسم أو الحساب',
			'talkRecord.grantEditCandidateSection' => 'اختر الشخص المراد تخويله',
			'talkRecord.grantEditCandidatesUnavailable' => 'دليل المرشحين غير متاح مؤقتًا، فحاول مجددًا لاحقًا.',
			'talkRecord.grantEditConflict' => 'حدّث المستخدمون الآخرون التخويل؛ فعُد وحدّث القائمة ثم أعد المحاولة، وقد حُفظت إعداداتك.',
			'talkRecord.grantEditExpiresHint' => 'اختياري؛ عند التعيين يفقد الشخص الوصول تلقائيًا عند الانتهاء.',
			'talkRecord.grantEditExpiresOn' => ({required Object date}) => 'ينتهي في ${date}',
			'talkRecord.grantEditExpiresSectionTitle' => 'وقت الانتهاء',
			'talkRecord.grantEditExportBlockedOrg' => 'عطّلت سياسة المؤسسة التصدير، فلا يمكن تمكينه في التخويل.',
			'talkRecord.grantEditExportBlockedUnknown' => 'تعذّر تأكيد سياسة التصدير الحالية، فلا يمكن تمكين التصدير حاليًا.',
			'talkRecord.grantEditExportSectionTitle' => 'السماح بالتصدير',
			'talkRecord.grantEditGranteeLabel' => 'الشخص المخوَّل',
			'talkRecord.grantEditRoleEditorHint' => 'يدقق النص الأصلي والمتحدثين ويحرر الملاحظات المشتركة؛ ولا يدير المشاركة أو يحذف.',
			'talkRecord.grantEditRoleSectionTitle' => 'الدور',
			'talkRecord.grantEditRoleViewerHint' => 'يعرض السجل ويستمع للصوت دون تعديل المحتوى.',
			'talkRecord.grantEditSave' => 'حفظ الأذونات',
			'talkRecord.grantEditSaveFailed' => 'فشل الحفظ. حاول مجددًا لاحقًا، وقد حُفظت إعداداتك.',
			'talkRecord.grantEditSaving' => 'جارٍ المعالجة…',
			'talkRecord.grantEditTitle' => 'تعديل الأذونات',
			'talkRecord.grantEditTitleNew' => 'إضافة تخويل',
			'talkRecord.invalidBack' => 'رجوع',
			'talkRecord.invalidBody' => 'يتعذر عرض هذا المحتوى حاليًا، فقد لا يكون موجودًا أو لا تملك صلاحية العرض.',
			'talkRecord.invalidTitle' => 'غير متاح للعرض مؤقتًا',
			'talkRecord.keepRecordingLocal' => 'عدم المعالجة الآن والإبقاء على الجهاز',
			'talkRecord.listTitle' => 'سجلّات اللقاءات المباشرة',
			'talkRecord.loadFailedAction' => 'إعادة المحاولة',
			'talkRecord.loadFailedTitle' => 'فشل تحميل السجل',
			'talkRecord.localDraftBadge' => 'مسودة محلية',
			'talkRecord.markDefaultText' => 'نقطة مهمة يدوية',
			'talkRecord.markPillPrefix' => 'نقطة مهمة',
			'talkRecord.maxDurationHint' => ({required Object minutes}) => 'الحد الأقصى لكل تسجيل ${minutes} دقيقة',
			'talkRecord.micDeniedMessage' => 'تحتاج سجلّات اللقاءات المباشرة إلى الميكروفون لتسجيل الأصوات في الموقع. الإذن مرفوض حاليًا؛ أعد المحاولة أو فعّله من إعدادات النظام.',
			'talkRecord.micDeniedTitle' => 'مطلوب إذن الميكروفون',
			'talkRecord.micOpenSettings' => 'الذهاب إلى الإعدادات',
			'talkRecord.micRetry' => 'إعادة المحاولة',
			'talkRecord.microphoneStopUnconfirmed' => 'لم يُؤكَّد إيقاف التسجيل، فأعد محاولة الإيقاف؛ وإذا استمر الفشل فأغلق التطبيق وتحقق من مؤشر الميكروفون في النظام.',
			'talkRecord.moreActionsCancel' => 'إلغاء',
			'talkRecord.moreActionsTitle' => 'المزيد من الإجراءات',
			'talkRecord.notesCancel' => 'إلغاء',
			'talkRecord.notesConflictHint' => 'حدّث المستخدمون الآخرون الملاحظات، فحدّث ثم أعد المحاولة، وقد حُفظ إدخالك.',
			'talkRecord.notesEditAction' => 'تحرير',
			'talkRecord.notesEmpty' => 'لا ملاحظات إضافية بعد',
			'talkRecord.notesFailedHint' => 'فشل الحفظ. حاول مجددًا لاحقًا، وقد حُفظ إدخالك.',
			'talkRecord.notesPlaceholder' => 'أضف خلاصات الاجتماع ومعلومات الخلفية وغيرها',
			'talkRecord.notesReadonlyHint' => 'تُشارك مع السجل، وهي للقراءة فقط حاليًا.',
			'talkRecord.notesSave' => 'حفظ الملاحظات',
			'talkRecord.notesSavedHint' => 'حُفظت الملاحظات',
			'talkRecord.notesSharedHint' => 'تُشارك مع السجل ويراها كل من يستطيع عرض هذا السجل.',
			'talkRecord.notesTitle' => 'ملاحظات إضافية مشتركة',
			'talkRecord.noticeCheckbox' => 'أبلغتُ الحاضرين بهذا التسجيل وطريقة معالجته',
			'talkRecord.noticeHint' => 'قبل بدء التسجيل يجب تأكيد الإبلاغ أولًا',
			'talkRecord.notificationRequiredMessage' => 'لإبقاء التسجيل في الخلفية مرئيًا، اسمح بإشعارات التطبيق وفعّل قناة إشعارات التسجيل في إعدادات النظام. بعد التفعيل عُد إلى هذه الصفحة وأعد المحاولة؛ ولم يبدأ هذا التسجيل بعد.',
			'talkRecord.notificationRequiredTitle' => 'تفعيل إشعارات التسجيل',
			'talkRecord.openNotificationSettings' => 'الذهاب إلى إعدادات الإشعارات',
			'talkRecord.participantsAddGuest' => 'إضافة ضيف',
			'talkRecord.participantsConflict' => 'حُدّثت القائمة إلى أحدث محتوى. تحقق ثم أعد التحرير.',
			'talkRecord.participantsGuestLabel' => 'اسم الضيف أو وسمه',
			'talkRecord.participantsInfoHint' => 'المشاركون لتوثيق الحاضرين فعليًا فقط؛ ولا يشاركون السجل تلقائيًا ولا يعني تحقق المتحدثين.',
			'talkRecord.participantsInvalid' => 'اختر 100 شخص كحد أقصى؛ ويجب أن تكون أوسمة الضيوف من 1 إلى 120 حرفًا وغير مكررة. وقد تكون الأهلية تغيّرت، فتحقق من القائمة.',
			'talkRecord.participantsNoResults' => 'لا جهات اتصال أو زملاء مطابقون، فجرّب البحث.',
			'talkRecord.participantsRemove' => 'إزالة مشارك',
			'talkRecord.participantsSaveFailed' => 'تعذّر تأكيد نتيجة الحفظ، وقد حُفظ اختيارك؛ فأعد المحاولة أو حدّث.',
			'talkRecord.playbackPauseLabel' => 'إيقاف مؤقت',
			'talkRecord.playbackPlayLabel' => 'تشغيل',
			'talkRecord.playbackProgressLabel' => ({required Object position, required Object duration}) => 'تقدم التشغيل ${position} / ${duration}',
			'talkRecord.playbackTicketFailed' => 'جلسة التشغيل غير متاحة، أعد المحاولة',
			'talkRecord.playbackUnavailable' => 'لا توجد صلاحية إعادة استماع',
			'talkRecord.prepareTitle' => 'سجل لقاء مباشر جديد',
			'talkRecord.processingReasonLoadFailed' => 'تعذّر جلب قدرات المعالجة، وسيعامل هذا التسجيل كتسجيل فقط.',
			'talkRecord.processingReasonQuota' => 'حصة التفريغ غير متاحة مؤقتًا، وسيُحفظ التسجيل فقط؛ ولا يتأثر التسجيل.',
			'talkRecord.processingReasonUnavailable' => 'لم تُهيَّأ خدمة تفريغ على هذه النسخة، وسيُحفظ التسجيل فقط.',
			'talkRecord.processingRecordOnly' => 'تسجيل فقط',
			'talkRecord.processingRecordOnlyHint' => 'يحفظ التسجيل فقط ويمكن الاستماع إليه في أي وقت؛ ويمكن ترقية التفريغ من صفحة التفاصيل بعد الاجتماع.',
			'talkRecord.processingRecoveryHint' => 'حُدّث إشعار المعالجة أو إعداد المعالِج. بعد التأكيد سيتم الرفع وفق النسخة الحالية أدناه وتنفيذ طريقة المعالجة المختارة أصلًا؛ ودون تغيير الإشعار التاريخي عند بدء التسجيل.',
			'talkRecord.processingRecoveryTitle' => 'تأكيد معالجة التسجيل',
			'talkRecord.processingRecoveryUnavailable' => 'المعالِج غير متاح حاليًا. سيبقى التسجيل على هذا الجهاز ويمكن رفعه بعد الاستعادة.',
			'talkRecord.processingSectionTitle' => 'طريقة المعالجة',
			'talkRecord.processingSummarize' => 'تفريغ وتلخيص',
			'talkRecord.processingTranscribe' => 'تفريغ إلى نص',
			'talkRecord.recordingUnavailableMessage' => 'تحقق من عدم وجود تسجيل غير منتهٍ، ومن إذن الميكروفون ومساحة التخزين على الجهاز. حُفظت المسودات والمقاطع الموجودة.',
			'talkRecord.recordingUnavailableTitle' => 'يتعذر بدء التسجيل مؤقتًا',
			'talkRecord.resultBack' => 'رجوع',
			'talkRecord.retentionPolicyLabel' => 'مدة الاستبقاء',
			'talkRecord.retryRecordingUpload' => 'إعادة محاولة الرفع',
			'talkRecord.returnToPlayback' => 'العودة إلى موضع التشغيل',
			'talkRecord.roleEditor' => 'محرر',
			'talkRecord.roleEditorHint' => 'يمكنك تدقيق النص الأصلي والمتحدثين وتحرير الملاحظات المشتركة؛ وتدير المشاركة والحذف من المنشئ.',
			'talkRecord.roleOwner' => 'المنشئ',
			'talkRecord.roleViewer' => 'قارئ',
			'talkRecord.saveLocationEmpty' => 'لا توجد أماكن حفظ متاحة للاختيار',
			'talkRecord.saveLocationOrgSection' => 'المؤسسات المصرّح بها',
			'talkRecord.saveLocationPersonalSection' => 'شخصي',
			'talkRecord.saveLocationTitle' => 'مكان الحفظ',
			'talkRecord.saveLocationWorkspaceOptional' => 'بدون مساحة عمل',
			'talkRecord.saveToChangeAction' => 'تغيير',
			'talkRecord.saveToSectionTitle' => 'الحفظ في',
			'talkRecord.searchHint' => 'البحث في سجلّات اللقاءات المباشرة',
			'talkRecord.segmentAdoptServer' => 'اعتماد نسخة الخادم',
			'talkRecord.segmentConflictBody' => 'حُفظ إدخالك، فقارنه بأحدث نسخة الخادم ثم أعد الإرسال؛ وعند الحفظ يكون إدخالك هو المعتمد.',
			'talkRecord.segmentConflictTitle' => 'تعارض إصدارات: عدّل المستخدمون الآخرون النص الأصلي',
			'talkRecord.segmentEditLabel' => 'تدقيق النص',
			'talkRecord.segmentEditPlaceholder' => 'تعديل نص التفريغ',
			'talkRecord.segmentEditTitle' => 'تدقيق المقطع',
			'talkRecord.segmentHumanEditedPill' => 'مراجَع يدويًا',
			'talkRecord.segmentListenLabel' => ({required Object time}) => 'إعادة استماع ${time}',
			'talkRecord.segmentOriginalLabel' => 'النسخة الأصلية',
			'talkRecord.segmentResubmit' => 'إعادة الإرسال',
			'talkRecord.segmentRowSemanticLabel' => ({required Object speaker, required Object time}) => 'كلمة ${speaker} عند ${time}',
			'talkRecord.segmentSave' => 'حفظ التدقيق',
			'talkRecord.segmentSaveFailed' => 'فشل الحفظ. حاول مجددًا لاحقًا، وحُفظ الإدخال.',
			'talkRecord.segmentTimeLabel' => ({required Object time}) => 'اللحظة ${time}',
			'talkRecord.shareAddEntryOrg' => 'إضافة زملاء',
			'talkRecord.shareAddEntryPersonal' => 'إضافة جهة اتصال',
			'talkRecord.shareAddHintOrg' => 'يمكن تخويل الزملاء في المؤسسة الحالية المستوفين لأذونات مساحة العمل',
			'talkRecord.shareAddHintPersonal' => 'يمكن تخويل جهات الاتصال الموجودة',
			'talkRecord.shareAllowExportPill' => 'قابل للتصدير',
			'talkRecord.shareCardSendCancelled' => 'أُلغي الإرسال، ولم تُرسل بطاقة جديدة.',
			'talkRecord.shareCardSendFailed' => 'فشل الإرسال، أعد المحاولة',
			'talkRecord.shareCardSendPending' => 'أُضيف إلى قائمة الإرسال دون تأكيد من الخادم بعد؛ فتحقق داخل المحادثة، ولن تُنشئ إعادة المحاولة رسالة مكررة.',
			'talkRecord.shareCardSenderUnavailable' => 'يتعذر فتح منتقي المحادثات مؤقتًا، فعُد ثم أعد المحاولة.',
			'talkRecord.shareCardSending' => 'جارٍ المعالجة…',
			'talkRecord.shareCardSent' => 'أُرسلت البطاقة (مثال)',
			'talkRecord.shareConflictHint' => 'حدّث المستخدمون الآخرون التخويل، فحدّث ثم أعد المحاولة.',
			'talkRecord.shareEditorCannotManageAcl' => 'لا يدير المحرر أذونات المشاركة ولا يحذف السجل؛ وللتعديل تواصل مع المنشئ.',
			'talkRecord.shareEmptyBody' => 'هذا السجل مرئي لك فقط افتراضيًا؛ وبعد تخويل صريح يمكن للطرف الآخر العرض والاستماع.',
			'talkRecord.shareEmptyTitle' => 'لم يُخوَّل أي شخص بعد',
			'talkRecord.shareExpiresPill' => ({required Object date}) => 'صالح حتى ${date}',
			'talkRecord.shareGrantEditAction' => 'تحرير',
			'talkRecord.shareGrantRevokeAction' => 'إلغاء',
			'talkRecord.shareGrantRoleEditor' => 'يمكنه التدقيق والتحرير',
			'talkRecord.shareGrantRoleViewer' => 'يمكنه العرض والاستماع',
			'talkRecord.shareManageTitle' => 'إدارة المشاركة',
			'talkRecord.shareMyPermissionNone' => 'لا تملك حاليًا معلومات تخويل لهذا السجل؛ وتدير المشاركة من المنشئ.',
			'talkRecord.shareMyPermissionReadonly' => 'يمكنك عرض هذا السجل والاستماع إليه؛ وأذونات المشاركة يديرها المنشئ.',
			'talkRecord.shareMyPermissionTitle' => 'صلاحيتي',
			'talkRecord.shareOwnerRowHint' => 'يمكن للمنشئ دائمًا عرض المشاركة وإدارتها',
			'talkRecord.shareOwnerRowLabel' => 'أنا · المنشئ',
			'talkRecord.shareRevokeConfirmAction' => 'إلغاء',
			'talkRecord.shareRevokeConfirmBody' => 'سيفقد الوصول إلى السجل الأصلي. والنسخ المصدَّرة أو المحفوظة سابقًا لا يمكن استرجاعها.',
			'talkRecord.shareRevokeConfirmTitle' => ({required Object name}) => 'إلغاء وصول ${name}؟',
			'talkRecord.shareRevokeFailedBody' => 'فشل الإلغاء. حاول مجددًا لاحقًا.',
			'talkRecord.shareRevokeFailedTitle' => 'تعذّر الإلغاء',
			'talkRecord.shareRosterSectionTitle' => 'من يمكنه العرض',
			'talkRecord.shareSaveFeedback' => 'حُفظت الأذونات',
			'talkRecord.shareSendCard' => 'إرسال البطاقة',
			'talkRecord.shareSendCardHint' => 'يولّد بطاقة سجل لقاء مباشر وترسل لزميل؛ وعند فتحها يسري العرض وفق صلاحياته.',
			'talkRecord.shareSendNeedsGrant' => 'أضف تخويلًا أولًا لتتمكن من إرسال بطاقة المشاركة.',
			'talkRecord.shareVisibilityOfRecord' => ({required Object visibility}) => 'نطاق رؤية السجل الحالي: ${visibility}',
			'talkRecord.shareVisibilityOwnerOnly' => 'مرئي لي فقط',
			'talkRecord.shareVisibilitySectionTitle' => 'نطاق الرؤية الحالي',
			'talkRecord.shareVisibilityShared' => ({required Object count}) => 'مُشارك للعرض مع ${count} من الأشخاص',
			'talkRecord.speakerAnonymousPill' => 'مجهول',
			'talkRecord.speakerAudition' => 'استماع للمقطع',
			'talkRecord.speakerClaimConflict' => 'ادّعى شخص آخر هذا المتحدث، فاطلب من المنشئ التصحيح يدويًا.',
			'talkRecord.speakerClaimSelf' => 'أنا هو',
			'talkRecord.speakerDirectoryUnavailable' => 'دليل المشاركين لم يُربط بعد، ويتعذر اختيار الزملاء حاليًا؛ ويمكن تعيين اسم عرض أولًا.',
			'talkRecord.speakerManualPill' => 'وسم يدوي',
			'talkRecord.speakerMarkColleague' => 'وسم زميل',
			'talkRecord.speakerSelfClaimPill' => 'ادعاء ذاتي',
			'talkRecord.speakerSetName' => 'تعيين اسم العرض',
			'talkRecord.speakerSetNameConfirm' => 'حفظ',
			'talkRecord.speakerSetNameTitle' => 'تعيين اسم العرض',
			'talkRecord.speakerSourceHint' => 'هذه النسبة وسم يدوي أو ادعاء ذاتي، ولا تُعد توثيقًا للهوية.',
			'talkRecord.speakerUnknown' => 'متحدث مجهول',
			'talkRecord.speakersEntry' => 'تدقيق المتحدثين',
			'talkRecord.speakersScopeHint' => 'تسري إعدادات المتحدثين على هذا السجل فقط؛ والوسم اليدوي لا يعادل توثيقًا ولا يُنشئ بصمة صوتية.',
			'talkRecord.speakersTitle' => 'تدقيق المتحدثين',
			'talkRecord.startRecording' => 'بدء التسجيل',
			'talkRecord.statusAssembling' => 'جارٍ تجميع الصوت',
			'talkRecord.statusNoSpeech' => 'لم يُكتشف كلام قابل للتفريغ',
			'talkRecord.statusRecordOnly' => 'تسجيل فقط',
			'talkRecord.statusRecording' => 'جارٍ التسجيل',
			'talkRecord.statusTranscribeFailed' => 'فشل التفريغ، ويظل التسجيل قابلًا للاستماع',
			'talkRecord.statusTranscribeQueued' => 'التفريغ في قائمة الانتظار',
			'talkRecord.statusTranscribeReady' => 'مفرَّغ',
			'talkRecord.statusTranscribeRunning' => 'جارٍ التفريغ',
			'talkRecord.statusUploadFailed' => 'فشل الرفع، ويمكن إعادة المحاولة',
			'talkRecord.statusUploading' => 'جارٍ الرفع',
			'talkRecord.statusVerifying' => 'جارٍ التحقق من الرفع',
			'talkRecord.summaryActionsTitle' => 'مسودة المهام',
			'talkRecord.summaryAssigneeUnset' => 'المسؤول غير محدد',
			'talkRecord.summaryDecisionsTitle' => 'أهم ما نوقش',
			'talkRecord.summaryDraftBadge' => 'مسودة بتنظيم الذكاء الاصطناعي · تحقق قبل الاستخدام',
			'talkRecord.summaryFailed' => 'فشل توليد الملخص. حاول مجددًا لاحقًا.',
			'talkRecord.summaryJumpToSource' => 'عرض المصدر في النص',
			'talkRecord.summaryNoSource' => 'لا نص أصلي بعد، فلا يمكن توليد الملخص حاليًا.',
			'talkRecord.summaryNotGenerated' => 'وُلّد النص الأصلي، ولم يُطلب الملخص بعد.',
			'talkRecord.summaryQueued' => 'الملخص في قائمة الانتظار وسيُعرض بعد توليده.',
			'talkRecord.summaryRunning' => 'جارٍ تنظيم الملخص وسيُعرض بعد توليده.',
			'talkRecord.summarySectionTitle' => 'الملخص',
			'talkRecord.summaryStaleBanner' => 'حُدّث النص الأصلي أو النسب، وقد يكون الملخص قديمًا',
			'talkRecord.summaryUnavailable' => 'لم تُهيَّأ خدمة ملخص على هذه النسخة.',
			'talkRecord.tabSummary' => 'الملخص',
			'talkRecord.tabTranscript' => 'النص الأصلي',
			'talkRecord.transcriptEmpty' => 'لا مقاطع نص أصلي بعد',
			'talkRecord.transcriptHitCount' => ({required Object count}) => 'عدد الإصابات ${count}، انقر اللحظة للاستماع وتحديد الموضع',
			'talkRecord.transcriptNoHit' => 'لا مقاطع مطابقة',
			'talkRecord.transcriptSearchHint' => 'البحث بكلمات النص الأصلي',
			'talkRecord.transferBackToDetail' => 'العودة إلى التفاصيل',
			'talkRecord.transferCandidateEmpty' => 'لا زملاء مرشحون مستوفون للشروط',
			'talkRecord.transferCandidateHint' => 'المرشحون زملاء في المؤسسة الحالية يستوفون أذونات مساحة العمل؛ والقرار النهائي للأهلية على الخادم.',
			'talkRecord.transferCandidateSectionTitle' => 'اختيار المسؤول الجديد',
			'talkRecord.transferConfirmAction' => 'تأكيد التسليم',
			'talkRecord.transferConfirmKeepOff' => 'لن تحتفظ بعد التسليم بصلاحية العرض ولن تتمكن من إدارة هذا السجل.',
			'talkRecord.transferConfirmKeepOn' => 'تحتفظ بعد التسليم بصلاحية العرض، وتؤول الإدارة إلى المسؤول الجديد.',
			'talkRecord.transferConfirmTarget' => ({required Object name}) => 'ستُسلَّم مسؤولية الإدارة إلى: ${name}',
			'talkRecord.transferConfirmTitle' => 'تأكيد تسليم مسؤولية الإدارة؟',
			'talkRecord.transferConflictHint' => 'حدّث المستخدمون الآخرون السجل، فحدّث ثم أعد المحاولة.',
			'talkRecord.transferCreatedByHint' => 'يبقى سجل المنشئ دون تغيير؛ وهذا الإجراء مستقل عن أذونات المشاركة.',
			'talkRecord.transferFailedBody' => 'فشل التسليم. حاول مجددًا لاحقًا.',
			'talkRecord.transferKeepDefaultHint' => 'الافتراضي عدم الاحتفاظ: بعد التسليم لن تتمكن من الوصول إلى هذا السجل.',
			'talkRecord.transferKeepOnHint' => 'عند الاحتفاظ يمكنك مواصلة العرض والاستماع، وتدير المشاركة والحذف من المسؤول الجديد.',
			'talkRecord.transferKeepSectionTitle' => 'وصول المسؤول السابق',
			'talkRecord.transferKeepViewer' => 'الاحتفاظ بصلاحية العرض بعد التسليم',
			'talkRecord.transferOnlyOwner' => 'لا يستطيع تسليم مسؤولية الإدارة إلا المسؤول الحالي.',
			'talkRecord.transferPersonalUnsupported' => 'لا يُدعَم تسليم مسؤولية الإدارة للسجلّات الشخصية حاليًا.',
			'talkRecord.transferScopeHint' => 'يغيّر التسليم المسؤول فقط؛ ويبقى انتماء السجل (المؤسسة ومساحة العمل) دون تغيير.',
			'talkRecord.transferSubmit' => 'تسليم مسؤولية الإدارة',
			'talkRecord.transferSubmitting' => 'جارٍ التسليم…',
			'talkRecord.transferSuccessKeptAccess' => 'لا تزال تحتفظ بصلاحية العرض؛ وتدير المشاركة من المسؤول الجديد.',
			'talkRecord.transferSuccessOwner' => ({required Object name}) => 'المسؤول الجديد: ${name}',
			'talkRecord.transferSuccessScopeUnchanged' => 'بقي انتماء السجل دون تغيير (المؤسسة ومساحة العمل).',
			'talkRecord.transferSuccessTitle' => 'سُلّمت مسؤولية الإدارة',
			'talkRecord.transferTitle' => 'تسليم مسؤولية الإدارة',
			'talkRecord.untitledRecord' => 'سجل بدون عنوان',
			'talkRecord.uploadNoticeHint' => 'أكّد إشعار التسجيل الحالي. هذا التأكيد للرفع الآن؛ ولا يُعيد كتابة التأكيد التاريخي عند بدء التسجيل ولا يغيّر مساحة الحفظ.',
			'talkRecord.uploadNoticeTitle' => 'التأكيد قبل الرفع',
			'talkRecord.uploadRecording' => 'رفع التسجيل',
			'talkRecord.visibilityOwnerOnly' => 'مرئي لي فقط',
			'talkRecord.visibilityShared' => 'مُشارك',
			'welcome.step1Title' => 'اتصال بسيط',
			'welcome.step1Desc' => 'استمتع بفرصة التواصل السلس. في أي وقت، وفي أي مكان.',
			'welcome.step2Title' => 'آمن وخاص',
			'welcome.step2Desc' => 'التشفير من طرف لآخر يحافظ على خصوصية لحظاتك تماماً',
			'welcome.step3Title' => 'جاهز للاستكشاف؟',
			'welcome.step3Desc' => 'انضم إلى مجتمع نابض بالحياة. لنبدأ المحادثة!',
			'welcome.next' => 'التالي',
			'welcome.getStarted' => 'ابدأ',
			'welcome.skip' => 'تخطي',
			'workspace.navOverview' => 'نظرة عامة',
			'workspace.navProjects' => 'المشاريع',
			'workspace.navChannels' => 'القنوات',
			'workspace.navGroups' => 'المجموعات',
			'workspace.pickerTitle' => 'مساحات عملي',
			'workspace.switchWorkspace' => 'تبديل مساحة العمل',
			'workspace.pickerEmptyTitle' => 'لا توجد مساحات عمل بعد',
			'workspace.pickerEmptySubtitle' => 'أنشئ مساحة عمل وابدأ التعاون الجماعي في 3 دقائق (يُنشأ تلقائياً قناة Announcements ومجموعة General)',
			'workspace.archivedBadge' => 'مؤرشفة',
			'workspace.emptyNoWorkspace' => 'يرجى أولاً اختيار مساحة عمل أو إنشائها',
			'workspace.experienceModePersonal' => 'شخصي',
			'workspace.switchToPersonal' => 'التبديل إلى الشخصي',
			'workspace.createTitle' => 'إنشاء مساحة عمل',
			'workspace.createDesc' => 'إنشاء واحد يُنجز تلقائياً: مساحة العمل، وعضويتك فيها (Owner)، وقناة Announcements، ومجموعة General. إما نجاح الكل أو التراجع عن الكل.',
			'workspace.createNameLabel' => 'اسم مساحة العمل',
			'workspace.createNameHint' => 'مثال: فريق مشروع إعادة تصميم الموقع',
			'workspace.createNameRequired' => 'لا يمكن أن يكون اسم مساحة العمل فارغاً',
			'workspace.createSubmit' => 'إنشاء',
			'workspace.createEntry' => 'إنشاء مساحة عمل',
			'workspace.createSuccess' => 'تم إنشاء مساحة العمل بنجاح',
			'workspace.createIdempotentHit' => 'توجد مساحة عمل بنفس الاسم بالفعل، وسيتم الدخول إليها مباشرة',
			'workspace.createTemplateTitle' => 'سيُهيَّأ تلقائياً',
			'workspace.createTemplateChannel' => 'قناة Announcements (تصبح ناشراً ومشتركاً فيها)',
			'workspace.createTemplateGroup' => 'مجموعة General (تصبح عضواً فيها)',
			'workspace.createTemplateOwner' => 'تصبح Owner لمساحة العمل (عضو مساحة عمل)',
			'workspace.overviewTitle' => 'نظرة عامة',
			'workspace.overviewResources' => 'ملخص الموارد',
			'workspace.overviewPinnedContent' => 'المحتوى المثبّت في القنوات',
			'workspace.overviewPinnedEmpty' => 'لا يوجد محتوى مثبّت في القنوات بعد؛ إعلانات المجموعات لا تُجمَّع هنا (إعلانات المجموعات تخص كل مجموعة)',
			'workspace.overviewRecentFiles' => 'الملفات الأخيرة',
			'workspace.overviewRecentFilesEmpty' => 'ستظهر الملفات المرفوعة حديثاً هنا؛ ويمكنك أيضاً عرض المرفقات داخل كل قناة',
			'workspace.membersTitle' => 'أعضاء مساحة العمل',
			'workspace.membersCountLabel' => ({required Object count}) => '${count} أعضاء',
			'workspace.membersEmpty' => 'لا يوجد أعضاء في مساحة العمل بعد',
			'workspace.membersEmptySubtitle' => 'ادعُ مستخدمين مسجلين ليصبحوا أعضاء مساحة العمل (Owner / Member / Guest)',
			'workspace.membersViewAll' => 'عرض الكل',
			'workspace.projectsEmptyTitle' => 'لا توجد مشاريع بعد',
			'workspace.projectsEmptySubtitle' => 'تُستخدم المشاريع لتتبع أهداف تسليم واضحة؛ وينطبق الأمر نفسه على مساحات العمل المجتمعية التي فيها قنوات ومجموعات فقط',
			'workspace.channelsEmptyTitle' => 'لا توجد قنوات في مساحة العمل بعد',
			'workspace.channelsEmptySubtitle' => 'تُستخدم القنوات للنشر المستمر للمحتوى (الإعلانات/المواد)، وللنقاش انتقل إلى المجموعات',
			'workspace.channelTileSubtitle' => ({required Object count}) => '${count} مشتركين',
			'workspace.channelDetailTitle' => 'القناة',
			'workspace.groupsEmptyTitle' => 'لم تنضم إلى أي مجموعة في مساحة العمل بعد',
			'workspace.groupsEmptySubtitle' => 'المجموعات هي مساحة النقاش الفوري داخل مساحة العمل (المدخل الوحيد للدردشة)',
			'workspace.groupTileSubtitle' => ({required Object count}) => '${count} أعضاء المجموعة',
			'workspace.inviteTitle' => 'دعوة أعضاء مساحة العمل',
			'workspace.inviteDesc' => 'الدعوة متاحة للمستخدمين المسجلين فقط؛ الانضمام إلى مساحة العمل لا يعني تلقائياً الانضمام إلى المجموعات أو الاشتراك في القنوات — يمكنك الانضمام في الوقت نفسه إلى مجموعة General وإرسال دعوة قناة Announcements',
			'workspace.inviteSearchHint' => 'ابحث باسم المستخدم / معرّف المستخدم',
			'workspace.inviteEntry' => 'دعوة أعضاء مساحة العمل',
			'workspace.inviteJoinGroupOption' => 'الانضمام أيضاً إلى مجموعة General (يصبح عضواً في المجموعة)',
			'workspace.inviteSubscribeChannelOption' => 'إرسال دعوة قناة Announcements أيضاً',
			'workspace.inviteOptionUnavailable' => 'لم يُعثر على المورد المقابل، هذا الخيار غير متاح',
			'workspace.inviteSubmit' => 'إرسال الدعوة',
			'workspace.inviteResultsTitle' => 'النتائج (ثلاث نتائج مستقلة)',
			'workspace.inviteResultWorkspace' => 'الانضمام إلى مساحة العمل (يصبح عضو مساحة عمل)',
			'workspace.inviteResultGroup' => 'الانضمام إلى مجموعة General (يصبح عضو المجموعة)',
			'workspace.inviteResultChannel' => 'إرسال دعوة قناة Announcements (يصبح مشتركاً بعد قبول الدعوة)',
			'workspace.resultIdle' => 'لم يُنفَّذ',
			'workspace.resultRunning' => 'قيد التنفيذ',
			'workspace.resultSuccess' => 'نجح',
			'workspace.resultFailed' => 'فشل',
			'workspace.joinEntry' => 'الانضمام إلى مساحة عمل',
			'workspace.joinByTeamCode' => 'الانضمام إلى مساحة عمل برمز الفريق',
			'workspace.joinTitle' => 'الانضمام إلى مساحة العمل',
			'workspace.joinDesc' => 'أدخل رمز الفريق للانضمام إلى مساحة العمل',
			'workspace.joinCodeLabel' => 'رمز الفريق',
			'workspace.joinCodeHint' => '8 أحرف كبيرة أو أرقام',
			'workspace.joinSubmit' => 'انضمام',
			'workspace.joinSuccess' => ({required Object name}) => 'تم الانضمام إلى «${name}»',
			'workspace.joinAlreadyMember' => 'أنت في مساحة العمل هذه بالفعل',
			'workspace.joinInvalidCode' => 'رمز الفريق غير صالح أو منتهي الصلاحية',
			'workspace.joinExpiredCode' => 'انتهت صلاحية رمز الفريق',
			'workspace.inviteCodeSectionTitle' => 'دعوة برمز الفريق',
			'workspace.inviteCodeGenerate' => 'إنشاء رمز الفريق',
			'workspace.inviteCodeCopy' => 'نسخ',
			'workspace.inviteCodeRevoke' => 'إبطال',
			'workspace.inviteCodeExpiresAt' => ({required Object expiresAt}) => 'صالح حتى ${expiresAt}',
			'workspace.roleOwner' => 'Owner',
			'workspace.roleMember' => 'Member',
			'workspace.roleGuest' => 'Guest',
			'workspace.removeMemberTitle' => ({required Object name}) => 'إزالة عضو مساحة العمل ${name}',
			'workspace.removeMemberDesc' => 'بعد الإزالة ينتهي وصوله إلى مساحة العمل؛ إذا كانت لديه مهام غير مكتملة أو مشاريع مسؤول عنها، فسيعيد الخادم قائمة التعارضات ويُلغي هذه الإزالة',
			'workspace.removeMemberConfirm' => 'تأكيد الإزالة',
			'workspace.changeRoleTitle' => ({required Object name}) => 'تعديل دور ${name} في مساحة العمل',
			'workspace.transferTitle' => ({required Object name}) => 'نقل دور Owner الرئيسي إلى ${name}',
			'workspace.transferDesc' => 'بعد النقل تصبح عضو مساحة عمل عادياً (Member)، ويحصل الطرف الآخر على كامل صلاحيات الحوكمة',
			'workspace.transferConfirm' => 'تأكيد النقل',
			'workspace.governanceTitle' => 'حوكمة مساحة العمل',
			'workspace.brandingEntry' => 'إعدادات العلامة (الاسم / Logo / اللون الأساسي)',
			'workspace.archiveEntry' => 'أرشفة مساحة العمل',
			'workspace.restoreEntry' => 'استعادة مساحة العمل',
			'workspace.archiveTitle' => 'أرشفة مساحة العمل',
			'workspace.archiveDesc' => 'بعد الأرشفة يصبح الجميع للقراءة فقط (تُرفض عمليات الكتابة من الخادم)، ويمكن الاستعادة في أي وقت',
			'workspace.archiveConfirm' => 'تأكيد الأرشفة',
			'workspace.restoreTitle' => 'استعادة مساحة العمل',
			'workspace.restoreDesc' => 'بعد الاستعادة تعود مساحة العمل للقراءة والكتابة',
			'workspace.restoreConfirm' => 'تأكيد الاستعادة',
			'workspace.archivedBanner' => 'مساحة العمل مؤرشفة: يمكن عرض المحتوى وعمليات الكتابة معطّلة؛ يمكن لـ Owner الاستعادة من صفحة الأعضاء',
			'workspace.brandingTitle' => 'علامة مساحة العمل',
			'workspace.brandingNameLabel' => 'اسم العلامة',
			'workspace.brandingLogoLabel' => 'عنوان Logo',
			'workspace.brandingLogoHint' => 'https://… (عنوان صورة Logo لمساحة العمل)',
			'workspace.brandingColorLabel' => 'اللون الأساسي primaryColor',
			'workspace.brandingColorHint' => '#2474E5',
			'workspace.brandingColorHelper' => 'يُدعم #RRGGBB / #AARRGGBB فقط؛ القيم غير الصالحة تعود إلى لون السمة الافتراضي',
			'workspace.brandingColorInvalid' => 'تنسيق اللون الأساسي غير صحيح، يُدعم #RRGGBB / #AARRGGBB فقط',
			'workspace.brandingSaved' => 'تم حفظ إعدادات العلامة',
			'workspace.brandingPreview' => 'معاينة اللون الأساسي',
			'workspace.brandingPreviewApplied' => 'سيُطبَّق اللون الأساسي الحالي داخل مساحة العمل',
			'workspace.brandingPreviewFallback' => 'إذا لم يُضبط أو كان غير صالح، يُستخدم لون السمة الافتراضي',
			'workspace.projectCreateEntry' => 'مشروع جديد',
			'workspace.projectCreateTitle' => 'مشروع جديد',
			'workspace.projectNameLabel' => 'اسم المشروع',
			'workspace.projectNameHint' => 'مثال: إعادة تصميم الموقع',
			'workspace.projectNameRequired' => 'لا يمكن أن يكون اسم المشروع فارغاً',
			'workspace.projectDescLabel' => 'وصف المشروع (اختياري)',
			'workspace.projectDescHint' => 'ماذا سيقدّم هذا المشروع؟',
			'workspace.projectSubmit' => 'إنشاء',
			'workspace.projectCreateSuccess' => 'تم إنشاء المشروع بنجاح',
			'workspace.projectDetailTitle' => 'تفاصيل المشروع',
			'workspace.projectOwnerLabel' => 'المسؤول',
			'workspace.projectStatusLabel' => 'الحالة',
			'workspace.projectStatusActive' => 'قيد التنفيذ',
			'workspace.projectStatusDone' => 'مكتمل',
			'workspace.projectMarkDone' => 'وضع علامة مكتمل',
			'workspace.projectReopen' => 'إعادة فتح المشروع',
			'workspace.projectStatusChanged' => 'تم تحديث حالة المشروع',
			'workspace.projectTasksSection' => 'المهام',
			'workspace.taskNewEntry' => 'مهمة جديدة',
			'workspace.taskFormCreateTitle' => 'مهمة جديدة',
			'workspace.taskFormEditTitle' => 'تعديل المهمة',
			'workspace.taskTitleLabel' => 'عنوان المهمة',
			'workspace.taskTitleRequired' => 'لا يمكن أن يكون عنوان المهمة فارغاً',
			'workspace.taskAssigneeLabel' => 'المسؤول (عضو مساحة العمل)',
			'workspace.taskAssigneeNone' => 'بدون تعيين حالياً',
			'workspace.taskAssigneeRefresh' => 'تحديث قائمة المرشحين للمسؤولية',
			'workspace.taskSubmitCreate' => 'إنشاء المهمة',
			'workspace.taskSubmitSave' => 'حفظ',
			'workspace.taskCreatedToast' => 'تم إنشاء المهمة',
			'workspace.taskExistingToast' => 'توجد مهمة بنفس العنوان بالفعل، وسيتم استخدام المهمة الموجودة مباشرة',
			'workspace.taskUpdatedToast' => 'تم حفظ المهمة',
			'workspace.taskFilterAll' => 'الكل',
			'workspace.taskStatusTodo' => 'قيد الانتظار',
			'workspace.taskStatusDoing' => 'قيد التنفيذ',
			'workspace.taskStatusReview' => 'قيد المراجعة',
			'workspace.taskStatusDone' => 'مكتملة',
			'workspace.taskAdvanceTo' => ({required Object status}) => 'الانتقال إلى «${status}»',
			'workspace.taskFallbackMenuTitle' => ({required Object title}) => 'إعادة ${title} إلى…',
			'workspace.taskStatusMovedToast' => ({required Object status}) => 'تم الانتقال إلى «${status}»',
			'workspace.taskEmptyTitle' => 'لا توجد مهام بعد',
			'workspace.taskEmptySubtitle' => 'تتبّع التنفيذ بأربع حالات: قيد الانتظار ← قيد التنفيذ ← قيد المراجعة ← مكتملة',
			'workspace.projectsLoadMore' => 'تحميل المزيد',
			'workspace.projectW2SectionTitle' => 'تعاون المشروع',
			'workspace.projectMembersEntry' => 'الأعضاء',
			'workspace.projectMilestonesEntry' => 'المعالم',
			'workspace.projectChannelsEntry' => 'قنوات المشروع',
			'workspace.projectInsightsEntry' => 'تجميع المحتوى',
			'workspace.projectNoPermission' => 'لا توجد صلاحية: يمكن العرض لأعضاء المشروع أو مسؤول المشروع أو Owner مساحة العمل فقط',
			'workspace.projectGuestReadonly' => 'صلاحية الضيف (Guest) للقراءة فقط على المشروع',
			'workspace.projectLoadMore' => 'تحميل المزيد',
			'workspace.projectMembersTitle' => 'أعضاء المشروع',
			'workspace.projectMemberEmptyTitle' => 'لا يوجد أعضاء في المشروع بعد',
			'workspace.projectMemberEmptySubtitle' => 'يمكن لمسؤول المشروع دعوة مستخدمين مسجلين للانضمام إلى هذا المشروع',
			'workspace.projectMemberInviteTitle' => 'دعوة أعضاء المشروع',
			'workspace.projectMemberInviteFieldHint' => 'معرّف المستخدم المسجل المراد دعوته',
			'workspace.projectMemberInviteInvalidUid' => 'يرجى إدخال معرّف مستخدم صالح',
			'workspace.projectMemberInviteSubmit' => 'دعوة',
			'workspace.projectMemberInviteSuccess' => 'تمت إضافته عضواً في المشروع',
			'workspace.projectMemberInviteExisting' => 'هذا المستخدم عضو في المشروع بالفعل',
			'workspace.projectMemberRemoveConfirmTitle' => ({required Object name}) => 'إزالة عضو المشروع ${name}',
			'workspace.projectMemberRemoveConfirmDesc' => 'بعد الإزالة سيفقد هذا المستخدم الوصول إلى محتوى المشروع (يمكن دعوته من جديد)',
			'workspace.projectMemberRemoveSubmit' => 'إزالة',
			'workspace.projectMemberRemovedToast' => 'تمت الإزالة',
			'workspace.projectMemberAlreadyRemovedToast' => 'هذا المستخدم لم يعد عضواً في المشروع',
			'workspace.projectMemberTransferTitle' => ({required Object name}) => 'نقل مسؤولية المشروع إلى ${name}',
			'workspace.projectMemberTransferDesc' => 'بعد النقل يحصل الطرف الآخر على كامل صلاحيات إدارة المشروع',
			'workspace.projectMemberTransferConfirm' => 'تأكيد النقل',
			'workspace.projectMemberTransferDoneToast' => 'تم نقل مسؤولية المشروع',
			'workspace.projectMilestonesTitle' => 'المعالم',
			'workspace.projectMilestoneEmptyTitle' => 'لا توجد معالم بعد',
			'workspace.projectMilestoneEmptySubtitle' => 'استخدم المعالم لوسم نقاط المشروع الرئيسية (مخطط ← مُحقَّق، باتجاه واحد)',
			'workspace.projectMilestoneCreateTitle' => 'معلم جديد',
			'workspace.projectMilestoneNameLabel' => 'الاسم',
			'workspace.projectMilestoneNameRequired' => 'لا يمكن أن يكون اسم المعلم فارغاً',
			'workspace.projectMilestoneDueDateLabel' => 'تاريخ الاستحقاق (YYYY-MM-DD، اختياري)',
			'workspace.projectMilestoneDueDateInvalid' => 'يجب أن يكون تنسيق التاريخ YYYY-MM-DD',
			'workspace.projectMilestoneCreateSubmit' => 'إنشاء',
			'workspace.projectMilestoneCreatedToast' => 'تم إنشاء المعلم',
			'workspace.projectMilestoneFilterAll' => 'الكل',
			'workspace.projectMilestoneFilterPlanned' => 'مخطط',
			'workspace.projectMilestoneFilterReached' => 'مُحقَّق',
			'workspace.projectMilestoneReach' => 'وضع علامة مُحقَّق',
			'workspace.projectMilestoneReachedToast' => 'تم تحقيق المعلم',
			'workspace.projectMilestoneAlreadyReachedToast' => 'تم تحقيق هذا المعلم بالفعل',
			'workspace.projectMilestoneReachedHint' => 'مُحقَّق (لا يمكن التراجع)',
			'workspace.projectMilestoneDueLabel' => 'الاستحقاق',
			'workspace.projectChannelsTitle' => 'قنوات المشروع',
			'workspace.projectChannelEmptyTitle' => 'لا توجد قنوات مرتبطة بعد',
			'workspace.projectChannelEmptySubtitle' => 'بعد ربط قناة مساحة العمل، يُجمَّع محتواها المثبّت ومنشوراتها الأخيرة في هذا المشروع',
			'workspace.projectChannelLinkTitle' => 'اختيار القناة المراد ربطها',
			'workspace.projectChannelNoCandidate' => 'لا توجد قنوات مرشحة للربط',
			'workspace.projectChannelLinkedToast' => 'تم ربط القناة',
			'workspace.projectChannelLinkExistingToast' => 'هذه القناة مرتبطة بالفعل',
			'workspace.projectChannelUnlinkTitle' => ({required Object name}) => 'إلغاء ربط ${name}',
			'workspace.projectChannelUnlinkDesc' => 'بعد الإلغاء لن يُجمَّع محتوى هذه القناة في هذا المشروع',
			'workspace.projectChannelUnlinkSubmit' => 'إلغاء الربط',
			'workspace.projectChannelUnlinkedToast' => 'تم إلغاء الربط',
			'workspace.projectInsightsTabPinned' => 'الرسائل المثبّتة',
			'workspace.projectInsightsTabResources' => 'روابط الموارد',
			'workspace.projectInsightsTabActivity' => 'نشاط المشروع',
			'workspace.projectInsightsTabPosts' => 'المنشورات ذات الصلة',
			'workspace.projectInsightsPinnedEmpty' => 'لا يوجد محتوى مثبّت في القنوات المرتبطة',
			'workspace.projectInsightsResourcesEmpty' => 'لا توجد روابط موارد في المشروع بعد',
			'workspace.projectInsightsActivityEmpty' => 'لا يوجد نشاط في المشروع بعد',
			'workspace.projectInsightsPostsEmpty' => 'لا توجد منشورات في القنوات المرتبطة',
			'workspace.projectInsightsPostAuthor' => ({required Object name}) => 'نشر ${name}',
			'workspace.advancedFeatures' => 'ميزات متقدمة',
			'workspace.assistantEntry' => 'المساعد الذكي',
			'workspace.comingSoon' => 'قريبًا',
			'workspace.createOrJoinEnterprise' => 'إنشاء مؤسسة أو الانضمام إليها',
			'workspace.featureComingSoon' => 'الميزة قيد التطوير',
			'workspace.filterDm' => 'رسائل مباشرة',
			'workspace.filterEdit' => 'تعديل',
			'workspace.filterEmptyTitle' => 'لا توجد محادثات مطابقة',
			'workspace.filterExternalChat' => 'محادثات خارجية',
			'workspace.filterFlagged' => 'مُعلَّم',
			'workspace.filterInternalChat' => 'محادثات داخلية',
			'workspace.filterMentions' => 'إشارات',
			'workspace.filterUnread' => 'غير مقروء',
			'workspace.filterUnreadEmptyTitle' => 'لا توجد محادثات غير مقروءة',
			'workspace.myCard' => 'بطاقتي',
			'workspace.orgUnverified' => 'غير موثّق',
			'workspace.recordFaceChat' => 'تسجيل الدردشة المباشرة',
			'workspace.smartSummary' => 'ملخص ذكي',
			'workspace.tabSchedule' => 'الجدول',
			'workspace.tabTodo' => 'المهام',
			'workspace.takeABreak' => 'خذ قسطًا من الراحة',
			'workspace.todoEmptyTitle' => 'لا توجد مهام',
			'workspace.contentProtectedPending' => 'تم إخفاء المحتوى مؤقتًا، في انتظار إعادة التفويض',
			'workspace.contentProtectedRetry' => 'إعادة التحقق',
			'workspace.contentRevoked' => 'لم تعد لديك صلاحية الوصول إلى محتوى مساحة العمل هذا',
			_ => null,
		};
	}
}
