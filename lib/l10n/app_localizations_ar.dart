// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'رقيب';

  @override
  String comingSoon(String title) {
    return '$title – قريباً';
  }

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navStates => 'الحالات';

  @override
  String get navMeds => 'الأدوية';

  @override
  String get navMe => 'حسابي';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get loginWelcomeTitle => 'مرحباً بك في رقيب';

  @override
  String get loginWelcomeSubtitle => 'رعايتك، متصلة دائماً.';

  @override
  String get loginContinueAs => 'المتابعة كـ';

  @override
  String get rolePatient => 'مريض';

  @override
  String get roleCaregiver => 'مقدم رعاية';

  @override
  String get loginPatientIdLabel => 'معرّف المريض';

  @override
  String get loginCaregiverIdLabel => 'معرّف مقدم الرعاية';

  @override
  String get loginPatientIdHint => 'أدخل معرّف المريض';

  @override
  String get loginCaregiverIdHint => 'أدخل معرّف مقدم الرعاية';

  @override
  String get loginIdRequired => 'المعرّف مطلوب';

  @override
  String get loginPasswordLabel => 'كلمة المرور';

  @override
  String get loginPasswordHint => 'أدخل كلمة المرور';

  @override
  String get loginPasswordMinLength => 'يجب ألا تقل كلمة المرور عن 6 أحرف';

  @override
  String get loginRememberMe => 'تذكرني';

  @override
  String get loginForgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String homeHelloGreeting(String name) {
    return 'مرحباً، $name';
  }

  @override
  String get homePatientName => 'فاطمة';

  @override
  String get homeSubtitle =>
      'الدورة 3 • اليوم 5 من العلاج الكيماوي (بروتوكول AC)';

  @override
  String get dailyWordTitle => 'رسالة الرعاية اليومية';

  @override
  String dailyWordDay(int day) {
    return 'اليوم $day';
  }

  @override
  String get dailyWordQuote =>
      'خذ الأمور خطوة بخطوة. أنت تبذل قصارى جهدك، وكل خطوة صغيرة لها قيمة. كن لطيفاً مع نفسك اليوم.';

  @override
  String get dailyWordTip =>
      'اشرب الماء بانتظام وبكميات قليلة طوال هذا الصباح.';

  @override
  String get dailyWordGentleTip => 'نصيحة لطيفة: ';

  @override
  String get eveningCheckinTitle => 'كيف كان شعورك اليوم؟';

  @override
  String get eveningCheckinSubtitle => 'أخبرنا كيف تشعر اليوم.';

  @override
  String get moodGreat => 'أنا بخير جداً';

  @override
  String get moodOkay => 'أنا بحال جيدة';

  @override
  String get moodNotGreat => 'لست بخير';

  @override
  String get checkinStatusCompleted => 'مكتمل';

  @override
  String checkinStatusNotCompleted(String dueTime) {
    return 'غير مكتمل • موعده $dueTime';
  }

  @override
  String get eveningCheckinCompletedButton => 'تم إكمال الفحص';

  @override
  String get eveningCheckinStartButton => 'بدء الفحص المسائي';

  @override
  String get careJourneyTitle => 'رحلة الرعاية لليوم';

  @override
  String careJourneyProgress(int completed, int total, int percent) {
    return '$completed من $total ($percent%)';
  }

  @override
  String get journeyCheckinDone => 'الفحص: مكتمل';

  @override
  String get journeyCheckinPending => 'الفحص: قيد الانتظار';

  @override
  String journeyMedsTaken(int taken, int total) {
    return 'الأدوية: تم أخذ $taken/$total';
  }

  @override
  String get journeyHydrationOnTrack => 'الترطيب: على المسار الصحيح';

  @override
  String get medTamoxifenName => 'تاموكسيفين';

  @override
  String get medTamoxifenDose => '20 ملغ';

  @override
  String get medEveningPeriod => 'المساء';

  @override
  String get medTamoxifenDue => 'الموعد 8:00 م • خلال ساعتين';

  @override
  String get medNextDose => 'الجرعة القادمة: بروتوكول AC اليوم 6';

  @override
  String get medSubtitleTaken => 'تم تسجيل أخذ الجرعة • أحسنت!';

  @override
  String get medSubtitleSkipped => 'تم التخطي مؤقتاً';

  @override
  String get medButtonTakenDone => 'تم الأخذ ✓';

  @override
  String get medButtonTaken => 'أخذت الجرعة';

  @override
  String get medButtonSkippedDone => 'تم التخطي';

  @override
  String get medButtonSkip => 'تخطي';

  @override
  String get medViewSchedule => 'عرض الجدول والأدوية ←';

  @override
  String get scheduleHydrationTitle => 'هدف الترطيب (500 مل)';

  @override
  String get scheduleStatusScheduled => 'مجدول';

  @override
  String get scheduleRestTitle => 'استراحة من التعب (30 د)';

  @override
  String get scheduleStatusUpcoming => 'قادم';

  @override
  String get careTeamSectionTitle => 'فريق الرعاية المناوب';

  @override
  String get careTeamClinicDirectory => 'دليل العيادة';

  @override
  String get careTeamDoctorName => 'د. خالد ع.';

  @override
  String get careTeamDoctorRole => 'طبيب';

  @override
  String get careTeamNurseName => 'سارة ن.';

  @override
  String get careTeamNurseRole => 'ممرضة';

  @override
  String get sosAlertButton => 'طوارئ – تنبيه فريق الرعاية';

  @override
  String get checkinHeaderTitle => 'فحص الأعراض';

  @override
  String checkinStepProgress(int step, int totalSteps, String title) {
    return 'الخطوة $step من $totalSteps • $title';
  }

  @override
  String checkinPercentDone(int percent) {
    return 'تم $percent%';
  }

  @override
  String get checkinFeelingTitle => 'كيف تشعر الآن؟';

  @override
  String get checkinFeelingSubtitle => 'اختر أي أعراض لاحظتها منذ آخر جرعة.';

  @override
  String get feelFineTitle => 'أشعر أنني بخير';

  @override
  String get feelFineSubtitle => 'لا توجد أعراض جانبية أو انزعاج للإبلاغ عنه';

  @override
  String get symptomSearchHint => 'ابحث عن عرض...';

  @override
  String symptomCategoryAll(int count) {
    return 'الكل ($count)';
  }

  @override
  String get symptomCategoryDigestive => 'الجهاز الهضمي';

  @override
  String get symptomCategoryGeneral => 'عامة';

  @override
  String get symptomCategoryPainNeuro => 'الألم والأعصاب';

  @override
  String get symptomNoSymptomsFound => 'لم يتم العثور على أعراض';

  @override
  String get symptomSeverityFollow => 'ستحدد شدة العرض تالياً ←';

  @override
  String get checkinSummaryNoSymptoms => 'لا توجد أعراض للإبلاغ عنها';

  @override
  String get checkinSummaryNoneSelected => 'لم يتم تحديد أي أعراض';

  @override
  String checkinSummarySelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count عرض',
      many: 'تم تحديد $count عرضاً',
      few: 'تم تحديد $count أعراض',
      two: 'تم تحديد عرضين',
      one: 'تم تحديد عرض واحد',
    );
    return '$_temp0';
  }

  @override
  String get checkinContinueButton => 'المتابعة إلى أسئلة المتابعة (الخطوة 2)';

  @override
  String get checkinBackHomeButton => 'الرجوع للرئيسية';

  @override
  String get symptomNauseaName => 'غثيان';

  @override
  String get symptomNauseaDesc => 'الشعور باضطراب في المعدة';

  @override
  String get symptomFatigueName => 'إرهاق';

  @override
  String get symptomFatigueDesc => 'تعب وإجهاد غير معتاد';

  @override
  String get symptomVomitingName => 'قيء';

  @override
  String get symptomVomitingDesc => 'استفراغ أو قيء';

  @override
  String get symptomShortnessBreathName => 'ضيق في التنفس';

  @override
  String get symptomShortnessBreathDesc => 'صعوبة في التقاط الأنفاس';

  @override
  String get symptomNumbnessName => 'تنميل وخدر';

  @override
  String get symptomNumbnessDesc => 'وخز وتنميل في أصابع اليدين أو القدمين';

  @override
  String get symptomFeverName => 'حمى وقشعريرة';

  @override
  String get symptomFeverDesc => 'ارتفاع في الحرارة أو شعور بالبرد';

  @override
  String get symptomDiarrheaName => 'إسهال';

  @override
  String get symptomDiarrheaDesc => 'براز رخو أو مائي';

  @override
  String get symptomHeadacheName => 'صداع';

  @override
  String get symptomHeadacheDesc => 'ألم أو ضغط في الرأس';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsMarkAllRead => 'تعيين الكل كمقروء';

  @override
  String get notificationsFilterAll => 'الكل';

  @override
  String get notifCategoryMedications => 'الأدوية';

  @override
  String get notifCategoryCheckIns => 'الفحوصات';

  @override
  String get notifCategoryRiskReports => 'تقارير المخاطر';

  @override
  String get notificationsEmpty => 'لا توجد إشعارات';

  @override
  String get notificationMarkRead => 'تعيين كمقروء';

  @override
  String get notificationRemove => 'حذف';

  @override
  String notificationOpensScreen(String screen) {
    return 'يفتح $screen';
  }

  @override
  String get alertGuaranteeTitle => 'ضمان تنبيه المريض';

  @override
  String get alertGuaranteeBody =>
      'تصل التنبيهات السريرية العاجلة كإشعارات فورية عالية الأولوية ورسائل نصية للطوارئ حتى إذا كان وضع عدم الإزعاج مفعّلاً.';

  @override
  String get notifTagActionRequired => 'إجراء مطلوب';

  @override
  String get notifMeta1 => 'منذ 10 دقائق • خطة رعاية الأورام';

  @override
  String get notifTitle1 => 'موعد دواء: أوندانسيترون 8 ملغ';

  @override
  String get notifBody1 =>
      'حان الآن موعد جرعة الساعة 2:00 م. يرجى التأكيد بعد أخذ الجرعة للسيطرة على الغثيان الناتج عن العلاج الكيماوي.';

  @override
  String get notifAction1 => 'تأكيد الجرعة';

  @override
  String get notifTagClinicalAssessment => 'تقييم سريري';

  @override
  String get notifMeta2 =>
      'منذ ساعتين • الفرز بالذكاء الاصطناعي والفريق السريري';

  @override
  String get notifTitle2 => 'تم تقييم الفحص الصباحي';

  @override
  String get notifBody2 =>
      'تم تقييم تقريرك الصباحي (غثيان متوسط • تنبيه أصفر). تم تحديث الإرشادات السريرية ومراجعة التمريض، مع التوصية ببروتوكول الترطيب.';

  @override
  String get notifAction2 => 'عرض التقييم السريري';

  @override
  String get notifTagUrgentEvent => 'حدث طارئ';

  @override
  String get notifMeta3 => 'أمس • 10:42 م';

  @override
  String get notifTitle3 => 'تم إرسال نداء طوارئ SOS';

  @override
  String get notifBody3 =>
      'تم تسجيل تنبيه الطوارئ وإرساله إلى د. خالد، والممرضة المناوبة، ومقدمة الرعاية فاطمة. تم إنهاء الإجراء بنجاح.';

  @override
  String get notifAction3 => 'عرض تفاصيل الطوارئ';

  @override
  String get notifTagArchivedRoutine => 'إجراء روتيني مؤرشف';

  @override
  String get notifMeta4 => '28 سبتمبر • 8:05 ص';

  @override
  String get notifTitle4 => 'الفحص الصباحي اليومي';

  @override
  String get notifBody4 =>
      'تم تسجيل فحصك المجدول في الساعة 8:00 ص. تم حفظ الأعراض والإجابات في سجلك الصحي.';

  @override
  String get notifAction4 => 'عرض الفحص';

  @override
  String get profileCarePlatform => 'منصة الرعاية';

  @override
  String get profileBadgeText =>
      'معرّف مريض معتمد #RQ-882109 • تسجيل سريري نشط';

  @override
  String get profileActiveProtocolTitle => 'بروتوكول الأورام النشط';

  @override
  String get profileActiveStatus => 'نشط';

  @override
  String get profileChemoProtocolLabel => 'بروتوكول العلاج الكيماوي';

  @override
  String get profileCycleTimelineLabel => 'الجدول الزمني للدورة';

  @override
  String get profileMonitoringStatusLabel => 'حالة المراقبة';

  @override
  String get profileClinicalRegimenLabel => 'النظام السريري';

  @override
  String get profileProtocol => 'بروتوكول AC للعلاج الكيماوي';

  @override
  String get profileCycleTimeline => 'الدورة 3 • اليوم 5 من 21';

  @override
  String get profileMonitoringStatus =>
      'مرحلة مراقبة مكثفة (فترة الانخفاض الحرج)';

  @override
  String get profileRegimen =>
      'دوكسوروبيسين + سيكلوفوسفاميد (تسريب وريدي كل 21 يوماً)';

  @override
  String get profileClinicalDossierTitle => 'الملف السريري';

  @override
  String get profileReadOnly => 'للقراءة فقط';

  @override
  String get profileFullLegalName => 'الاسم القانوني الكامل';

  @override
  String get profileAge => 'العمر';

  @override
  String get profileAgeValue => '58 عاماً';

  @override
  String get profileMrn => 'رقم السجل الطبي (MRN)';

  @override
  String get profileMrnValue => 'BHY-904218-ONC';

  @override
  String get profileAssignedOncologist => 'طبيب الأورام المعالج';

  @override
  String get profileOncologistValue => 'د. خالد المنصور (استشاري)';

  @override
  String get profileCareCoordinator => 'منسق الرعاية';

  @override
  String get profileCoordinatorValue => 'الممرضة سارة ن. (تمريض أورام)';

  @override
  String get profileDossierFooterNote =>
      'تتم إدارة المعلومات الشخصية والطبية حصرياً بواسطة فريق رعاية الأورام بالمستشفى. تواصل مع منسق العيادة لأي تحديثات إدارية.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsCareJourneyStatus => 'رحلة الرعاية نشطة • بهيا';

  @override
  String get settingsSynced => 'متزامن';

  @override
  String get settingsPatientName => 'فاطمة العتيبي';

  @override
  String get settingsPatientId => 'RQ-992014';

  @override
  String get settingsPatientLabel => 'مريض';

  @override
  String get settingsClinicName => 'مريض أورام مستشفى بهية';

  @override
  String get settingsAssignedCareTeam => 'فريق الرعاية المعيَّن';

  @override
  String get settingsCareTeamDoctor => 'د. عمر الخطيب';

  @override
  String get settingsCareTeamCaregiver => 'طارق منصور (مقدم الرعاية)';

  @override
  String get settingsSecurityNote =>
      'تُدار بيانات الاعتماد والمعرفات الطبية بأمان من قِبل عيادة الأورام للحفاظ على سجلات العلاج.';

  @override
  String get settingsPreferences => 'التفضيلات';

  @override
  String get settingsAppLanguage => 'لغة التطبيق';

  @override
  String get settingsAppLanguageSubtitle => 'يدعم العربية والإنجليزية';

  @override
  String get settingsAppLanguageCurrent => 'العربية';

  @override
  String get settingsCheckinAlerts => 'تنبيهات الفحص والأدوية';

  @override
  String get settingsCheckinAlertsSubtitle =>
      'تذكير يومي في 09:00 صباحاً و08:00 مساءً';

  @override
  String get settingsHighContrast => 'تباين عالٍ ونص كبير';

  @override
  String get settingsHighContrastSubtitle => 'قراءة محسّنة لتخفيف التعب';

  @override
  String get settingsSupportInfo => 'الدعم والمعلومات';

  @override
  String get settingsHelpGuide => 'المساعدة ودليل رعاية الأورام';

  @override
  String get settingsHelpGuideSubtitle =>
      'الأسئلة الشائعة وخطوات الفرز وخط مساعدة العيادة';

  @override
  String get settingsPrivacy => 'الخصوصية وأمان البيانات الطبية';

  @override
  String get settingsPrivacySubtitle => 'متوافق مع HIPAA ووزارة الصحة';

  @override
  String get settingsAbout => 'عن RAQEEB';

  @override
  String get settingsAboutSubtitle => 'v2.4.1 • بهيا';

  @override
  String get settingsLogOut => 'تسجيل الخروج';

  @override
  String get settingsLogOutFootnote =>
      'يتطلب تسجيل الخروج معرف المريض لإعادة تسجيل الدخول.';

  @override
  String get langSheetTitle => 'Select Language / اختر اللغة';

  @override
  String get langSheetSubtitle => 'اختر لغتك المفضلة للواجهة والإرشاد الصوتي.';

  @override
  String get langEnglishName => 'English';

  @override
  String get langEnglishTag => 'US';

  @override
  String get langEnglishActivePill => 'نشط';

  @override
  String get langEnglishDetail =>
      'تخطيط من اليسار إلى اليمين (LTR) • المصطلحات السريرية القياسية';

  @override
  String get langEnglishVoice => 'المساعد الصوتي بالإنجليزية مفعّل';

  @override
  String get langArabicName => 'العربية';

  @override
  String get langArabicTag => 'عربي';

  @override
  String get langArabicRtlPill => 'متوفر بالكامل (Full RTL)';

  @override
  String get langArabicDetail =>
      'تخطيط من اليمين إلى اليسار (RTL) • المصطلحات الطبية المعتمدة';

  @override
  String get langArabicVoice => 'المساعد الصوتي بالعربية الفصحى متوفر';

  @override
  String get langInfoBanner =>
      'يُكيِّف تبديل اللغة محاذاة النص والمساعدة الصوتية بالأعراض وإرشادات أسئلة CTCAE للأورام بسلاسة دون فقدان بيانات الفحص الجارية.';

  @override
  String get langApply => 'Apply Language • تطبيق';

  @override
  String get langCancel => 'Cancel • إلغاء';

  @override
  String get logoutTitle => 'تسجيل الخروج من RAQEEB؟';

  @override
  String get logoutBody => 'هل أنت متأكد من تسجيل الخروج؟ لن تتلقى بعد الآن ';

  @override
  String get logoutHighlight => 'تنبيهات الأدوية الفورية';

  @override
  String get logoutBodySuffix =>
      ' أو تنبيهات الأورام الحرجة حتى تسجّل الدخول مجدداً.';

  @override
  String get logoutPatientAccountPill => 'حساب المريض';

  @override
  String get logoutSyncNote =>
      'تبقى تسجيلاتك المحفوظة وسجلات الأعراض متزامنة بأمان مع المستشفى.';

  @override
  String get logoutConfirm => 'نعم، تسجيل الخروج';

  @override
  String get logoutCancel => 'إلغاء والبقاء مسجلاً';

  @override
  String get logoutUrgentLink => 'استفسارات طبية عاجلة؟ اتصل بـ MOH 937';

  @override
  String get sosConfirmationTitle => 'تأكيد طلب الطوارئ';

  @override
  String get sosConfirmationHeader => 'تأكيد نداء الطوارئ (SOS)';

  @override
  String get sosConfirmationQuestion =>
      'هل تحتاج إلى مساعدة طبية طارئة وعاجلة الآن؟';

  @override
  String get sosOfflineBanner =>
      'لا يوجد اتصال بالإنترنت - سيتم إرسال رسالة SMS لمقدم الرعاية';

  @override
  String get sosPressingSendWill => 'الضغط على إرسال الطوارئ سيقوم فوراً بـ:';

  @override
  String get sosStep1 => 'تسجيل نداء الطوارئ مع الوقت الحالي.';

  @override
  String get sosStep2Part1 => 'تنبيه طبيب الأورام المسؤول ';

  @override
  String get sosStep2Doctor => 'د. خالد';

  @override
  String get sosStep2Part2 => ' والممرضة المناوبة ';

  @override
  String get sosStep2Nurse => 'سارة ن.';

  @override
  String get sosStep3Part1 =>
      'إرسال رسالة SMS طارئة وتنبيه مباشر لمقدم الرعاية المسجل ';

  @override
  String get sosStep3Caregiver => 'فاطمة العتيبي.';

  @override
  String get sosSendEmergencyNow => 'إرسال نداء الطوارئ الآن';

  @override
  String get sosCancelImSafe => 'إلغاء — أنا بأمان';

  @override
  String get sosCallHospital => 'الاتصال بالمستشفى';

  @override
  String sosSentAt(String sentAt) {
    return 'أُرسل في $sentAt';
  }

  @override
  String get sosSentTitle => 'تم إرسال نداء الطوارئ';

  @override
  String get sosSentSubtitle =>
      'تم إخطار فريق الرعاية الخاص بك. ابقَ هادئاً وجالساً بينما يتم توجيه المساعدة إليك.';

  @override
  String get sosDispatchPriority => 'أولوية التوجيه: المستوى 1';

  @override
  String get sosDispatchActive => 'نشط';

  @override
  String get sosRapidResponseTitle => 'الاستجابة السريعة للأورام';

  @override
  String get sosRapidResponseSubtitle => 'تم توجيه الممرضة المناوبة سارة ن.';

  @override
  String get sosRapidResponseStatus => 'تم التأكيد • في الطريق (4–6 دقائق)';

  @override
  String get sosCaregiverAlertTitle => 'تم تنبيه مقدم الرعاية';

  @override
  String get sosCaregiverAlertSubtitle =>
      'تم إخطار عمر الفاسي مع موقعك المباشر';

  @override
  String get sosCaregiverAlertDelivery =>
      'تم التسليم عبر رسالة SMS ذات أولوية تلقائية';

  @override
  String get sosSharedLocationTitle => 'الموقع المشارك';

  @override
  String get sosSharedLocationSubtitle => 'المنزل • غرفة 204 (دقة 3 أمتار)';

  @override
  String get sosCaregiverName => 'عمر الفاسي';

  @override
  String get sosCaregiverStatus => 'جاري الاتصال بالهاتف في الخلفية';

  @override
  String get sosCallHospitalLineNow => 'اتصل بخط المستشفى الآن';

  @override
  String get sosBackToHome => 'الرجوع للرئيسية';

  @override
  String get analysisBrand => 'رقيب كير';

  @override
  String get analysisTitle => 'تحليل التقييم اليومي';

  @override
  String get analysisHeadline => 'جاري تحليل تقييمك';

  @override
  String get analysisSubtitle =>
      'نراجع أعراضك وإجاباتك لإعداد تقييم حالتك الصحية. قد يستغرق ذلك لحظات قليلة.';

  @override
  String get analysisStepSubmittedTitle => 'تم إرسال التقييم';

  @override
  String get analysisStepSubmittedSubtitle =>
      'تم تسجيل الأعراض والإجابات بأمان';

  @override
  String get analysisStepAnalyzingTitle => 'تحليل الأعراض المُبلَّغ عنها';

  @override
  String get analysisStepAnalyzingSubtitle => 'مطابقة الأعراض مع إرشادات الشدة';

  @override
  String get analysisStepPreparingTitle => 'إعداد تقييمك';

  @override
  String get analysisStepPreparingSubtitle =>
      'صياغة التوصيات لفريق الرعاية الخاص بك';

  @override
  String get analysisStatusCompleted => 'مكتمل';

  @override
  String get analysisStatusInProgress => 'قيد التنفيذ';

  @override
  String get analysisStatusUpcoming => 'قادم';

  @override
  String get analysisSecureNote =>
      'مُشفَّر ومتزامن مع سجل رعاية الأورام في مستشفى بهية';

  @override
  String get analysisPleaseWait => 'يرجى الانتظار أثناء معالجة معلوماتك.';

  @override
  String get notAssigned => 'غير محدد';

  @override
  String get retryButton => 'إعادة المحاولة';

  @override
  String get profileLoadError =>
      'تعذر تحميل ملفك الشخصي. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String profileAgeYears(int age) {
    return '$age عاماً';
  }

  @override
  String profilePatientIdBadge(String patientId, String status) {
    return 'رقم المريض #$patientId • $status';
  }

  @override
  String get profileEnrollmentActive => 'تسجيل سريري نشط';

  @override
  String get profileEnrollmentInactive => 'ملف غير نشط';

  @override
  String profileCycleTimelineValue(int cycle, int total, int day) {
    return 'الدورة $cycle من $total • اليوم $day';
  }

  @override
  String get profileNoPatientLinked =>
      'لا يوجد ملف مريض مرتبط بهذا الحساب بعد. يرجى التواصل مع المستشفى.';

  @override
  String get checkinSymptomsLoadError =>
      'تعذر تحميل الأعراض. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get checkinQuestionsTitle => 'تفاصيل الأعراض';

  @override
  String get checkinQuestionsSubtitle => 'أجب عن كل سؤال لكل عرض قمت باختياره.';

  @override
  String checkinSymptomOf(int current, int total) {
    return 'العرض $current من $total';
  }

  @override
  String get checkinNextSymptom => 'العرض التالي';

  @override
  String get checkinPreviousSymptom => 'السابق';

  @override
  String get checkinSendButton => 'إرسال التسجيل';

  @override
  String get checkinAnswerAllHint => 'أجب عن جميع الأسئلة للمتابعة';

  @override
  String checkinAnsweredCount(int answered, int total) {
    return 'تمت الإجابة على $answered من $total';
  }

  @override
  String checkinNumberHint(int min, int max) {
    return 'أدخل رقماً ($min – $max)';
  }

  @override
  String checkinNumberInvalid(int min, int max) {
    return 'أدخل رقماً صحيحاً بين $min و $max';
  }

  @override
  String get resultTitle => 'نتيجة التسجيل';

  @override
  String get resultThanksTitle => 'شكراً لك، تم إرسال تسجيلك';

  @override
  String get resultThanksBody =>
      'يمكن لفريق الرعاية رؤية إجاباتك. استمر في اتباع خطة علاجك.';

  @override
  String get resultHighTitle => 'تم إبلاغ فريق الرعاية';

  @override
  String get resultHighBody =>
      'بعض أعراضك تحتاج إلى متابعة. سيراجعها فريق الرعاية قريباً.';

  @override
  String get resultUrgentTitle => 'يرجى التواصل مع فريق الرعاية الآن';

  @override
  String get resultUrgentBody =>
      'إجاباتك تُظهر علامة تحذيرية وتم تنبيه فريق الرعاية. إذا شعرت بتعب شديد، استخدم زر الطوارئ أو توجه إلى قسم الطوارئ.';

  @override
  String get resultFeelFineTitle => 'رائع، لا توجد أعراض اليوم';

  @override
  String get resultFeelFineBody =>
      'شكراً لتسجيلك. استمر في الراحة وشرب السوائل.';

  @override
  String get resultSendError => 'تعذر إرسال تسجيلك.';

  @override
  String get resultSymptomsTitle => 'أعراضك';

  @override
  String resultGradeLabel(int grade) {
    return 'الدرجة $grade';
  }

  @override
  String get resultUseSos => 'استخدم زر الطوارئ';

  @override
  String get resultBackHome => 'العودة إلى الرئيسية';

  @override
  String get riskLevelNone => 'بدون درجة';

  @override
  String get riskLevelLow => 'منخفض';

  @override
  String get riskLevelModerate => 'متوسط';

  @override
  String get riskLevelHigh => 'مرتفع';

  @override
  String get riskLevelUrgent => 'عاجل';

  @override
  String get profileAssignedNurse => 'الممرض المسؤول';

  @override
  String get profileAssignedDoctor => 'الطبيب المسؤول';

  @override
  String get checkinCancelReturnHome => 'إلغاء والعودة إلى الرئيسية';

  @override
  String get checkinContinueToQuestions =>
      'المتابعة إلى أسئلة المتابعة (الخطوة 2)';

  @override
  String cgFeelingTitle(String name) {
    return 'كيف حال $name؟';
  }

  @override
  String cgFeelingSubtitle(String name) {
    return 'اختر أي أعراض ظهرت على $name منذ آخر جرعة أو تسجيل.';
  }

  @override
  String cgFeelsFineTitle(String name) {
    return '$name بحالة جيدة';
  }

  @override
  String cgSymptomsSelectedFor(int count, String name) {
    return 'تم اختيار $count لـ $name';
  }

  @override
  String get severityDetailsFollow => 'ستتبعها أسئلة الشدة';

  @override
  String get questionsTitle => 'أسئلة المتابعة';

  @override
  String questionsSymptomTracked(int current, int total) {
    return 'العرض $current من $total';
  }

  @override
  String questionChip(int current, int total) {
    return 'س$current من $total';
  }

  @override
  String get questionsContinue => 'متابعة';

  @override
  String get questionsContinueToReview => 'المتابعة إلى المراجعة النهائية';

  @override
  String get questionsPreviousStep => 'الخطوة السابقة';

  @override
  String get questionsTipTitle => 'نصيحة الرعاية';

  @override
  String get questionsTipBody =>
      'أجب حسب شعورك منذ آخر تسجيل. لا توجد إجابة خاطئة.';

  @override
  String get cgTipTitle => 'ملاحظة فريق الرعاية';

  @override
  String cgTipBody(String name) {
    return 'أجب بناءً على ما أخبرك به $name أو ما لاحظته اليوم.';
  }

  @override
  String cgOnBehalfTitle(String name) {
    return 'تسجيل نيابة عن $name';
  }

  @override
  String get cgOnBehalfSubtitle => 'أنت تُدخل بيانات في السجل السريري للمريض';

  @override
  String get reviewStepTitle => 'المراجعة النهائية';

  @override
  String get reviewHeadline => 'راجع تسجيل اليوم';

  @override
  String get reviewSubtitle =>
      'يرجى مراجعة أعراضك وإجاباتك قبل الإرسال إلى فريق رعاية الأورام.';

  @override
  String cgReviewHeadline(String name) {
    return 'راجع تسجيل $name';
  }

  @override
  String cgReviewSubtitle(String name) {
    return 'يرجى التحقق من أعراض وإجابات $name قبل الإرسال إلى فريق الرعاية.';
  }

  @override
  String get reviewAfterSubmitTitle => 'بعد الإرسال';

  @override
  String reviewAfterSubmitBody(String team) {
    return 'سيتم تقييم التسجيل وفق معايير CTCAE وإرساله إلى $team.';
  }

  @override
  String get reviewCareTeamFallback => 'فريق الرعاية';

  @override
  String get reviewAnd => 'و';

  @override
  String get reviewSummaryTitle => 'ملخص التسجيل';

  @override
  String get reviewSummarySymptoms => 'الأعراض';

  @override
  String get reviewSummaryAnswers => 'الإجابات';

  @override
  String get reviewSummaryMood => 'الحالة المزاجية';

  @override
  String get reviewSummaryTime => 'الوقت';

  @override
  String get reviewSummaryNoMood => 'لم يتم الاختيار';

  @override
  String get reviewReportedSymptoms => 'الأعراض المسجلة';

  @override
  String get reviewEdit => 'تعديل';

  @override
  String get reviewTreatmentContext => 'سياق العلاج';

  @override
  String get reviewSubmit => 'إرسال التسجيل اليومي';

  @override
  String cgReviewSubmit(String name) {
    return 'إرسال التسجيل لـ $name';
  }

  @override
  String get reviewSending => 'جارٍ الإرسال...';

  @override
  String get reviewBackToQuestions => 'العودة إلى أسئلة المتابعة';

  @override
  String cgReportingFor(String name) {
    return 'التسجيل لـ $name';
  }

  @override
  String get cgReportingForSubtitle => 'أنت تُدخل معلومات المريض.';

  @override
  String cgCaregiverLabel(String name) {
    return 'مقدم الرعاية: $name';
  }

  @override
  String get cgAuthorized => 'مُصرّح';

  @override
  String get activePatient => 'مريض نشط';

  @override
  String patientMrnShort(String mrn) {
    return 'رقم الملف #$mrn';
  }

  @override
  String patientAgeShort(int age) {
    return 'العمر $age';
  }

  @override
  String get careTeamRoutingTitle => 'توجيه تلقائي لفريق الرعاية';

  @override
  String get liveChip => 'مباشر';

  @override
  String cgConsent(String name) {
    return 'بالإرسال، أؤكد أنني مخوّل بتسجيل البيانات الصحية نيابة عن $name وأن الإدخالات تمثل حالة المريض اليوم.';
  }

  @override
  String get cgConsentRequired => 'يرجى تأكيد التفويض أولاً.';

  @override
  String get statusGreen => 'أخضر • مستقر';

  @override
  String get statusYellow => 'أصفر • يحتاج متابعة';

  @override
  String get statusOrange => 'برتقالي • خطورة أعلى';

  @override
  String get statusRed => 'أحمر • حرج';

  @override
  String get statusMissing => 'تسجيل مفقود';

  @override
  String get statusShortStable => 'مستقر';

  @override
  String get statusShortAttention => 'يحتاج متابعة';

  @override
  String get statusShortHigh => 'خطورة عالية';

  @override
  String get statusShortCritical => 'حرج';

  @override
  String get resultCheckinComplete => 'تم التسجيل';

  @override
  String get resultHeaderHome => 'الرئيسية';

  @override
  String get resultHeaderEmergency => 'نتيجة طارئة';

  @override
  String get resultGreenTitle => 'الأعراض مستقرة وعلى المسار الصحيح';

  @override
  String get resultGreenBody =>
      'أحسنت بتسجيلك اليوم. إجاباتك لا تُظهر أي نمط مقلق. استمر في روتينك واشرب كمية كافية من السوائل.';

  @override
  String get resultYellowTitle => 'أعراض خفيفة — يُنصح بالرعاية الذاتية';

  @override
  String get resultYellowBody =>
      'أعراضك خفيفة ولا حاجة للتصعيد الآن. اتبع خطوات الرعاية الذاتية أدناه واستمر في متابعة حالتك.';

  @override
  String get resultOrangeTitle => 'تم رصد أعراض عالية الخطورة';

  @override
  String get resultOrangeBody =>
      'إجاباتك تُظهر نمط أعراض عالي الخطورة وفق معايير CTCAE. تم تنبيه فريق الرعاية تلقائياً.';

  @override
  String get resultRedTitle => 'مطلوب تدخل فوري';

  @override
  String get resultRedBody =>
      'إجاباتك تتضمن علامة تحذيرية. توجه إلى أقرب قسم طوارئ أو اتصل بالإسعاف الآن. تم تنبيه فريق الرعاية.';

  @override
  String get resultCtcaeFooter =>
      'دعم قرار قائم على قواعد CTCAE • ليس تشخيصاً طبياً.';

  @override
  String resultSymptomCluster(int n) {
    return 'العرض $n';
  }

  @override
  String get resultCareTeamTitle => 'فريق الرعاية';

  @override
  String get resultAlertSent => 'تم إرسال تنبيه إلى فريق الرعاية';

  @override
  String get resultAlertSeen => 'راجعه فريق الرعاية';

  @override
  String get resultLoggedRecord =>
      'تم الحفظ في سجل الرعاية — يُراجع خلال المتابعة الدورية.';

  @override
  String get resultNextCheckinTitle => 'التسجيل القادم';

  @override
  String get planTitleGreen => 'خطة العافية لليوم';

  @override
  String get planTitleYellow => 'خطوات الرعاية الذاتية الموصى بها';

  @override
  String get planTitleOrange => 'خطة الرعاية الفورية';

  @override
  String get planTitleRed => 'خطوات الطوارئ';

  @override
  String stepsCount(int n) {
    return '$n خطوات';
  }

  @override
  String get planG1T => 'هدف الترطيب اليومي';

  @override
  String get planG1B => 'اشرب لترين على الأقل من الماء أو السوائل خلال اليوم.';

  @override
  String get planG2T => 'الدواء في موعده';

  @override
  String get planG2B => 'استمر في تناول الأدوية الموصوفة في مواعيدها.';

  @override
  String get planG3T => 'حركة خفيفة وراحة';

  @override
  String get planG3B => 'قم بمشي خفيف قصير واسترح عندما يحتاج الجسم.';

  @override
  String get planY1T => 'السوائل والوجبات الصغيرة';

  @override
  String get planY1B =>
      'اشرب كميات صغيرة من الماء أو المرق الصافي وتناول وجبات خفيفة.';

  @override
  String get planY2T => 'راحة كافية';

  @override
  String get planY2B =>
      'خصص فترات راحة من 20 إلى 30 دقيقة بين الأنشطة اليومية.';

  @override
  String get planY3T => 'تابع الأعراض';

  @override
  String get planY3B => 'أرسل تسجيلاً جديداً إذا تغير أي شيء أو ساءت الحالة.';

  @override
  String get planO1T => 'تواصل مع فريق الرعاية';

  @override
  String get planO1B =>
      'تم تنبيه فريق الرعاية. توقع اتصالاً وأبقِ هاتفك قريباً.';

  @override
  String get planO2T => 'اتبع الوصفات الطبية';

  @override
  String get planO2B => 'تناول فقط الأدوية التي وصفها طبيبك لهذه الأعراض.';

  @override
  String get planO3T => 'استمر في المتابعة';

  @override
  String get planO3B =>
      'إذا ساءت الأعراض، أرسل تسجيلاً جديداً أو استخدم زر الطوارئ.';

  @override
  String get planR1T => 'توجه إلى الطوارئ الآن';

  @override
  String get planR1B => 'توجه إلى أقرب قسم طوارئ أو اتصل بالإسعاف. لا تنتظر.';

  @override
  String get planR2T => 'أحضر تفاصيل علاجك';

  @override
  String get planR2B =>
      'أحضر قائمة أدويتك وأخبر الفريق الطبي أنك تتلقى علاجاً كيماوياً.';

  @override
  String get planR3T => 'أبقِ هاتفك مفتوحاً';

  @override
  String get planR3B => 'تم تنبيه فريق الرعاية وقد يتصلون بك.';

  @override
  String get callCareTeam => 'اتصل بفريق الرعاية';

  @override
  String callEmergency(String number) {
    return 'اتصل بالطوارئ ($number)';
  }

  @override
  String get safetyNoteTitle => 'تنبيه السلامة';

  @override
  String get safetyNoteBody =>
      'إذا ساءت الأعراض فجأة، اتصل بفريق الرعاية أو استخدم زر الطوارئ في أي وقت.';

  @override
  String get cgBrand => 'رقيب للرعاية';

  @override
  String get cgTitleGreen => 'لا توجد حالة مقلقة';

  @override
  String get cgTitleYellow => 'تم تسجيل أعراض خفيفة';

  @override
  String get cgTitleOrange => 'تم رصد خطورة مرتفعة';

  @override
  String get cgTitleRed => 'تم رصد حالة حرجة';

  @override
  String get cgTitleMissing => 'تسجيل اليوم مفقود';

  @override
  String cgMissingBody(String name) {
    return 'لم يتم إرسال تسجيل اليوم لـ $name بعد.';
  }

  @override
  String cgLastCheckin(String time) {
    return 'آخر تسجيل: $time';
  }

  @override
  String get cgNoCheckinYet => 'لا توجد تسجيلات بعد';

  @override
  String get cgActionGreen => 'استمر في المتابعة الروتينية.';

  @override
  String get cgActionYellow => 'استمر في المتابعة وراجع آخر تسجيل.';

  @override
  String get cgActionOrange => 'تم تنبيه فريق الرعاية — مطلوب متابعة.';

  @override
  String get cgActionRed => 'مطلوب تدخل فوري — انقل المريض إلى الطوارئ الآن.';

  @override
  String get cgEnterOnBehalf => 'إدخال تسجيل اليوم نيابة عن المريض';

  @override
  String get cgViewDetails => 'عرض تفاصيل التسجيل';

  @override
  String get cgOpenAlert => 'عرض تفاصيل التنبيه';

  @override
  String cgCallName(String name) {
    return 'اتصل بـ $name';
  }

  @override
  String get cgPatientPhone => 'هاتف المريض';

  @override
  String get cgContactsTitle => 'جهات اتصال فريق الرعاية';

  @override
  String cgActiveAlerts(int n) {
    return '$n نشط';
  }

  @override
  String get cgActiveAlertsSub => 'تنبيهات لم تُراجع';

  @override
  String get cgNoActiveAlerts => 'لا توجد تنبيهات نشطة';

  @override
  String get cgCurrentMeds => 'الدواء الحالي';

  @override
  String get cgSymptomsTile => 'الأعراض';

  @override
  String get cgGradeTile => 'أعلى درجة';

  @override
  String get cgAlertTile => 'التنبيه';

  @override
  String get cgAlertNone => 'لا يوجد';

  @override
  String get cgAlertSent => 'أُرسل';

  @override
  String get cgAlertSeen => 'تمت المراجعة';

  @override
  String get cgSos => 'طوارئ - تنبيه فريق الرعاية';

  @override
  String cgChemoCycle(int cycle, int day) {
    return 'العلاج الكيماوي: الدورة $cycle • اليوم $day';
  }

  @override
  String get cgResultBodyGreen =>
      'آخر تسجيل للمريض لا يُظهر أعراضاً مقلقة. استمر في المتابعة الروتينية.';

  @override
  String get cgResultBodyYellow =>
      'آخر تسجيل للمريض يُظهر أعراضاً خفيفة تحتاج إلى متابعة مستمرة.';

  @override
  String get cgResultBodyOrange =>
      'آخر تسجيل للمريض يُظهر مستوى خطورة مرتفعاً يتطلب متابعة طبية سريعة.';

  @override
  String get cgResultBodyRed =>
      'آخر تسجيل للمريض يتضمن علامة تحذيرية. انقل المريض إلى الطوارئ الآن.';

  @override
  String get cgActionsTitle => 'الإجراءات الموصى بها';

  @override
  String get cgBackHome => 'العودة إلى صفحة مقدم الرعاية';

  @override
  String get navAlerts => 'التنبيهات';

  @override
  String get alertsTitle => 'التنبيهات';

  @override
  String get alertsEmpty => 'لا توجد تنبيهات خلال آخر 30 يوماً.';

  @override
  String get alertUrgentLabel => 'تنبيه عاجل';

  @override
  String get alertHighLabel => 'تنبيه مرتفع';

  @override
  String get alertReviewed => 'راجعه فريق الرعاية';

  @override
  String get alertWaiting => 'بانتظار مراجعة فريق الرعاية';

  @override
  String get medsTitle => 'الأدوية';

  @override
  String get medsEmpty => 'لا توجد أدوية نشطة مسجلة.';

  @override
  String get medsManagedNote => 'يدير فريق الرعاية قائمة الأدوية.';

  @override
  String get meTitle => 'حسابي';

  @override
  String get meRoleCaregiver => 'مقدم رعاية';

  @override
  String get meHospital => 'المستشفى';

  @override
  String get mePatient => 'المريض';

  @override
  String get meLanguage => 'اللغة';

  @override
  String get loadError =>
      'تعذر تحميل البيانات. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get relSpouse => 'الزوج/الزوجة';

  @override
  String get relSon => 'الابن';

  @override
  String get relDaughter => 'الابنة';

  @override
  String get relMother => 'الأم';

  @override
  String get relFather => 'الأب';

  @override
  String get relSibling => 'الأخ/الأخت';

  @override
  String get relRelative => 'قريب';

  @override
  String get relFriend => 'صديق';

  @override
  String get relOther => 'أخرى';

  @override
  String get cgRelationshipLabel => 'صلة القرابة';

  @override
  String get cgPrimaryCaregiver => 'مقدم الرعاية الأساسي';

  @override
  String get cgYouArePrimary => 'أنت مقدم الرعاية الأساسي';

  @override
  String get yesLabel => 'نعم';

  @override
  String get noLabel => 'لا';

  @override
  String get reportedByPatient => 'أرسله المريض';

  @override
  String reportedByCaregiver(String name) {
    return 'أرسله $name';
  }

  @override
  String reportedByCaregiverRel(String name, String relationship) {
    return 'أرسله $name ($relationship)';
  }

  @override
  String cgCaregiverLabelRel(String name, String relationship) {
    return 'مقدم الرعاية: $name ($relationship)';
  }

  @override
  String get cgMyPatientsTitle => 'مرضاي';

  @override
  String cgMyPatientsCount(int count) {
    return 'مرضاي ($count)';
  }

  @override
  String get cgPickerSubtitle =>
      'اختر المريض الذي تريد متابعة تسجيلاته وتنبيهاته.';

  @override
  String get cgSwitchPatient => 'تبديل';

  @override
  String cgLookingAfter(int count) {
    return 'أنت تتابع $count مرضى';
  }

  @override
  String cgOthersNeedAttention(int count) {
    return '$count من المرضى الآخرين بحاجة إلى متابعة';
  }

  @override
  String cgAlertsBadge(int count) {
    return '$count تنبيهات';
  }

  @override
  String get cgNoLongerAssigned =>
      'لم تعد مسؤولاً عن هذا المريض. تم تحديث قائمة مرضاك.';

  @override
  String get profilePrimaryCaregiver => 'مقدم الرعاية الأساسي';
}
