// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'RAQEEB';

  @override
  String comingSoon(String title) {
    return '$title – coming soon';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navStates => 'States';

  @override
  String get navMeds => 'Meds';

  @override
  String get navMe => 'Me';

  @override
  String get login => 'login';

  @override
  String get loginWelcomeTitle => 'Welcome to RAQEEB';

  @override
  String get loginWelcomeSubtitle => 'Your care, always connected.';

  @override
  String get loginContinueAs => 'CONTINUE AS';

  @override
  String get rolePatient => 'Patient';

  @override
  String get roleCaregiver => 'Caregiver';

  @override
  String get loginPatientIdLabel => 'Patient ID';

  @override
  String get loginCaregiverIdLabel => 'Caregiver ID';

  @override
  String get loginPatientIdHint => 'Enter your Patient ID';

  @override
  String get loginCaregiverIdHint => 'Enter your Caregiver ID';

  @override
  String get loginIdRequired => 'ID is required';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordHint => 'Enter your password';

  @override
  String get loginPasswordMinLength => 'Password must be at least 6 characters';

  @override
  String get loginRememberMe => 'Remember me';

  @override
  String get loginForgotPassword => 'Forgot Password?';

  @override
  String get loginButton => 'LOGIN';

  @override
  String homeHelloGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get homePatientName => 'Fatima';

  @override
  String get homeSubtitle => 'Cycle 3 • Day 5 of Chemotherapy (AC Protocol)';

  @override
  String get dailyWordTitle => 'DAILY WORD OF CARE';

  @override
  String dailyWordDay(int day) {
    return 'Day $day';
  }

  @override
  String get dailyWordQuote =>
      'Take things one step at a time. You\'re doing your best, and every small step matters. Be kind to yourself today.';

  @override
  String get dailyWordTip =>
      'Sip water steadily in small amounts through this morning.';

  @override
  String get dailyWordGentleTip => 'Gentle tip: ';

  @override
  String get eveningCheckinTitle => 'How did today feel?';

  @override
  String get eveningCheckinSubtitle => 'Tell us how you feel today.';

  @override
  String get moodGreat => 'I\'m Great';

  @override
  String get moodOkay => 'I\'m Okay';

  @override
  String get moodNotGreat => 'Not Great';

  @override
  String get checkinStatusCompleted => 'COMPLETED';

  @override
  String checkinStatusNotCompleted(String dueTime) {
    return 'NOT COMPLETED • DUE $dueTime';
  }

  @override
  String get eveningCheckinCompletedButton => 'Check-in Completed';

  @override
  String get eveningCheckinStartButton => 'Start Evening Check-in';

  @override
  String get careJourneyTitle => 'Today\'s Care Journey';

  @override
  String careJourneyProgress(int completed, int total, int percent) {
    return '$completed of $total ($percent%)';
  }

  @override
  String get journeyCheckinDone => 'Check-in: Done';

  @override
  String get journeyCheckinPending => 'Check-in: Pending';

  @override
  String journeyMedsTaken(int taken, int total) {
    return 'Meds: $taken/$total Taken';
  }

  @override
  String get journeyHydrationOnTrack => 'Hydration: On Track';

  @override
  String get medTamoxifenName => 'Tamoxifen';

  @override
  String get medTamoxifenDose => '20 mg';

  @override
  String get medEveningPeriod => 'Evening';

  @override
  String get medTamoxifenDue => 'Due at 8:00 PM • In 2 hours';

  @override
  String get medNextDose => 'Next dose: AC Protocol Day 6';

  @override
  String get medSubtitleTaken => 'Marked as taken • Well done!';

  @override
  String get medSubtitleSkipped => 'Skipped for now';

  @override
  String get medButtonTakenDone => 'Taken ✓';

  @override
  String get medButtonTaken => 'Taken';

  @override
  String get medButtonSkippedDone => 'Skipped';

  @override
  String get medButtonSkip => 'Skip';

  @override
  String get medViewSchedule => 'View Schedule & Meds →';

  @override
  String get scheduleHydrationTitle => 'Hydration Target (500ml)';

  @override
  String get scheduleStatusScheduled => 'Scheduled';

  @override
  String get scheduleRestTitle => 'Rest & Fatigue Pause (30m)';

  @override
  String get scheduleStatusUpcoming => 'Upcoming';

  @override
  String get careTeamSectionTitle => 'Care Team On-Call';

  @override
  String get careTeamClinicDirectory => 'Clinic Directory';

  @override
  String get careTeamDoctorName => 'Dr. Khalid A.';

  @override
  String get careTeamDoctorRole => 'Doctor';

  @override
  String get careTeamNurseName => 'Sarah N.';

  @override
  String get careTeamNurseRole => 'Nurse';

  @override
  String get sosAlertButton => 'SOS – ALERT MY CARE TEAM';

  @override
  String get checkinHeaderTitle => 'Symptom Check';

  @override
  String checkinStepProgress(int step, int totalSteps, String title) {
    return 'Step $step of $totalSteps • $title';
  }

  @override
  String checkinPercentDone(int percent) {
    return '$percent% Done';
  }

  @override
  String get checkinFeelingTitle => 'How are you feeling now?';

  @override
  String get checkinFeelingSubtitle =>
      'Tap any symptoms noticed since your last dose.';

  @override
  String get feelFineTitle => 'I feel fine';

  @override
  String get feelFineSubtitle =>
      'No active discomfort or side effects to report';

  @override
  String get symptomSearchHint => 'Search symptom...';

  @override
  String symptomCategoryAll(int count) {
    return 'All ($count)';
  }

  @override
  String get symptomCategoryDigestive => 'Digestive';

  @override
  String get symptomCategoryGeneral => 'General';

  @override
  String get symptomCategoryPainNeuro => 'Pain & Neuro';

  @override
  String get symptomNoSymptomsFound => 'No symptoms found';

  @override
  String get symptomSeverityFollow => 'Severity will follow →';

  @override
  String get checkinSummaryNoSymptoms => 'No symptoms to report';

  @override
  String get checkinSummaryNoneSelected => 'No symptoms selected';

  @override
  String checkinSummarySelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count symptoms selected',
      one: '1 symptom selected',
    );
    return '$_temp0';
  }

  @override
  String get checkinContinueButton =>
      'Continue to Follow-up Questions (Step 2)';

  @override
  String get checkinBackHomeButton => 'Back to Home';

  @override
  String get symptomNauseaName => 'Nausea';

  @override
  String get symptomNauseaDesc => 'Feeling sick to your stomach';

  @override
  String get symptomFatigueName => 'Fatigue';

  @override
  String get symptomFatigueDesc => 'Unusual tiredness';

  @override
  String get symptomVomitingName => 'Vomiting';

  @override
  String get symptomVomitingDesc => 'Throwing up';

  @override
  String get symptomShortnessBreathName => 'Shortness of Breath';

  @override
  String get symptomShortnessBreathDesc => 'Difficulty breathing';

  @override
  String get symptomNumbnessName => 'Numbness & Tingling';

  @override
  String get symptomNumbnessDesc => 'Pins and needles in fingers or toes';

  @override
  String get symptomFeverName => 'Fever & Shivers';

  @override
  String get symptomFeverDesc => 'Feeling hot or having chills';

  @override
  String get symptomDiarrheaName => 'Diarrhea';

  @override
  String get symptomDiarrheaDesc => 'Loose or watery stools';

  @override
  String get symptomHeadacheName => 'Headache';

  @override
  String get symptomHeadacheDesc => 'Pain or pressure in your head';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsMarkAllRead => 'Mark all read';

  @override
  String get notificationsFilterAll => 'All';

  @override
  String get notifCategoryMedications => 'Medications';

  @override
  String get notifCategoryCheckIns => 'Check-ins';

  @override
  String get notifCategoryRiskReports => 'Risk Reports';

  @override
  String get notificationsEmpty => 'No notifications';

  @override
  String get notificationMarkRead => 'Mark as read';

  @override
  String get notificationRemove => 'Remove';

  @override
  String notificationOpensScreen(String screen) {
    return 'Opens $screen';
  }

  @override
  String get alertGuaranteeTitle => 'Patient Alert Guarantee';

  @override
  String get alertGuaranteeBody =>
      'Urgent clinical alerts deliver immediate high-priority push notifications and automated emergency SMS even if Do-Not-Disturb is active.';

  @override
  String get notifTagActionRequired => 'ACTION REQUIRED';

  @override
  String get notifMeta1 => '10m ago • Oncology Care Plan';

  @override
  String get notifTitle1 => 'Medication Due: Ondansetron 8mg';

  @override
  String get notifBody1 =>
      'Scheduled dose for 2:00 PM is due now. Please confirm once taken to maintain symptom management and counter chemotherapy-induced nausea.';

  @override
  String get notifAction1 => 'Confirm Dose';

  @override
  String get notifTagClinicalAssessment => 'CLINICAL ASSESSMENT';

  @override
  String get notifMeta2 => '2h ago • AI Triage & Clinical Team';

  @override
  String get notifTitle2 => 'Morning Check-in Evaluated';

  @override
  String get notifBody2 =>
      'Your morning report was evaluated (Moderate Nausea • Yellow Alert). Clinical guidance and nurse review window updated. Hydration protocol recommended.';

  @override
  String get notifAction2 => 'View Clinical Assessment';

  @override
  String get notifTagUrgentEvent => 'URGENT EVENT';

  @override
  String get notifMeta3 => 'Yesterday • 10:42 PM';

  @override
  String get notifTitle3 => 'Emergency SOS Sent';

  @override
  String get notifBody3 =>
      'Emergency alert was recorded and sent to Dr. Khalid, on-call oncology nurse, and primary caregiver Fatima. Protocol resolved successfully.';

  @override
  String get notifAction3 => 'View SOS Details';

  @override
  String get notifTagArchivedRoutine => 'ARCHIVED ROUTINE';

  @override
  String get notifMeta4 => 'Sep 28 • 8:05 AM';

  @override
  String get notifTitle4 => 'Daily Morning Check-in';

  @override
  String get notifBody4 =>
      'Your scheduled 8:00 AM check-in was logged. Symptoms and answers archived in your health history.';

  @override
  String get notifAction4 => 'View Check-in';

  @override
  String get profileCarePlatform => 'Care Platform';

  @override
  String get profileBadgeText =>
      'Verified Patient ID #RQ-882109 • Active Clinical Enrollment';

  @override
  String get profileActiveProtocolTitle => 'Active Oncology Protocol';

  @override
  String get profileActiveStatus => 'Active';

  @override
  String get profileChemoProtocolLabel => 'Chemotherapy Protocol';

  @override
  String get profileCycleTimelineLabel => 'Cycle Timeline';

  @override
  String get profileMonitoringStatusLabel => 'Monitoring Status';

  @override
  String get profileClinicalRegimenLabel => 'Clinical Regimen';

  @override
  String get profileProtocol => 'AC Chemotherapy Protocol';

  @override
  String get profileCycleTimeline => 'Cycle 3 • Day 5 of 21';

  @override
  String get profileMonitoringStatus => 'High Monitoring Phase (Nadir Window)';

  @override
  String get profileRegimen =>
      'Doxorubicin + Cyclophosphamide (IV infusion every 21 days)';

  @override
  String get profileClinicalDossierTitle => 'Clinical Dossier';

  @override
  String get profileReadOnly => 'Read-Only';

  @override
  String get profileFullLegalName => 'Full Legal Name';

  @override
  String get profileAge => 'Age';

  @override
  String get profileAgeValue => '58 Years Old';

  @override
  String get profileMrn => 'Medical Record No. (MRN)';

  @override
  String get profileMrnValue => 'BHY-904218-ONC';

  @override
  String get profileAssignedOncologist => 'Assigned Oncologist';

  @override
  String get profileOncologistValue => 'Dr. Khalid Al-Mansoor (Consultant)';

  @override
  String get profileCareCoordinator => 'Care Coordinator';

  @override
  String get profileCoordinatorValue => 'SN Sarah N. (Oncology Nurse)';

  @override
  String get profileDossierFooterNote =>
      'Personal and medical information is managed exclusively by your oncology hospital care team. Contact your clinic coordinator for administrative updates.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsCareJourneyStatus => 'Care Journey active • Bahya';

  @override
  String get settingsSynced => 'Synced';

  @override
  String get settingsPatientName => 'Fatima Al-Otaibi';

  @override
  String get settingsPatientId => 'RQ-992014';

  @override
  String get settingsPatientLabel => 'Patient';

  @override
  String get settingsClinicName => 'Bahiya Hospital Oncology Patient';

  @override
  String get settingsAssignedCareTeam => 'ASSIGNED CARE TEAM';

  @override
  String get settingsCareTeamDoctor => 'Dr. Omar Al-Khatib';

  @override
  String get settingsCareTeamCaregiver => 'Tariq Mansoor (Caregiver)';

  @override
  String get settingsSecurityNote =>
      'Account credentials and medical IDs are managed securely by your oncology clinic to safeguard treatment records.';

  @override
  String get settingsPreferences => 'PREFERENCES';

  @override
  String get settingsAppLanguage => 'App Language';

  @override
  String get settingsAppLanguageSubtitle =>
      'Supports English and Arabic (العربية)';

  @override
  String get settingsAppLanguageCurrent => 'English (US)';

  @override
  String get settingsCheckinAlerts => 'Check-in & Medication Alerts';

  @override
  String get settingsCheckinAlertsSubtitle =>
      'Daily reminder at 09:00 AM & 08:00 PM';

  @override
  String get settingsHighContrast => 'High-Contrast & Large Text';

  @override
  String get settingsHighContrastSubtitle =>
      'Optimized readability for fatigue relief';

  @override
  String get settingsSupportInfo => 'SUPPORT & INFO';

  @override
  String get settingsHelpGuide => 'Help & Oncology Care Guide';

  @override
  String get settingsHelpGuideSubtitle =>
      'FAQs, triage steps & clinic helpline';

  @override
  String get settingsPrivacy => 'Privacy & Medical Data Security';

  @override
  String get settingsPrivacySubtitle => 'HIPAA & MoH Compliant';

  @override
  String get settingsAbout => 'About RAQEEB';

  @override
  String get settingsAboutSubtitle => 'v2.4.1 • Bahya';

  @override
  String get settingsLogOut => 'Log Out';

  @override
  String get settingsLogOutFootnote =>
      'Logging out requires your Patient ID to sign back in.';

  @override
  String get langSheetTitle => 'Select Language / اختر اللغة';

  @override
  String get langSheetSubtitle =>
      'Choose your preferred language for the interface and audio guidance.';

  @override
  String get langEnglishName => 'English';

  @override
  String get langEnglishTag => 'US';

  @override
  String get langEnglishActivePill => 'Active';

  @override
  String get langEnglishDetail =>
      'Left-to-right (LTR) layout • Standard clinical terminology';

  @override
  String get langEnglishVoice => 'English Voice Assistant Enabled';

  @override
  String get langArabicName => 'العربية';

  @override
  String get langArabicTag => 'Arabic';

  @override
  String get langArabicRtlPill => 'متوفر بالكامل (Full RTL)';

  @override
  String get langArabicDetail =>
      'تخطيط من اليمين إلى اليسار (RTL) • المصطلحات الطبية المعتمدة';

  @override
  String get langArabicVoice => 'المساعد الصوتي بالعربية الفصحى متوفر';

  @override
  String get langInfoBanner =>
      'Switching language adapts text alignment, symptom voice assistance, and oncology CTCAE question guidelines seamlessly without losing ongoing check-in data.';

  @override
  String get langApply => 'Apply Language • تطبيق';

  @override
  String get langCancel => 'Cancel • إلغاء';

  @override
  String get logoutTitle => 'Log Out of RAQEEB?';

  @override
  String get logoutBody =>
      'Are you sure you want to log out? You will no longer receive ';

  @override
  String get logoutHighlight => 'real-time medication alarms';

  @override
  String get logoutBodySuffix =>
      ' or critical oncology alerts until you sign back in.';

  @override
  String get logoutPatientAccountPill => 'Patient Account';

  @override
  String get logoutSyncNote =>
      'Your saved check-ins and symptom logs remain safely synchronized with your hospital.';

  @override
  String get logoutConfirm => 'Yes, Log Out';

  @override
  String get logoutCancel => 'Cancel & Stay Logged In';

  @override
  String get logoutUrgentLink => 'Urgent Medical Questions? Call MOH 937';

  @override
  String get sosConfirmationTitle => 'SOS Confirmation';

  @override
  String get sosConfirmationHeader => 'Emergency SOS Confirmation';

  @override
  String get sosConfirmationQuestion =>
      'Do you need urgent clinical emergency\nassistance right now?';

  @override
  String get sosOfflineBanner =>
      'No internet - an SMS will be sent to your caregiver';

  @override
  String get sosPressingSendWill => 'Pressing SEND SOS will instantly:';

  @override
  String get sosStep1 => 'Log your SOS with the current time.';

  @override
  String get sosStep2Part1 => 'Alert your primary oncologist ';

  @override
  String get sosStep2Doctor => 'Dr. Khalid';

  @override
  String get sosStep2Part2 => ' and on-call nurse ';

  @override
  String get sosStep2Nurse => 'Sarah N.';

  @override
  String get sosStep3Part1 =>
      'Send an emergency SMS & push dispatch to registered caregiver ';

  @override
  String get sosStep3Caregiver => 'Fatima Al-Otaibi.';

  @override
  String get sosSendEmergencyNow => 'SEND EMERGENCY SOS NOW';

  @override
  String get sosCancelImSafe => 'Cancel — I\'m Safe';

  @override
  String get sosCallHospital => 'Call Hospital';

  @override
  String sosSentAt(String sentAt) {
    return 'Sent at $sentAt';
  }

  @override
  String get sosSentTitle => 'SOS Sent';

  @override
  String get sosSentSubtitle =>
      'Your care team has been notified. Stay calm and\nseated while help is routed.';

  @override
  String get sosDispatchPriority => 'Dispatch Priority: Level 1';

  @override
  String get sosDispatchActive => 'ACTIVE';

  @override
  String get sosRapidResponseTitle => 'Oncology Rapid Response';

  @override
  String get sosRapidResponseSubtitle => 'On-call Nurse Sarah N. dispatched';

  @override
  String get sosRapidResponseStatus => 'Acknowledged • In Transit (4–6 min)';

  @override
  String get sosCaregiverAlertTitle => 'Caregiver Alert Sent';

  @override
  String get sosCaregiverAlertSubtitle =>
      'Omar Al-Fassi notified with live GPS pin';

  @override
  String get sosCaregiverAlertDelivery =>
      'Delivered via automated priority SMS';

  @override
  String get sosSharedLocationTitle => 'Shared Location';

  @override
  String get sosSharedLocationSubtitle => 'Home • Room 204 (Accurate to 3m)';

  @override
  String get sosCaregiverName => 'Omar Al-Fassi';

  @override
  String get sosCaregiverStatus => 'Phone ringing in background';

  @override
  String get sosCallHospitalLineNow => 'Call Hospital Line Now';

  @override
  String get sosBackToHome => 'Back to Home';

  @override
  String get analysisBrand => 'RAQEEB CARE';

  @override
  String get analysisTitle => 'Check In Analysis';

  @override
  String get analysisHeadline => 'Analyzing Your Check-in';

  @override
  String get analysisSubtitle =>
      'We\'re reviewing your symptoms and responses to prepare your health assessment. This may take a few moments.';

  @override
  String get analysisStepSubmittedTitle => 'Check-in Submitted';

  @override
  String get analysisStepSubmittedSubtitle =>
      'Symptoms and answers safely recorded';

  @override
  String get analysisStepAnalyzingTitle => 'Analyzing Reported Symptoms';

  @override
  String get analysisStepAnalyzingSubtitle =>
      'Cross-referencing reported severity guidelines';

  @override
  String get analysisStepPreparingTitle => 'Preparing Your Assessment';

  @override
  String get analysisStepPreparingSubtitle =>
      'Synthesizing recommendations for your care team';

  @override
  String get analysisStatusCompleted => 'Completed';

  @override
  String get analysisStatusInProgress => 'In Progress';

  @override
  String get analysisStatusUpcoming => 'Upcoming';

  @override
  String get analysisSecureNote =>
      'Encrypted & synchronized with Bahiya Hospital Oncology Care Registry';

  @override
  String get analysisPleaseWait =>
      'Please wait while we process your information.';

  @override
  String get notAssigned => 'Not assigned';

  @override
  String get retryButton => 'Retry';

  @override
  String get profileLoadError =>
      'Could not load your profile. Check your connection and try again.';

  @override
  String profileAgeYears(int age) {
    return '$age Years Old';
  }

  @override
  String profilePatientIdBadge(String patientId, String status) {
    return 'Patient ID #$patientId • $status';
  }

  @override
  String get profileEnrollmentActive => 'Active Clinical Enrollment';

  @override
  String get profileEnrollmentInactive => 'Inactive Profile';

  @override
  String profileCycleTimelineValue(int cycle, int total, int day) {
    return 'Cycle $cycle of $total • Day $day';
  }

  @override
  String get profileNoPatientLinked =>
      'No patient profile is linked to this account yet. Please contact your hospital.';

  @override
  String get checkinSymptomsLoadError =>
      'Could not load the symptoms. Check your connection and try again.';

  @override
  String get checkinQuestionsTitle => 'Symptom Details';

  @override
  String get checkinQuestionsSubtitle =>
      'Answer every question for each symptom you selected.';

  @override
  String checkinSymptomOf(int current, int total) {
    return 'Symptom $current of $total';
  }

  @override
  String get checkinNextSymptom => 'Next Symptom';

  @override
  String get checkinPreviousSymptom => 'Previous';

  @override
  String get checkinSendButton => 'Send Check-in';

  @override
  String get checkinAnswerAllHint => 'Answer all questions to continue';

  @override
  String checkinAnsweredCount(int answered, int total) {
    return '$answered of $total answered';
  }

  @override
  String checkinNumberHint(int min, int max) {
    return 'Enter a number ($min – $max)';
  }

  @override
  String checkinNumberInvalid(int min, int max) {
    return 'Enter a whole number between $min and $max';
  }

  @override
  String get resultTitle => 'Check-in Result';

  @override
  String get resultThanksTitle => 'Thank you, your check-in was sent';

  @override
  String get resultThanksBody =>
      'Your care team can see your answers. Keep following your treatment plan.';

  @override
  String get resultHighTitle => 'Your care team has been informed';

  @override
  String get resultHighBody =>
      'Some of your symptoms need attention. Your care team will review them soon.';

  @override
  String get resultUrgentTitle => 'Please contact your care team now';

  @override
  String get resultUrgentBody =>
      'Your answers show a warning sign and your care team has been alerted. If you feel very unwell, use SOS or go to the emergency department.';

  @override
  String get resultFeelFineTitle => 'Great, no symptoms today';

  @override
  String get resultFeelFineBody =>
      'Thank you for checking in. Keep resting and stay hydrated.';

  @override
  String get resultSendError => 'Could not send your check-in.';

  @override
  String get resultSymptomsTitle => 'Your symptoms';

  @override
  String resultGradeLabel(int grade) {
    return 'Grade $grade';
  }

  @override
  String get resultUseSos => 'Use SOS';

  @override
  String get resultBackHome => 'Back to Home';

  @override
  String get riskLevelNone => 'No grade';

  @override
  String get riskLevelLow => 'Low';

  @override
  String get riskLevelModerate => 'Moderate';

  @override
  String get riskLevelHigh => 'High';

  @override
  String get riskLevelUrgent => 'Urgent';

  @override
  String get profileAssignedNurse => 'Assigned Nurse';

  @override
  String get profileAssignedDoctor => 'Assigned Doctor';

  @override
  String get checkinCancelReturnHome => 'Cancel & Return to Home';

  @override
  String get checkinContinueToQuestions =>
      'Continue to Follow-up Questions (Step 2)';

  @override
  String cgFeelingTitle(String name) {
    return 'How is $name feeling?';
  }

  @override
  String cgFeelingSubtitle(String name) {
    return 'Select any symptoms $name has experienced since the last dose or check-in.';
  }

  @override
  String cgFeelsFineTitle(String name) {
    return '$name feels fine';
  }

  @override
  String cgSymptomsSelectedFor(int count, String name) {
    return '$count selected for $name';
  }

  @override
  String get severityDetailsFollow => 'Severity details will follow';

  @override
  String get questionsTitle => 'Follow-up Questions';

  @override
  String questionsSymptomTracked(int current, int total) {
    return 'SYMPTOM $current OF $total TRACKED';
  }

  @override
  String questionChip(int current, int total) {
    return 'Q$current OF $total';
  }

  @override
  String get questionsContinue => 'Continue';

  @override
  String get questionsContinueToReview => 'Continue to Final Review';

  @override
  String get questionsPreviousStep => 'Previous Step';

  @override
  String get questionsTipTitle => 'Care Companion Tip';

  @override
  String get questionsTipBody =>
      'Answer based on how you have felt since your last check-in. There are no wrong answers.';

  @override
  String get cgTipTitle => 'Care Team Note';

  @override
  String cgTipBody(String name) {
    return 'Answer based on what $name told you or what you observed today.';
  }

  @override
  String cgOnBehalfTitle(String name) {
    return 'Reporting on behalf of $name';
  }

  @override
  String get cgOnBehalfSubtitle =>
      'You are entering the patient\'s clinical log';

  @override
  String get reviewStepTitle => 'Final Review';

  @override
  String get reviewHeadline => 'Review Today\'s Check-in';

  @override
  String get reviewSubtitle =>
      'Please check your symptoms and answers before submitting to your oncology care team.';

  @override
  String cgReviewHeadline(String name) {
    return 'Review $name\'s Check-in';
  }

  @override
  String cgReviewSubtitle(String name) {
    return 'Please verify $name\'s reported symptoms and answers before submitting to the care team.';
  }

  @override
  String get reviewAfterSubmitTitle => 'After you submit';

  @override
  String reviewAfterSubmitBody(String team) {
    return 'Your check-in will be evaluated under CTCAE rules and routed to $team.';
  }

  @override
  String get reviewCareTeamFallback => 'your care team';

  @override
  String get reviewAnd => 'and';

  @override
  String get reviewSummaryTitle => 'Check-in Summary';

  @override
  String get reviewSummarySymptoms => 'Symptoms';

  @override
  String get reviewSummaryAnswers => 'Answers';

  @override
  String get reviewSummaryMood => 'Mood';

  @override
  String get reviewSummaryTime => 'Time';

  @override
  String get reviewSummaryNoMood => 'Not selected';

  @override
  String get reviewReportedSymptoms => 'Reported Symptoms';

  @override
  String get reviewEdit => 'Edit';

  @override
  String get reviewTreatmentContext => 'Treatment Context';

  @override
  String get reviewSubmit => 'Submit Daily Check-in';

  @override
  String cgReviewSubmit(String name) {
    return 'Submit Check-in for $name';
  }

  @override
  String get reviewSending => 'Sending...';

  @override
  String get reviewBackToQuestions => 'Back to Follow-up Questions';

  @override
  String cgReportingFor(String name) {
    return 'Reporting for $name';
  }

  @override
  String get cgReportingForSubtitle =>
      'You are entering the patient\'s information.';

  @override
  String cgCaregiverLabel(String name) {
    return 'Caregiver: $name';
  }

  @override
  String get cgAuthorized => 'Authorized';

  @override
  String get activePatient => 'Active Patient';

  @override
  String patientMrnShort(String mrn) {
    return 'MRN #$mrn';
  }

  @override
  String patientAgeShort(int age) {
    return 'Age $age';
  }

  @override
  String get careTeamRoutingTitle => 'Automatic Care Team Routing';

  @override
  String get liveChip => 'Live';

  @override
  String cgConsent(String name) {
    return 'By submitting, I confirm that I am authorized to report health details on behalf of $name and the entries represent the patient\'s condition today.';
  }

  @override
  String get cgConsentRequired => 'Please confirm the authorization first.';

  @override
  String get statusGreen => 'GREEN • STABLE';

  @override
  String get statusYellow => 'YELLOW • NEEDS ATTENTION';

  @override
  String get statusOrange => 'ORANGE • HIGHER RISK';

  @override
  String get statusRed => 'RED • CRITICAL';

  @override
  String get statusMissing => 'MISSING CHECK-IN';

  @override
  String get statusShortStable => 'STABLE';

  @override
  String get statusShortAttention => 'NEEDS ATTENTION';

  @override
  String get statusShortHigh => 'HIGH RISK';

  @override
  String get statusShortCritical => 'CRITICAL';

  @override
  String get resultCheckinComplete => 'Check-in Complete';

  @override
  String get resultHeaderHome => 'Home';

  @override
  String get resultHeaderEmergency => 'Emergency Result';

  @override
  String get resultGreenTitle => 'Symptoms Look Stable & On Track';

  @override
  String get resultGreenBody =>
      'Great job checking in today. Your answers show no concerning pattern. Keep up your routine and stay well hydrated.';

  @override
  String get resultYellowTitle =>
      'Mild Symptoms Reported — Self-Care Recommended';

  @override
  String get resultYellowBody =>
      'Your symptoms are mild. No escalation is needed now. Follow the self-care steps below and keep monitoring how you feel.';

  @override
  String get resultOrangeTitle => 'Higher-Risk Symptoms Detected';

  @override
  String get resultOrangeBody =>
      'Your answers show a higher-risk symptom pattern under CTCAE rules. Your care team has been alerted automatically.';

  @override
  String get resultRedTitle => 'Immediate Attention Required';

  @override
  String get resultRedBody =>
      'Your answers include a warning sign. Go to the nearest emergency department or call an ambulance now. Your care team has been alerted.';

  @override
  String get resultCtcaeFooter =>
      'CTCAE rule-based decision support • Not a medical diagnosis.';

  @override
  String resultSymptomCluster(int n) {
    return 'SYMPTOM $n';
  }

  @override
  String get resultCareTeamTitle => 'Your Care Team';

  @override
  String get resultAlertSent => 'Alert sent to your care team';

  @override
  String get resultAlertSeen => 'Your care team has reviewed it';

  @override
  String get resultLoggedRecord =>
      'Logged in the care record — reviewed during regular clinic follow-up.';

  @override
  String get resultNextCheckinTitle => 'Next Scheduled Check-in';

  @override
  String get planTitleGreen => 'Today\'s Wellness Plan';

  @override
  String get planTitleYellow => 'Recommended Self-Care Steps';

  @override
  String get planTitleOrange => 'Immediate Care Plan';

  @override
  String get planTitleRed => 'Emergency Steps';

  @override
  String stepsCount(int n) {
    return '$n Steps';
  }

  @override
  String get planG1T => 'Daily Hydration Target';

  @override
  String get planG1B =>
      'Drink at least 2 liters of water or fluids throughout the day.';

  @override
  String get planG2T => 'Timely Medication';

  @override
  String get planG2B => 'Continue the prescribed medicines on schedule.';

  @override
  String get planG3T => 'Gentle Movement & Rest';

  @override
  String get planG3B =>
      'Take short light walks and rest when the body needs it.';

  @override
  String get planY1T => 'Hydration & Small Meals';

  @override
  String get planY1B =>
      'Sip small amounts of water or clear broth; eat bland, light snacks.';

  @override
  String get planY2T => 'Adequate Rest';

  @override
  String get planY2B =>
      'Schedule 20–30 minute rest breaks between daily activities.';

  @override
  String get planY3T => 'Track Symptoms';

  @override
  String get planY3B =>
      'Send a new check-in if anything changes or gets worse.';

  @override
  String get planO1T => 'Contact the Care Team';

  @override
  String get planO1B =>
      'Your care team has been alerted. Expect a call and keep your phone close.';

  @override
  String get planO2T => 'Follow Your Prescriptions';

  @override
  String get planO2B =>
      'Take only the medicines prescribed by your doctor for these symptoms.';

  @override
  String get planO3T => 'Keep Monitoring';

  @override
  String get planO3B =>
      'If symptoms get worse, send a new check-in or use SOS.';

  @override
  String get planR1T => 'Go to Emergency Now';

  @override
  String get planR1B =>
      'Go to the nearest emergency department or call an ambulance. Do not wait.';

  @override
  String get planR2T => 'Bring Your Treatment Details';

  @override
  String get planR2B =>
      'Take your medication list and tell the staff you are on chemotherapy.';

  @override
  String get planR3T => 'Keep Your Phone On';

  @override
  String get planR3B => 'Your care team has been alerted and may call you.';

  @override
  String get callCareTeam => 'Call Care Team';

  @override
  String callEmergency(String number) {
    return 'Call Emergency ($number)';
  }

  @override
  String get safetyNoteTitle => 'Safety Note';

  @override
  String get safetyNoteBody =>
      'If symptoms get worse unexpectedly, call your care team or use SOS at any time.';

  @override
  String get cgBrand => 'RAQEEB CARE';

  @override
  String get cgTitleGreen => 'No concerning condition';

  @override
  String get cgTitleYellow => 'Mild Symptoms Reported';

  @override
  String get cgTitleOrange => 'Elevated Risk Detected';

  @override
  String get cgTitleRed => 'Critical condition identified';

  @override
  String get cgTitleMissing => 'Today\'s check-in is missing';

  @override
  String cgMissingBody(String name) {
    return '$name has not sent a check-in today.';
  }

  @override
  String cgLastCheckin(String time) {
    return 'Last check-in: $time';
  }

  @override
  String get cgNoCheckinYet => 'No check-ins yet';

  @override
  String get cgActionGreen => 'Continue routine monitoring.';

  @override
  String get cgActionYellow =>
      'Keep monitoring and review the latest check-in.';

  @override
  String get cgActionOrange => 'Care team alerted — follow-up required.';

  @override
  String get cgActionRed =>
      'Immediate action required — take the patient to emergency care now.';

  @override
  String get cgEnterOnBehalf => 'Enter today\'s check-in on behalf';

  @override
  String get cgViewDetails => 'View check-in details';

  @override
  String get cgOpenAlert => 'Open alert details';

  @override
  String cgCallName(String name) {
    return 'Call $name';
  }

  @override
  String get cgPatientPhone => 'Patient phone';

  @override
  String get cgContactsTitle => 'One-touch care team contacts';

  @override
  String cgActiveAlerts(int n) {
    return '$n Active';
  }

  @override
  String get cgActiveAlertsSub => 'Unreviewed alerts';

  @override
  String get cgNoActiveAlerts => 'No active alerts';

  @override
  String get cgCurrentMeds => 'Current medication';

  @override
  String get cgSymptomsTile => 'Symptoms';

  @override
  String get cgGradeTile => 'Highest grade';

  @override
  String get cgAlertTile => 'Alert';

  @override
  String get cgAlertNone => 'None';

  @override
  String get cgAlertSent => 'Sent';

  @override
  String get cgAlertSeen => 'Reviewed';

  @override
  String get cgSos => 'SOS - Alert my care team';

  @override
  String cgChemoCycle(int cycle, int day) {
    return 'Chemotherapy Cycle $cycle • Day $day';
  }

  @override
  String get cgResultBodyGreen =>
      'The patient\'s latest check-in shows no concerning symptoms. Continue routine monitoring.';

  @override
  String get cgResultBodyYellow =>
      'The patient\'s latest check-in indicates mild symptoms that need attention and continued monitoring.';

  @override
  String get cgResultBodyOrange =>
      'The patient\'s latest check-in indicates an elevated risk level that requires prompt clinical follow-up.';

  @override
  String get cgResultBodyRed =>
      'The patient\'s latest check-in includes a warning sign. Take the patient to emergency care now.';

  @override
  String get cgActionsTitle => 'Recommended actions';

  @override
  String get cgBackHome => 'Back to caregiver home';

  @override
  String get navAlerts => 'Alerts';

  @override
  String get alertsTitle => 'Alerts';

  @override
  String get alertsEmpty => 'No alerts in the last 30 days.';

  @override
  String get alertUrgentLabel => 'Urgent alert';

  @override
  String get alertHighLabel => 'High alert';

  @override
  String get alertReviewed => 'Reviewed by the care team';

  @override
  String get alertWaiting => 'Waiting for care team review';

  @override
  String get medsTitle => 'Medications';

  @override
  String get medsEmpty => 'No active medications recorded.';

  @override
  String get medsManagedNote => 'Medications are managed by the care team.';

  @override
  String get meTitle => 'My Account';

  @override
  String get meRoleCaregiver => 'Caregiver';

  @override
  String get meHospital => 'Hospital';

  @override
  String get mePatient => 'Patient';

  @override
  String get meLanguage => 'Language';

  @override
  String get loadError =>
      'Could not load the data. Check your connection and try again.';

  @override
  String get relSpouse => 'Spouse';

  @override
  String get relSon => 'Son';

  @override
  String get relDaughter => 'Daughter';

  @override
  String get relMother => 'Mother';

  @override
  String get relFather => 'Father';

  @override
  String get relSibling => 'Sibling';

  @override
  String get relRelative => 'Relative';

  @override
  String get relFriend => 'Friend';

  @override
  String get relOther => 'Other';

  @override
  String get cgRelationshipLabel => 'Relationship';

  @override
  String get cgPrimaryCaregiver => 'Primary caregiver';

  @override
  String get cgYouArePrimary => 'You are the primary caregiver';

  @override
  String get yesLabel => 'Yes';

  @override
  String get noLabel => 'No';

  @override
  String get reportedByPatient => 'Sent by the patient';

  @override
  String reportedByCaregiver(String name) {
    return 'Reported by $name';
  }

  @override
  String reportedByCaregiverRel(String name, String relationship) {
    return 'Reported by $name ($relationship)';
  }

  @override
  String cgCaregiverLabelRel(String name, String relationship) {
    return 'Caregiver: $name ($relationship)';
  }

  @override
  String get cgMyPatientsTitle => 'My patients';

  @override
  String cgMyPatientsCount(int count) {
    return 'My patients ($count)';
  }

  @override
  String get cgPickerSubtitle =>
      'Choose the patient whose check-ins and alerts you want to see.';

  @override
  String get cgSwitchPatient => 'Switch';

  @override
  String cgLookingAfter(int count) {
    return 'You look after $count patients';
  }

  @override
  String cgOthersNeedAttention(int count) {
    return '$count other patient(s) need attention';
  }

  @override
  String cgAlertsBadge(int count) {
    return '$count alerts';
  }

  @override
  String get cgNoLongerAssigned =>
      'You are no longer assigned to this patient. Your patient list was updated.';

  @override
  String get profilePrimaryCaregiver => 'Primary Caregiver';
}
