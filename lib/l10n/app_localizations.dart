import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'RAQEEB'**
  String get appName;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'{title} – coming soon'**
  String comingSoon(String title);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navStates.
  ///
  /// In en, this message translates to:
  /// **'States'**
  String get navStates;

  /// No description provided for @navMeds.
  ///
  /// In en, this message translates to:
  /// **'Meds'**
  String get navMeds;

  /// No description provided for @navMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get navMe;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'login'**
  String get login;

  /// No description provided for @loginWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to RAQEEB'**
  String get loginWelcomeTitle;

  /// No description provided for @loginWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your care, always connected.'**
  String get loginWelcomeSubtitle;

  /// No description provided for @loginContinueAs.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE AS'**
  String get loginContinueAs;

  /// No description provided for @rolePatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get rolePatient;

  /// No description provided for @roleCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get roleCaregiver;

  /// No description provided for @loginPatientIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Patient ID'**
  String get loginPatientIdLabel;

  /// No description provided for @loginCaregiverIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Caregiver ID'**
  String get loginCaregiverIdLabel;

  /// No description provided for @loginPatientIdHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your Patient ID'**
  String get loginPatientIdHint;

  /// No description provided for @loginCaregiverIdHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your Caregiver ID'**
  String get loginCaregiverIdHint;

  /// No description provided for @loginIdRequired.
  ///
  /// In en, this message translates to:
  /// **'ID is required'**
  String get loginIdRequired;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordHint;

  /// No description provided for @loginPasswordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get loginPasswordMinLength;

  /// No description provided for @loginRememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get loginRememberMe;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get loginForgotPassword;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get loginButton;

  /// No description provided for @homeHelloGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String homeHelloGreeting(String name);

  /// No description provided for @homePatientName.
  ///
  /// In en, this message translates to:
  /// **'Fatima'**
  String get homePatientName;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cycle 3 • Day 5 of Chemotherapy (AC Protocol)'**
  String get homeSubtitle;

  /// No description provided for @dailyWordTitle.
  ///
  /// In en, this message translates to:
  /// **'DAILY WORD OF CARE'**
  String get dailyWordTitle;

  /// No description provided for @dailyWordDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String dailyWordDay(int day);

  /// No description provided for @dailyWordQuote.
  ///
  /// In en, this message translates to:
  /// **'Take things one step at a time. You\'re doing your best, and every small step matters. Be kind to yourself today.'**
  String get dailyWordQuote;

  /// No description provided for @dailyWordTip.
  ///
  /// In en, this message translates to:
  /// **'Sip water steadily in small amounts through this morning.'**
  String get dailyWordTip;

  /// No description provided for @dailyWordGentleTip.
  ///
  /// In en, this message translates to:
  /// **'Gentle tip: '**
  String get dailyWordGentleTip;

  /// No description provided for @eveningCheckinTitle.
  ///
  /// In en, this message translates to:
  /// **'How did today feel?'**
  String get eveningCheckinTitle;

  /// No description provided for @eveningCheckinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us how you feel today.'**
  String get eveningCheckinSubtitle;

  /// No description provided for @moodGreat.
  ///
  /// In en, this message translates to:
  /// **'I\'m Great'**
  String get moodGreat;

  /// No description provided for @moodOkay.
  ///
  /// In en, this message translates to:
  /// **'I\'m Okay'**
  String get moodOkay;

  /// No description provided for @moodNotGreat.
  ///
  /// In en, this message translates to:
  /// **'Not Great'**
  String get moodNotGreat;

  /// No description provided for @checkinStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get checkinStatusCompleted;

  /// No description provided for @checkinStatusNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'NOT COMPLETED • DUE {dueTime}'**
  String checkinStatusNotCompleted(String dueTime);

  /// No description provided for @eveningCheckinCompletedButton.
  ///
  /// In en, this message translates to:
  /// **'Check-in Completed'**
  String get eveningCheckinCompletedButton;

  /// No description provided for @eveningCheckinStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start Evening Check-in'**
  String get eveningCheckinStartButton;

  /// No description provided for @careJourneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Care Journey'**
  String get careJourneyTitle;

  /// No description provided for @careJourneyProgress.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} ({percent}%)'**
  String careJourneyProgress(int completed, int total, int percent);

  /// No description provided for @journeyCheckinDone.
  ///
  /// In en, this message translates to:
  /// **'Check-in: Done'**
  String get journeyCheckinDone;

  /// No description provided for @journeyCheckinPending.
  ///
  /// In en, this message translates to:
  /// **'Check-in: Pending'**
  String get journeyCheckinPending;

  /// No description provided for @journeyMedsTaken.
  ///
  /// In en, this message translates to:
  /// **'Meds: {taken}/{total} Taken'**
  String journeyMedsTaken(int taken, int total);

  /// No description provided for @journeyHydrationOnTrack.
  ///
  /// In en, this message translates to:
  /// **'Hydration: On Track'**
  String get journeyHydrationOnTrack;

  /// No description provided for @medTamoxifenName.
  ///
  /// In en, this message translates to:
  /// **'Tamoxifen'**
  String get medTamoxifenName;

  /// No description provided for @medTamoxifenDose.
  ///
  /// In en, this message translates to:
  /// **'20 mg'**
  String get medTamoxifenDose;

  /// No description provided for @medEveningPeriod.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get medEveningPeriod;

  /// No description provided for @medTamoxifenDue.
  ///
  /// In en, this message translates to:
  /// **'Due at 8:00 PM • In 2 hours'**
  String get medTamoxifenDue;

  /// No description provided for @medNextDose.
  ///
  /// In en, this message translates to:
  /// **'Next dose: AC Protocol Day 6'**
  String get medNextDose;

  /// No description provided for @medSubtitleTaken.
  ///
  /// In en, this message translates to:
  /// **'Marked as taken • Well done!'**
  String get medSubtitleTaken;

  /// No description provided for @medSubtitleSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped for now'**
  String get medSubtitleSkipped;

  /// No description provided for @medButtonTakenDone.
  ///
  /// In en, this message translates to:
  /// **'Taken ✓'**
  String get medButtonTakenDone;

  /// No description provided for @medButtonTaken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get medButtonTaken;

  /// No description provided for @medButtonSkippedDone.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get medButtonSkippedDone;

  /// No description provided for @medButtonSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get medButtonSkip;

  /// No description provided for @medViewSchedule.
  ///
  /// In en, this message translates to:
  /// **'View Schedule & Meds →'**
  String get medViewSchedule;

  /// No description provided for @scheduleHydrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Hydration Target (500ml)'**
  String get scheduleHydrationTitle;

  /// No description provided for @scheduleStatusScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduleStatusScheduled;

  /// No description provided for @scheduleRestTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest & Fatigue Pause (30m)'**
  String get scheduleRestTitle;

  /// No description provided for @scheduleStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get scheduleStatusUpcoming;

  /// No description provided for @careTeamSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Care Team On-Call'**
  String get careTeamSectionTitle;

  /// No description provided for @careTeamClinicDirectory.
  ///
  /// In en, this message translates to:
  /// **'Clinic Directory'**
  String get careTeamClinicDirectory;

  /// No description provided for @careTeamDoctorName.
  ///
  /// In en, this message translates to:
  /// **'Dr. Khalid A.'**
  String get careTeamDoctorName;

  /// No description provided for @careTeamDoctorRole.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get careTeamDoctorRole;

  /// No description provided for @careTeamNurseName.
  ///
  /// In en, this message translates to:
  /// **'Sarah N.'**
  String get careTeamNurseName;

  /// No description provided for @careTeamNurseRole.
  ///
  /// In en, this message translates to:
  /// **'Nurse'**
  String get careTeamNurseRole;

  /// No description provided for @sosAlertButton.
  ///
  /// In en, this message translates to:
  /// **'SOS – ALERT MY CARE TEAM'**
  String get sosAlertButton;

  /// No description provided for @checkinHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Symptom Check'**
  String get checkinHeaderTitle;

  /// No description provided for @checkinStepProgress.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {totalSteps} • {title}'**
  String checkinStepProgress(int step, int totalSteps, String title);

  /// No description provided for @checkinPercentDone.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Done'**
  String checkinPercentDone(int percent);

  /// No description provided for @checkinFeelingTitle.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling now?'**
  String get checkinFeelingTitle;

  /// No description provided for @checkinFeelingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap any symptoms noticed since your last dose.'**
  String get checkinFeelingSubtitle;

  /// No description provided for @feelFineTitle.
  ///
  /// In en, this message translates to:
  /// **'I feel fine'**
  String get feelFineTitle;

  /// No description provided for @feelFineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No active discomfort or side effects to report'**
  String get feelFineSubtitle;

  /// No description provided for @symptomSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search symptom...'**
  String get symptomSearchHint;

  /// No description provided for @symptomCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String symptomCategoryAll(int count);

  /// No description provided for @symptomCategoryDigestive.
  ///
  /// In en, this message translates to:
  /// **'Digestive'**
  String get symptomCategoryDigestive;

  /// No description provided for @symptomCategoryGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get symptomCategoryGeneral;

  /// No description provided for @symptomCategoryPainNeuro.
  ///
  /// In en, this message translates to:
  /// **'Pain & Neuro'**
  String get symptomCategoryPainNeuro;

  /// No description provided for @symptomNoSymptomsFound.
  ///
  /// In en, this message translates to:
  /// **'No symptoms found'**
  String get symptomNoSymptomsFound;

  /// No description provided for @symptomSeverityFollow.
  ///
  /// In en, this message translates to:
  /// **'Severity will follow →'**
  String get symptomSeverityFollow;

  /// No description provided for @checkinSummaryNoSymptoms.
  ///
  /// In en, this message translates to:
  /// **'No symptoms to report'**
  String get checkinSummaryNoSymptoms;

  /// No description provided for @checkinSummaryNoneSelected.
  ///
  /// In en, this message translates to:
  /// **'No symptoms selected'**
  String get checkinSummaryNoneSelected;

  /// No description provided for @checkinSummarySelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 symptom selected} other{{count} symptoms selected}}'**
  String checkinSummarySelected(int count);

  /// No description provided for @checkinContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue to Follow-up Questions (Step 2)'**
  String get checkinContinueButton;

  /// No description provided for @checkinBackHomeButton.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get checkinBackHomeButton;

  /// No description provided for @symptomNauseaName.
  ///
  /// In en, this message translates to:
  /// **'Nausea'**
  String get symptomNauseaName;

  /// No description provided for @symptomNauseaDesc.
  ///
  /// In en, this message translates to:
  /// **'Feeling sick to your stomach'**
  String get symptomNauseaDesc;

  /// No description provided for @symptomFatigueName.
  ///
  /// In en, this message translates to:
  /// **'Fatigue'**
  String get symptomFatigueName;

  /// No description provided for @symptomFatigueDesc.
  ///
  /// In en, this message translates to:
  /// **'Unusual tiredness'**
  String get symptomFatigueDesc;

  /// No description provided for @symptomVomitingName.
  ///
  /// In en, this message translates to:
  /// **'Vomiting'**
  String get symptomVomitingName;

  /// No description provided for @symptomVomitingDesc.
  ///
  /// In en, this message translates to:
  /// **'Throwing up'**
  String get symptomVomitingDesc;

  /// No description provided for @symptomShortnessBreathName.
  ///
  /// In en, this message translates to:
  /// **'Shortness of Breath'**
  String get symptomShortnessBreathName;

  /// No description provided for @symptomShortnessBreathDesc.
  ///
  /// In en, this message translates to:
  /// **'Difficulty breathing'**
  String get symptomShortnessBreathDesc;

  /// No description provided for @symptomNumbnessName.
  ///
  /// In en, this message translates to:
  /// **'Numbness & Tingling'**
  String get symptomNumbnessName;

  /// No description provided for @symptomNumbnessDesc.
  ///
  /// In en, this message translates to:
  /// **'Pins and needles in fingers or toes'**
  String get symptomNumbnessDesc;

  /// No description provided for @symptomFeverName.
  ///
  /// In en, this message translates to:
  /// **'Fever & Shivers'**
  String get symptomFeverName;

  /// No description provided for @symptomFeverDesc.
  ///
  /// In en, this message translates to:
  /// **'Feeling hot or having chills'**
  String get symptomFeverDesc;

  /// No description provided for @symptomDiarrheaName.
  ///
  /// In en, this message translates to:
  /// **'Diarrhea'**
  String get symptomDiarrheaName;

  /// No description provided for @symptomDiarrheaDesc.
  ///
  /// In en, this message translates to:
  /// **'Loose or watery stools'**
  String get symptomDiarrheaDesc;

  /// No description provided for @symptomHeadacheName.
  ///
  /// In en, this message translates to:
  /// **'Headache'**
  String get symptomHeadacheName;

  /// No description provided for @symptomHeadacheDesc.
  ///
  /// In en, this message translates to:
  /// **'Pain or pressure in your head'**
  String get symptomHeadacheDesc;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationsFilterAll;

  /// No description provided for @notifCategoryMedications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get notifCategoryMedications;

  /// No description provided for @notifCategoryCheckIns.
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get notifCategoryCheckIns;

  /// No description provided for @notifCategoryRiskReports.
  ///
  /// In en, this message translates to:
  /// **'Risk Reports'**
  String get notifCategoryRiskReports;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get notificationsEmpty;

  /// No description provided for @notificationMarkRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get notificationMarkRead;

  /// No description provided for @notificationRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get notificationRemove;

  /// No description provided for @notificationOpensScreen.
  ///
  /// In en, this message translates to:
  /// **'Opens {screen}'**
  String notificationOpensScreen(String screen);

  /// No description provided for @alertGuaranteeTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient Alert Guarantee'**
  String get alertGuaranteeTitle;

  /// No description provided for @alertGuaranteeBody.
  ///
  /// In en, this message translates to:
  /// **'Urgent clinical alerts deliver immediate high-priority push notifications and automated emergency SMS even if Do-Not-Disturb is active.'**
  String get alertGuaranteeBody;

  /// No description provided for @notifTagActionRequired.
  ///
  /// In en, this message translates to:
  /// **'ACTION REQUIRED'**
  String get notifTagActionRequired;

  /// No description provided for @notifMeta1.
  ///
  /// In en, this message translates to:
  /// **'10m ago • Oncology Care Plan'**
  String get notifMeta1;

  /// No description provided for @notifTitle1.
  ///
  /// In en, this message translates to:
  /// **'Medication Due: Ondansetron 8mg'**
  String get notifTitle1;

  /// No description provided for @notifBody1.
  ///
  /// In en, this message translates to:
  /// **'Scheduled dose for 2:00 PM is due now. Please confirm once taken to maintain symptom management and counter chemotherapy-induced nausea.'**
  String get notifBody1;

  /// No description provided for @notifAction1.
  ///
  /// In en, this message translates to:
  /// **'Confirm Dose'**
  String get notifAction1;

  /// No description provided for @notifTagClinicalAssessment.
  ///
  /// In en, this message translates to:
  /// **'CLINICAL ASSESSMENT'**
  String get notifTagClinicalAssessment;

  /// No description provided for @notifMeta2.
  ///
  /// In en, this message translates to:
  /// **'2h ago • AI Triage & Clinical Team'**
  String get notifMeta2;

  /// No description provided for @notifTitle2.
  ///
  /// In en, this message translates to:
  /// **'Morning Check-in Evaluated'**
  String get notifTitle2;

  /// No description provided for @notifBody2.
  ///
  /// In en, this message translates to:
  /// **'Your morning report was evaluated (Moderate Nausea • Yellow Alert). Clinical guidance and nurse review window updated. Hydration protocol recommended.'**
  String get notifBody2;

  /// No description provided for @notifAction2.
  ///
  /// In en, this message translates to:
  /// **'View Clinical Assessment'**
  String get notifAction2;

  /// No description provided for @notifTagUrgentEvent.
  ///
  /// In en, this message translates to:
  /// **'URGENT EVENT'**
  String get notifTagUrgentEvent;

  /// No description provided for @notifMeta3.
  ///
  /// In en, this message translates to:
  /// **'Yesterday • 10:42 PM'**
  String get notifMeta3;

  /// No description provided for @notifTitle3.
  ///
  /// In en, this message translates to:
  /// **'Emergency SOS Sent'**
  String get notifTitle3;

  /// No description provided for @notifBody3.
  ///
  /// In en, this message translates to:
  /// **'Emergency alert was recorded and sent to Dr. Khalid, on-call oncology nurse, and primary caregiver Fatima. Protocol resolved successfully.'**
  String get notifBody3;

  /// No description provided for @notifAction3.
  ///
  /// In en, this message translates to:
  /// **'View SOS Details'**
  String get notifAction3;

  /// No description provided for @notifTagArchivedRoutine.
  ///
  /// In en, this message translates to:
  /// **'ARCHIVED ROUTINE'**
  String get notifTagArchivedRoutine;

  /// No description provided for @notifMeta4.
  ///
  /// In en, this message translates to:
  /// **'Sep 28 • 8:05 AM'**
  String get notifMeta4;

  /// No description provided for @notifTitle4.
  ///
  /// In en, this message translates to:
  /// **'Daily Morning Check-in'**
  String get notifTitle4;

  /// No description provided for @notifBody4.
  ///
  /// In en, this message translates to:
  /// **'Your scheduled 8:00 AM check-in was logged. Symptoms and answers archived in your health history.'**
  String get notifBody4;

  /// No description provided for @notifAction4.
  ///
  /// In en, this message translates to:
  /// **'View Check-in'**
  String get notifAction4;

  /// No description provided for @profileCarePlatform.
  ///
  /// In en, this message translates to:
  /// **'Care Platform'**
  String get profileCarePlatform;

  /// No description provided for @profileBadgeText.
  ///
  /// In en, this message translates to:
  /// **'Verified Patient ID #RQ-882109 • Active Clinical Enrollment'**
  String get profileBadgeText;

  /// No description provided for @profileActiveProtocolTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Oncology Protocol'**
  String get profileActiveProtocolTitle;

  /// No description provided for @profileActiveStatus.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get profileActiveStatus;

  /// No description provided for @profileChemoProtocolLabel.
  ///
  /// In en, this message translates to:
  /// **'Chemotherapy Protocol'**
  String get profileChemoProtocolLabel;

  /// No description provided for @profileCycleTimelineLabel.
  ///
  /// In en, this message translates to:
  /// **'Cycle Timeline'**
  String get profileCycleTimelineLabel;

  /// No description provided for @profileMonitoringStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Monitoring Status'**
  String get profileMonitoringStatusLabel;

  /// No description provided for @profileClinicalRegimenLabel.
  ///
  /// In en, this message translates to:
  /// **'Clinical Regimen'**
  String get profileClinicalRegimenLabel;

  /// No description provided for @profileProtocol.
  ///
  /// In en, this message translates to:
  /// **'AC Chemotherapy Protocol'**
  String get profileProtocol;

  /// No description provided for @profileCycleTimeline.
  ///
  /// In en, this message translates to:
  /// **'Cycle 3 • Day 5 of 21'**
  String get profileCycleTimeline;

  /// No description provided for @profileMonitoringStatus.
  ///
  /// In en, this message translates to:
  /// **'High Monitoring Phase (Nadir Window)'**
  String get profileMonitoringStatus;

  /// No description provided for @profileRegimen.
  ///
  /// In en, this message translates to:
  /// **'Doxorubicin + Cyclophosphamide (IV infusion every 21 days)'**
  String get profileRegimen;

  /// No description provided for @profileClinicalDossierTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinical Dossier'**
  String get profileClinicalDossierTitle;

  /// No description provided for @profileReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read-Only'**
  String get profileReadOnly;

  /// No description provided for @profileFullLegalName.
  ///
  /// In en, this message translates to:
  /// **'Full Legal Name'**
  String get profileFullLegalName;

  /// No description provided for @profileAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get profileAge;

  /// No description provided for @profileAgeValue.
  ///
  /// In en, this message translates to:
  /// **'58 Years Old'**
  String get profileAgeValue;

  /// No description provided for @profileMrn.
  ///
  /// In en, this message translates to:
  /// **'Medical Record No. (MRN)'**
  String get profileMrn;

  /// No description provided for @profileMrnValue.
  ///
  /// In en, this message translates to:
  /// **'BHY-904218-ONC'**
  String get profileMrnValue;

  /// No description provided for @profileAssignedOncologist.
  ///
  /// In en, this message translates to:
  /// **'Assigned Oncologist'**
  String get profileAssignedOncologist;

  /// No description provided for @profileOncologistValue.
  ///
  /// In en, this message translates to:
  /// **'Dr. Khalid Al-Mansoor (Consultant)'**
  String get profileOncologistValue;

  /// No description provided for @profileCareCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Care Coordinator'**
  String get profileCareCoordinator;

  /// No description provided for @profileCoordinatorValue.
  ///
  /// In en, this message translates to:
  /// **'SN Sarah N. (Oncology Nurse)'**
  String get profileCoordinatorValue;

  /// No description provided for @profileDossierFooterNote.
  ///
  /// In en, this message translates to:
  /// **'Personal and medical information is managed exclusively by your oncology hospital care team. Contact your clinic coordinator for administrative updates.'**
  String get profileDossierFooterNote;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsCareJourneyStatus.
  ///
  /// In en, this message translates to:
  /// **'Care Journey active • Bahya'**
  String get settingsCareJourneyStatus;

  /// No description provided for @settingsSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get settingsSynced;

  /// No description provided for @settingsPatientName.
  ///
  /// In en, this message translates to:
  /// **'Fatima Al-Otaibi'**
  String get settingsPatientName;

  /// No description provided for @settingsPatientId.
  ///
  /// In en, this message translates to:
  /// **'RQ-992014'**
  String get settingsPatientId;

  /// No description provided for @settingsPatientLabel.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get settingsPatientLabel;

  /// No description provided for @settingsClinicName.
  ///
  /// In en, this message translates to:
  /// **'Bahiya Hospital Oncology Patient'**
  String get settingsClinicName;

  /// No description provided for @settingsAssignedCareTeam.
  ///
  /// In en, this message translates to:
  /// **'ASSIGNED CARE TEAM'**
  String get settingsAssignedCareTeam;

  /// No description provided for @settingsCareTeamDoctor.
  ///
  /// In en, this message translates to:
  /// **'Dr. Omar Al-Khatib'**
  String get settingsCareTeamDoctor;

  /// No description provided for @settingsCareTeamCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Tariq Mansoor (Caregiver)'**
  String get settingsCareTeamCaregiver;

  /// No description provided for @settingsSecurityNote.
  ///
  /// In en, this message translates to:
  /// **'Account credentials and medical IDs are managed securely by your oncology clinic to safeguard treatment records.'**
  String get settingsSecurityNote;

  /// No description provided for @settingsPreferences.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get settingsPreferences;

  /// No description provided for @settingsAppLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get settingsAppLanguage;

  /// No description provided for @settingsAppLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Supports English and Arabic (العربية)'**
  String get settingsAppLanguageSubtitle;

  /// No description provided for @settingsAppLanguageCurrent.
  ///
  /// In en, this message translates to:
  /// **'English (US)'**
  String get settingsAppLanguageCurrent;

  /// No description provided for @settingsCheckinAlerts.
  ///
  /// In en, this message translates to:
  /// **'Check-in & Medication Alerts'**
  String get settingsCheckinAlerts;

  /// No description provided for @settingsCheckinAlertsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder at 09:00 AM & 08:00 PM'**
  String get settingsCheckinAlertsSubtitle;

  /// No description provided for @settingsHighContrast.
  ///
  /// In en, this message translates to:
  /// **'High-Contrast & Large Text'**
  String get settingsHighContrast;

  /// No description provided for @settingsHighContrastSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optimized readability for fatigue relief'**
  String get settingsHighContrastSubtitle;

  /// No description provided for @settingsSupportInfo.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT & INFO'**
  String get settingsSupportInfo;

  /// No description provided for @settingsHelpGuide.
  ///
  /// In en, this message translates to:
  /// **'Help & Oncology Care Guide'**
  String get settingsHelpGuide;

  /// No description provided for @settingsHelpGuideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'FAQs, triage steps & clinic helpline'**
  String get settingsHelpGuideSubtitle;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Medical Data Security'**
  String get settingsPrivacy;

  /// No description provided for @settingsPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'HIPAA & MoH Compliant'**
  String get settingsPrivacySubtitle;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About RAQEEB'**
  String get settingsAbout;

  /// No description provided for @settingsAboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'v2.4.1 • Bahya'**
  String get settingsAboutSubtitle;

  /// No description provided for @settingsLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get settingsLogOut;

  /// No description provided for @settingsLogOutFootnote.
  ///
  /// In en, this message translates to:
  /// **'Logging out requires your Patient ID to sign back in.'**
  String get settingsLogOutFootnote;

  /// No description provided for @langSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Language / اختر اللغة'**
  String get langSheetTitle;

  /// No description provided for @langSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language for the interface and audio guidance.'**
  String get langSheetSubtitle;

  /// No description provided for @langEnglishName.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglishName;

  /// No description provided for @langEnglishTag.
  ///
  /// In en, this message translates to:
  /// **'US'**
  String get langEnglishTag;

  /// No description provided for @langEnglishActivePill.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get langEnglishActivePill;

  /// No description provided for @langEnglishDetail.
  ///
  /// In en, this message translates to:
  /// **'Left-to-right (LTR) layout • Standard clinical terminology'**
  String get langEnglishDetail;

  /// No description provided for @langEnglishVoice.
  ///
  /// In en, this message translates to:
  /// **'English Voice Assistant Enabled'**
  String get langEnglishVoice;

  /// No description provided for @langArabicName.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get langArabicName;

  /// No description provided for @langArabicTag.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get langArabicTag;

  /// No description provided for @langArabicRtlPill.
  ///
  /// In en, this message translates to:
  /// **'متوفر بالكامل (Full RTL)'**
  String get langArabicRtlPill;

  /// No description provided for @langArabicDetail.
  ///
  /// In en, this message translates to:
  /// **'تخطيط من اليمين إلى اليسار (RTL) • المصطلحات الطبية المعتمدة'**
  String get langArabicDetail;

  /// No description provided for @langArabicVoice.
  ///
  /// In en, this message translates to:
  /// **'المساعد الصوتي بالعربية الفصحى متوفر'**
  String get langArabicVoice;

  /// No description provided for @langInfoBanner.
  ///
  /// In en, this message translates to:
  /// **'Switching language adapts text alignment, symptom voice assistance, and oncology CTCAE question guidelines seamlessly without losing ongoing check-in data.'**
  String get langInfoBanner;

  /// No description provided for @langApply.
  ///
  /// In en, this message translates to:
  /// **'Apply Language • تطبيق'**
  String get langApply;

  /// No description provided for @langCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel • إلغاء'**
  String get langCancel;

  /// No description provided for @logoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Out of RAQEEB?'**
  String get logoutTitle;

  /// No description provided for @logoutBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out? You will no longer receive '**
  String get logoutBody;

  /// No description provided for @logoutHighlight.
  ///
  /// In en, this message translates to:
  /// **'real-time medication alarms'**
  String get logoutHighlight;

  /// No description provided for @logoutBodySuffix.
  ///
  /// In en, this message translates to:
  /// **' or critical oncology alerts until you sign back in.'**
  String get logoutBodySuffix;

  /// No description provided for @logoutPatientAccountPill.
  ///
  /// In en, this message translates to:
  /// **'Patient Account'**
  String get logoutPatientAccountPill;

  /// No description provided for @logoutSyncNote.
  ///
  /// In en, this message translates to:
  /// **'Your saved check-ins and symptom logs remain safely synchronized with your hospital.'**
  String get logoutSyncNote;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, Log Out'**
  String get logoutConfirm;

  /// No description provided for @logoutCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel & Stay Logged In'**
  String get logoutCancel;

  /// No description provided for @logoutUrgentLink.
  ///
  /// In en, this message translates to:
  /// **'Urgent Medical Questions? Call MOH 937'**
  String get logoutUrgentLink;

  /// No description provided for @sosConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'SOS Confirmation'**
  String get sosConfirmationTitle;

  /// No description provided for @sosConfirmationHeader.
  ///
  /// In en, this message translates to:
  /// **'Emergency SOS Confirmation'**
  String get sosConfirmationHeader;

  /// No description provided for @sosConfirmationQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do you need urgent clinical emergency\nassistance right now?'**
  String get sosConfirmationQuestion;

  /// No description provided for @sosOfflineBanner.
  ///
  /// In en, this message translates to:
  /// **'No internet - an SMS will be sent to your caregiver'**
  String get sosOfflineBanner;

  /// No description provided for @sosPressingSendWill.
  ///
  /// In en, this message translates to:
  /// **'Pressing SEND SOS will instantly:'**
  String get sosPressingSendWill;

  /// No description provided for @sosStep1.
  ///
  /// In en, this message translates to:
  /// **'Log your SOS with the current time.'**
  String get sosStep1;

  /// No description provided for @sosStep2Part1.
  ///
  /// In en, this message translates to:
  /// **'Alert your primary oncologist '**
  String get sosStep2Part1;

  /// No description provided for @sosStep2Doctor.
  ///
  /// In en, this message translates to:
  /// **'Dr. Khalid'**
  String get sosStep2Doctor;

  /// No description provided for @sosStep2Part2.
  ///
  /// In en, this message translates to:
  /// **' and on-call nurse '**
  String get sosStep2Part2;

  /// No description provided for @sosStep2Nurse.
  ///
  /// In en, this message translates to:
  /// **'Sarah N.'**
  String get sosStep2Nurse;

  /// No description provided for @sosStep3Part1.
  ///
  /// In en, this message translates to:
  /// **'Send an emergency SMS & push dispatch to registered caregiver '**
  String get sosStep3Part1;

  /// No description provided for @sosStep3Caregiver.
  ///
  /// In en, this message translates to:
  /// **'Fatima Al-Otaibi.'**
  String get sosStep3Caregiver;

  /// No description provided for @sosSendEmergencyNow.
  ///
  /// In en, this message translates to:
  /// **'SEND EMERGENCY SOS NOW'**
  String get sosSendEmergencyNow;

  /// No description provided for @sosCancelImSafe.
  ///
  /// In en, this message translates to:
  /// **'Cancel — I\'m Safe'**
  String get sosCancelImSafe;

  /// No description provided for @sosCallHospital.
  ///
  /// In en, this message translates to:
  /// **'Call Hospital'**
  String get sosCallHospital;

  /// No description provided for @sosSentAt.
  ///
  /// In en, this message translates to:
  /// **'Sent at {sentAt}'**
  String sosSentAt(String sentAt);

  /// No description provided for @sosSentTitle.
  ///
  /// In en, this message translates to:
  /// **'SOS Sent'**
  String get sosSentTitle;

  /// No description provided for @sosSentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your care team has been notified. Stay calm and\nseated while help is routed.'**
  String get sosSentSubtitle;

  /// No description provided for @sosDispatchPriority.
  ///
  /// In en, this message translates to:
  /// **'Dispatch Priority: Level 1'**
  String get sosDispatchPriority;

  /// No description provided for @sosDispatchActive.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get sosDispatchActive;

  /// No description provided for @sosRapidResponseTitle.
  ///
  /// In en, this message translates to:
  /// **'Oncology Rapid Response'**
  String get sosRapidResponseTitle;

  /// No description provided for @sosRapidResponseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On-call Nurse Sarah N. dispatched'**
  String get sosRapidResponseSubtitle;

  /// No description provided for @sosRapidResponseStatus.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged • In Transit (4–6 min)'**
  String get sosRapidResponseStatus;

  /// No description provided for @sosCaregiverAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Caregiver Alert Sent'**
  String get sosCaregiverAlertTitle;

  /// No description provided for @sosCaregiverAlertSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Omar Al-Fassi notified with live GPS pin'**
  String get sosCaregiverAlertSubtitle;

  /// No description provided for @sosCaregiverAlertDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivered via automated priority SMS'**
  String get sosCaregiverAlertDelivery;

  /// No description provided for @sosSharedLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared Location'**
  String get sosSharedLocationTitle;

  /// No description provided for @sosSharedLocationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Home • Room 204 (Accurate to 3m)'**
  String get sosSharedLocationSubtitle;

  /// No description provided for @sosCaregiverName.
  ///
  /// In en, this message translates to:
  /// **'Omar Al-Fassi'**
  String get sosCaregiverName;

  /// No description provided for @sosCaregiverStatus.
  ///
  /// In en, this message translates to:
  /// **'Phone ringing in background'**
  String get sosCaregiverStatus;

  /// No description provided for @sosCallHospitalLineNow.
  ///
  /// In en, this message translates to:
  /// **'Call Hospital Line Now'**
  String get sosCallHospitalLineNow;

  /// No description provided for @sosBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get sosBackToHome;

  /// No description provided for @analysisBrand.
  ///
  /// In en, this message translates to:
  /// **'RAQEEB CARE'**
  String get analysisBrand;

  /// No description provided for @analysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Check In Analysis'**
  String get analysisTitle;

  /// No description provided for @analysisHeadline.
  ///
  /// In en, this message translates to:
  /// **'Analyzing Your Check-in'**
  String get analysisHeadline;

  /// No description provided for @analysisSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'re reviewing your symptoms and responses to prepare your health assessment. This may take a few moments.'**
  String get analysisSubtitle;

  /// No description provided for @analysisStepSubmittedTitle.
  ///
  /// In en, this message translates to:
  /// **'Check-in Submitted'**
  String get analysisStepSubmittedTitle;

  /// No description provided for @analysisStepSubmittedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Symptoms and answers safely recorded'**
  String get analysisStepSubmittedSubtitle;

  /// No description provided for @analysisStepAnalyzingTitle.
  ///
  /// In en, this message translates to:
  /// **'Analyzing Reported Symptoms'**
  String get analysisStepAnalyzingTitle;

  /// No description provided for @analysisStepAnalyzingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cross-referencing reported severity guidelines'**
  String get analysisStepAnalyzingSubtitle;

  /// No description provided for @analysisStepPreparingTitle.
  ///
  /// In en, this message translates to:
  /// **'Preparing Your Assessment'**
  String get analysisStepPreparingTitle;

  /// No description provided for @analysisStepPreparingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Synthesizing recommendations for your care team'**
  String get analysisStepPreparingSubtitle;

  /// No description provided for @analysisStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get analysisStatusCompleted;

  /// No description provided for @analysisStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get analysisStatusInProgress;

  /// No description provided for @analysisStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get analysisStatusUpcoming;

  /// No description provided for @analysisSecureNote.
  ///
  /// In en, this message translates to:
  /// **'Encrypted & synchronized with Bahiya Hospital Oncology Care Registry'**
  String get analysisSecureNote;

  /// No description provided for @analysisPleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait while we process your information.'**
  String get analysisPleaseWait;

  /// No description provided for @notAssigned.
  ///
  /// In en, this message translates to:
  /// **'Not assigned'**
  String get notAssigned;

  /// No description provided for @retryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryButton;

  /// No description provided for @profileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile. Check your connection and try again.'**
  String get profileLoadError;

  /// No description provided for @profileAgeYears.
  ///
  /// In en, this message translates to:
  /// **'{age} Years Old'**
  String profileAgeYears(int age);

  /// No description provided for @profilePatientIdBadge.
  ///
  /// In en, this message translates to:
  /// **'Patient ID #{patientId} • {status}'**
  String profilePatientIdBadge(String patientId, String status);

  /// No description provided for @profileEnrollmentActive.
  ///
  /// In en, this message translates to:
  /// **'Active Clinical Enrollment'**
  String get profileEnrollmentActive;

  /// No description provided for @profileEnrollmentInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive Profile'**
  String get profileEnrollmentInactive;

  /// No description provided for @profileCycleTimelineValue.
  ///
  /// In en, this message translates to:
  /// **'Cycle {cycle} of {total} • Day {day}'**
  String profileCycleTimelineValue(int cycle, int total, int day);

  /// No description provided for @profileNoPatientLinked.
  ///
  /// In en, this message translates to:
  /// **'No patient profile is linked to this account yet. Please contact your hospital.'**
  String get profileNoPatientLinked;

  /// No description provided for @checkinSymptomsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the symptoms. Check your connection and try again.'**
  String get checkinSymptomsLoadError;

  /// No description provided for @checkinQuestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Symptom Details'**
  String get checkinQuestionsTitle;

  /// No description provided for @checkinQuestionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Answer every question for each symptom you selected.'**
  String get checkinQuestionsSubtitle;

  /// No description provided for @checkinSymptomOf.
  ///
  /// In en, this message translates to:
  /// **'Symptom {current} of {total}'**
  String checkinSymptomOf(int current, int total);

  /// No description provided for @checkinNextSymptom.
  ///
  /// In en, this message translates to:
  /// **'Next Symptom'**
  String get checkinNextSymptom;

  /// No description provided for @checkinPreviousSymptom.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get checkinPreviousSymptom;

  /// No description provided for @checkinSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send Check-in'**
  String get checkinSendButton;

  /// No description provided for @checkinAnswerAllHint.
  ///
  /// In en, this message translates to:
  /// **'Answer all questions to continue'**
  String get checkinAnswerAllHint;

  /// No description provided for @checkinAnsweredCount.
  ///
  /// In en, this message translates to:
  /// **'{answered} of {total} answered'**
  String checkinAnsweredCount(int answered, int total);

  /// No description provided for @checkinNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a number ({min} – {max})'**
  String checkinNumberHint(int min, int max);

  /// No description provided for @checkinNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number between {min} and {max}'**
  String checkinNumberInvalid(int min, int max);

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Check-in Result'**
  String get resultTitle;

  /// No description provided for @resultThanksTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you, your check-in was sent'**
  String get resultThanksTitle;

  /// No description provided for @resultThanksBody.
  ///
  /// In en, this message translates to:
  /// **'Your care team can see your answers. Keep following your treatment plan.'**
  String get resultThanksBody;

  /// No description provided for @resultHighTitle.
  ///
  /// In en, this message translates to:
  /// **'Your care team has been informed'**
  String get resultHighTitle;

  /// No description provided for @resultHighBody.
  ///
  /// In en, this message translates to:
  /// **'Some of your symptoms need attention. Your care team will review them soon.'**
  String get resultHighBody;

  /// No description provided for @resultUrgentTitle.
  ///
  /// In en, this message translates to:
  /// **'Please contact your care team now'**
  String get resultUrgentTitle;

  /// No description provided for @resultUrgentBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers show a warning sign and your care team has been alerted. If you feel very unwell, use SOS or go to the emergency department.'**
  String get resultUrgentBody;

  /// No description provided for @resultFeelFineTitle.
  ///
  /// In en, this message translates to:
  /// **'Great, no symptoms today'**
  String get resultFeelFineTitle;

  /// No description provided for @resultFeelFineBody.
  ///
  /// In en, this message translates to:
  /// **'Thank you for checking in. Keep resting and stay hydrated.'**
  String get resultFeelFineBody;

  /// No description provided for @resultSendError.
  ///
  /// In en, this message translates to:
  /// **'Could not send your check-in.'**
  String get resultSendError;

  /// No description provided for @resultSymptomsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your symptoms'**
  String get resultSymptomsTitle;

  /// No description provided for @resultGradeLabel.
  ///
  /// In en, this message translates to:
  /// **'Grade {grade}'**
  String resultGradeLabel(int grade);

  /// No description provided for @resultUseSos.
  ///
  /// In en, this message translates to:
  /// **'Use SOS'**
  String get resultUseSos;

  /// No description provided for @resultBackHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get resultBackHome;

  /// No description provided for @riskLevelNone.
  ///
  /// In en, this message translates to:
  /// **'No grade'**
  String get riskLevelNone;

  /// No description provided for @riskLevelLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get riskLevelLow;

  /// No description provided for @riskLevelModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get riskLevelModerate;

  /// No description provided for @riskLevelHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get riskLevelHigh;

  /// No description provided for @riskLevelUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get riskLevelUrgent;

  /// No description provided for @profileAssignedNurse.
  ///
  /// In en, this message translates to:
  /// **'Assigned Nurse'**
  String get profileAssignedNurse;

  /// No description provided for @profileAssignedDoctor.
  ///
  /// In en, this message translates to:
  /// **'Assigned Doctor'**
  String get profileAssignedDoctor;

  /// No description provided for @checkinCancelReturnHome.
  ///
  /// In en, this message translates to:
  /// **'Cancel & Return to Home'**
  String get checkinCancelReturnHome;

  /// No description provided for @checkinContinueToQuestions.
  ///
  /// In en, this message translates to:
  /// **'Continue to Follow-up Questions (Step 2)'**
  String get checkinContinueToQuestions;

  /// No description provided for @cgFeelingTitle.
  ///
  /// In en, this message translates to:
  /// **'How is {name} feeling?'**
  String cgFeelingTitle(String name);

  /// No description provided for @cgFeelingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select any symptoms {name} has experienced since the last dose or check-in.'**
  String cgFeelingSubtitle(String name);

  /// No description provided for @cgFeelsFineTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} feels fine'**
  String cgFeelsFineTitle(String name);

  /// No description provided for @cgSymptomsSelectedFor.
  ///
  /// In en, this message translates to:
  /// **'{count} selected for {name}'**
  String cgSymptomsSelectedFor(int count, String name);

  /// No description provided for @severityDetailsFollow.
  ///
  /// In en, this message translates to:
  /// **'Severity details will follow'**
  String get severityDetailsFollow;

  /// No description provided for @questionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Follow-up Questions'**
  String get questionsTitle;

  /// No description provided for @questionsSymptomTracked.
  ///
  /// In en, this message translates to:
  /// **'SYMPTOM {current} OF {total} TRACKED'**
  String questionsSymptomTracked(int current, int total);

  /// No description provided for @questionChip.
  ///
  /// In en, this message translates to:
  /// **'Q{current} OF {total}'**
  String questionChip(int current, int total);

  /// No description provided for @questionsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get questionsContinue;

  /// No description provided for @questionsContinueToReview.
  ///
  /// In en, this message translates to:
  /// **'Continue to Final Review'**
  String get questionsContinueToReview;

  /// No description provided for @questionsPreviousStep.
  ///
  /// In en, this message translates to:
  /// **'Previous Step'**
  String get questionsPreviousStep;

  /// No description provided for @questionsTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Care Companion Tip'**
  String get questionsTipTitle;

  /// No description provided for @questionsTipBody.
  ///
  /// In en, this message translates to:
  /// **'Answer based on how you have felt since your last check-in. There are no wrong answers.'**
  String get questionsTipBody;

  /// No description provided for @cgTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Care Team Note'**
  String get cgTipTitle;

  /// No description provided for @cgTipBody.
  ///
  /// In en, this message translates to:
  /// **'Answer based on what {name} told you or what you observed today.'**
  String cgTipBody(String name);

  /// No description provided for @cgOnBehalfTitle.
  ///
  /// In en, this message translates to:
  /// **'Reporting on behalf of {name}'**
  String cgOnBehalfTitle(String name);

  /// No description provided for @cgOnBehalfSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You are entering the patient\'s clinical log'**
  String get cgOnBehalfSubtitle;

  /// No description provided for @reviewStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Final Review'**
  String get reviewStepTitle;

  /// No description provided for @reviewHeadline.
  ///
  /// In en, this message translates to:
  /// **'Review Today\'s Check-in'**
  String get reviewHeadline;

  /// No description provided for @reviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please check your symptoms and answers before submitting to your oncology care team.'**
  String get reviewSubtitle;

  /// No description provided for @cgReviewHeadline.
  ///
  /// In en, this message translates to:
  /// **'Review {name}\'s Check-in'**
  String cgReviewHeadline(String name);

  /// No description provided for @cgReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please verify {name}\'s reported symptoms and answers before submitting to the care team.'**
  String cgReviewSubtitle(String name);

  /// No description provided for @reviewAfterSubmitTitle.
  ///
  /// In en, this message translates to:
  /// **'After you submit'**
  String get reviewAfterSubmitTitle;

  /// No description provided for @reviewAfterSubmitBody.
  ///
  /// In en, this message translates to:
  /// **'Your check-in will be evaluated under CTCAE rules and routed to {team}.'**
  String reviewAfterSubmitBody(String team);

  /// No description provided for @reviewCareTeamFallback.
  ///
  /// In en, this message translates to:
  /// **'your care team'**
  String get reviewCareTeamFallback;

  /// No description provided for @reviewAnd.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get reviewAnd;

  /// No description provided for @reviewSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Check-in Summary'**
  String get reviewSummaryTitle;

  /// No description provided for @reviewSummarySymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get reviewSummarySymptoms;

  /// No description provided for @reviewSummaryAnswers.
  ///
  /// In en, this message translates to:
  /// **'Answers'**
  String get reviewSummaryAnswers;

  /// No description provided for @reviewSummaryMood.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get reviewSummaryMood;

  /// No description provided for @reviewSummaryTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get reviewSummaryTime;

  /// No description provided for @reviewSummaryNoMood.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get reviewSummaryNoMood;

  /// No description provided for @reviewReportedSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Reported Symptoms'**
  String get reviewReportedSymptoms;

  /// No description provided for @reviewEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get reviewEdit;

  /// No description provided for @reviewTreatmentContext.
  ///
  /// In en, this message translates to:
  /// **'Treatment Context'**
  String get reviewTreatmentContext;

  /// No description provided for @reviewSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit Daily Check-in'**
  String get reviewSubmit;

  /// No description provided for @cgReviewSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit Check-in for {name}'**
  String cgReviewSubmit(String name);

  /// No description provided for @reviewSending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get reviewSending;

  /// No description provided for @reviewBackToQuestions.
  ///
  /// In en, this message translates to:
  /// **'Back to Follow-up Questions'**
  String get reviewBackToQuestions;

  /// No description provided for @cgReportingFor.
  ///
  /// In en, this message translates to:
  /// **'Reporting for {name}'**
  String cgReportingFor(String name);

  /// No description provided for @cgReportingForSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You are entering the patient\'s information.'**
  String get cgReportingForSubtitle;

  /// No description provided for @cgCaregiverLabel.
  ///
  /// In en, this message translates to:
  /// **'Caregiver: {name}'**
  String cgCaregiverLabel(String name);

  /// No description provided for @cgAuthorized.
  ///
  /// In en, this message translates to:
  /// **'Authorized'**
  String get cgAuthorized;

  /// No description provided for @activePatient.
  ///
  /// In en, this message translates to:
  /// **'Active Patient'**
  String get activePatient;

  /// No description provided for @patientMrnShort.
  ///
  /// In en, this message translates to:
  /// **'MRN #{mrn}'**
  String patientMrnShort(String mrn);

  /// No description provided for @patientAgeShort.
  ///
  /// In en, this message translates to:
  /// **'Age {age}'**
  String patientAgeShort(int age);

  /// No description provided for @careTeamRoutingTitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic Care Team Routing'**
  String get careTeamRoutingTitle;

  /// No description provided for @liveChip.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get liveChip;

  /// No description provided for @cgConsent.
  ///
  /// In en, this message translates to:
  /// **'By submitting, I confirm that I am authorized to report health details on behalf of {name} and the entries represent the patient\'s condition today.'**
  String cgConsent(String name);

  /// No description provided for @cgConsentRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm the authorization first.'**
  String get cgConsentRequired;

  /// No description provided for @statusGreen.
  ///
  /// In en, this message translates to:
  /// **'GREEN • STABLE'**
  String get statusGreen;

  /// No description provided for @statusYellow.
  ///
  /// In en, this message translates to:
  /// **'YELLOW • NEEDS ATTENTION'**
  String get statusYellow;

  /// No description provided for @statusOrange.
  ///
  /// In en, this message translates to:
  /// **'ORANGE • HIGHER RISK'**
  String get statusOrange;

  /// No description provided for @statusRed.
  ///
  /// In en, this message translates to:
  /// **'RED • CRITICAL'**
  String get statusRed;

  /// No description provided for @statusMissing.
  ///
  /// In en, this message translates to:
  /// **'MISSING CHECK-IN'**
  String get statusMissing;

  /// No description provided for @statusShortStable.
  ///
  /// In en, this message translates to:
  /// **'STABLE'**
  String get statusShortStable;

  /// No description provided for @statusShortAttention.
  ///
  /// In en, this message translates to:
  /// **'NEEDS ATTENTION'**
  String get statusShortAttention;

  /// No description provided for @statusShortHigh.
  ///
  /// In en, this message translates to:
  /// **'HIGH RISK'**
  String get statusShortHigh;

  /// No description provided for @statusShortCritical.
  ///
  /// In en, this message translates to:
  /// **'CRITICAL'**
  String get statusShortCritical;

  /// No description provided for @resultCheckinComplete.
  ///
  /// In en, this message translates to:
  /// **'Check-in Complete'**
  String get resultCheckinComplete;

  /// No description provided for @resultHeaderHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get resultHeaderHome;

  /// No description provided for @resultHeaderEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency Result'**
  String get resultHeaderEmergency;

  /// No description provided for @resultGreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Symptoms Look Stable & On Track'**
  String get resultGreenTitle;

  /// No description provided for @resultGreenBody.
  ///
  /// In en, this message translates to:
  /// **'Great job checking in today. Your answers show no concerning pattern. Keep up your routine and stay well hydrated.'**
  String get resultGreenBody;

  /// No description provided for @resultYellowTitle.
  ///
  /// In en, this message translates to:
  /// **'Mild Symptoms Reported — Self-Care Recommended'**
  String get resultYellowTitle;

  /// No description provided for @resultYellowBody.
  ///
  /// In en, this message translates to:
  /// **'Your symptoms are mild. No escalation is needed now. Follow the self-care steps below and keep monitoring how you feel.'**
  String get resultYellowBody;

  /// No description provided for @resultOrangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Higher-Risk Symptoms Detected'**
  String get resultOrangeTitle;

  /// No description provided for @resultOrangeBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers show a higher-risk symptom pattern under CTCAE rules. Your care team has been alerted automatically.'**
  String get resultOrangeBody;

  /// No description provided for @resultRedTitle.
  ///
  /// In en, this message translates to:
  /// **'Immediate Attention Required'**
  String get resultRedTitle;

  /// No description provided for @resultRedBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers include a warning sign. Go to the nearest emergency department or call an ambulance now. Your care team has been alerted.'**
  String get resultRedBody;

  /// No description provided for @resultCtcaeFooter.
  ///
  /// In en, this message translates to:
  /// **'CTCAE rule-based decision support • Not a medical diagnosis.'**
  String get resultCtcaeFooter;

  /// No description provided for @resultSymptomCluster.
  ///
  /// In en, this message translates to:
  /// **'SYMPTOM {n}'**
  String resultSymptomCluster(int n);

  /// No description provided for @resultCareTeamTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Care Team'**
  String get resultCareTeamTitle;

  /// No description provided for @resultAlertSent.
  ///
  /// In en, this message translates to:
  /// **'Alert sent to your care team'**
  String get resultAlertSent;

  /// No description provided for @resultAlertSeen.
  ///
  /// In en, this message translates to:
  /// **'Your care team has reviewed it'**
  String get resultAlertSeen;

  /// No description provided for @resultLoggedRecord.
  ///
  /// In en, this message translates to:
  /// **'Logged in the care record — reviewed during regular clinic follow-up.'**
  String get resultLoggedRecord;

  /// No description provided for @resultNextCheckinTitle.
  ///
  /// In en, this message translates to:
  /// **'Next Scheduled Check-in'**
  String get resultNextCheckinTitle;

  /// No description provided for @planTitleGreen.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Wellness Plan'**
  String get planTitleGreen;

  /// No description provided for @planTitleYellow.
  ///
  /// In en, this message translates to:
  /// **'Recommended Self-Care Steps'**
  String get planTitleYellow;

  /// No description provided for @planTitleOrange.
  ///
  /// In en, this message translates to:
  /// **'Immediate Care Plan'**
  String get planTitleOrange;

  /// No description provided for @planTitleRed.
  ///
  /// In en, this message translates to:
  /// **'Emergency Steps'**
  String get planTitleRed;

  /// No description provided for @stepsCount.
  ///
  /// In en, this message translates to:
  /// **'{n} Steps'**
  String stepsCount(int n);

  /// No description provided for @planG1T.
  ///
  /// In en, this message translates to:
  /// **'Daily Hydration Target'**
  String get planG1T;

  /// No description provided for @planG1B.
  ///
  /// In en, this message translates to:
  /// **'Drink at least 2 liters of water or fluids throughout the day.'**
  String get planG1B;

  /// No description provided for @planG2T.
  ///
  /// In en, this message translates to:
  /// **'Timely Medication'**
  String get planG2T;

  /// No description provided for @planG2B.
  ///
  /// In en, this message translates to:
  /// **'Continue the prescribed medicines on schedule.'**
  String get planG2B;

  /// No description provided for @planG3T.
  ///
  /// In en, this message translates to:
  /// **'Gentle Movement & Rest'**
  String get planG3T;

  /// No description provided for @planG3B.
  ///
  /// In en, this message translates to:
  /// **'Take short light walks and rest when the body needs it.'**
  String get planG3B;

  /// No description provided for @planY1T.
  ///
  /// In en, this message translates to:
  /// **'Hydration & Small Meals'**
  String get planY1T;

  /// No description provided for @planY1B.
  ///
  /// In en, this message translates to:
  /// **'Sip small amounts of water or clear broth; eat bland, light snacks.'**
  String get planY1B;

  /// No description provided for @planY2T.
  ///
  /// In en, this message translates to:
  /// **'Adequate Rest'**
  String get planY2T;

  /// No description provided for @planY2B.
  ///
  /// In en, this message translates to:
  /// **'Schedule 20–30 minute rest breaks between daily activities.'**
  String get planY2B;

  /// No description provided for @planY3T.
  ///
  /// In en, this message translates to:
  /// **'Track Symptoms'**
  String get planY3T;

  /// No description provided for @planY3B.
  ///
  /// In en, this message translates to:
  /// **'Send a new check-in if anything changes or gets worse.'**
  String get planY3B;

  /// No description provided for @planO1T.
  ///
  /// In en, this message translates to:
  /// **'Contact the Care Team'**
  String get planO1T;

  /// No description provided for @planO1B.
  ///
  /// In en, this message translates to:
  /// **'Your care team has been alerted. Expect a call and keep your phone close.'**
  String get planO1B;

  /// No description provided for @planO2T.
  ///
  /// In en, this message translates to:
  /// **'Follow Your Prescriptions'**
  String get planO2T;

  /// No description provided for @planO2B.
  ///
  /// In en, this message translates to:
  /// **'Take only the medicines prescribed by your doctor for these symptoms.'**
  String get planO2B;

  /// No description provided for @planO3T.
  ///
  /// In en, this message translates to:
  /// **'Keep Monitoring'**
  String get planO3T;

  /// No description provided for @planO3B.
  ///
  /// In en, this message translates to:
  /// **'If symptoms get worse, send a new check-in or use SOS.'**
  String get planO3B;

  /// No description provided for @planR1T.
  ///
  /// In en, this message translates to:
  /// **'Go to Emergency Now'**
  String get planR1T;

  /// No description provided for @planR1B.
  ///
  /// In en, this message translates to:
  /// **'Go to the nearest emergency department or call an ambulance. Do not wait.'**
  String get planR1B;

  /// No description provided for @planR2T.
  ///
  /// In en, this message translates to:
  /// **'Bring Your Treatment Details'**
  String get planR2T;

  /// No description provided for @planR2B.
  ///
  /// In en, this message translates to:
  /// **'Take your medication list and tell the staff you are on chemotherapy.'**
  String get planR2B;

  /// No description provided for @planR3T.
  ///
  /// In en, this message translates to:
  /// **'Keep Your Phone On'**
  String get planR3T;

  /// No description provided for @planR3B.
  ///
  /// In en, this message translates to:
  /// **'Your care team has been alerted and may call you.'**
  String get planR3B;

  /// No description provided for @callCareTeam.
  ///
  /// In en, this message translates to:
  /// **'Call Care Team'**
  String get callCareTeam;

  /// No description provided for @callEmergency.
  ///
  /// In en, this message translates to:
  /// **'Call Emergency ({number})'**
  String callEmergency(String number);

  /// No description provided for @safetyNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety Note'**
  String get safetyNoteTitle;

  /// No description provided for @safetyNoteBody.
  ///
  /// In en, this message translates to:
  /// **'If symptoms get worse unexpectedly, call your care team or use SOS at any time.'**
  String get safetyNoteBody;

  /// No description provided for @cgBrand.
  ///
  /// In en, this message translates to:
  /// **'RAQEEB CARE'**
  String get cgBrand;

  /// No description provided for @cgTitleGreen.
  ///
  /// In en, this message translates to:
  /// **'No concerning condition'**
  String get cgTitleGreen;

  /// No description provided for @cgTitleYellow.
  ///
  /// In en, this message translates to:
  /// **'Mild Symptoms Reported'**
  String get cgTitleYellow;

  /// No description provided for @cgTitleOrange.
  ///
  /// In en, this message translates to:
  /// **'Elevated Risk Detected'**
  String get cgTitleOrange;

  /// No description provided for @cgTitleRed.
  ///
  /// In en, this message translates to:
  /// **'Critical condition identified'**
  String get cgTitleRed;

  /// No description provided for @cgTitleMissing.
  ///
  /// In en, this message translates to:
  /// **'Today\'s check-in is missing'**
  String get cgTitleMissing;

  /// No description provided for @cgMissingBody.
  ///
  /// In en, this message translates to:
  /// **'{name} has not sent a check-in today.'**
  String cgMissingBody(String name);

  /// No description provided for @cgLastCheckin.
  ///
  /// In en, this message translates to:
  /// **'Last check-in: {time}'**
  String cgLastCheckin(String time);

  /// No description provided for @cgNoCheckinYet.
  ///
  /// In en, this message translates to:
  /// **'No check-ins yet'**
  String get cgNoCheckinYet;

  /// No description provided for @cgActionGreen.
  ///
  /// In en, this message translates to:
  /// **'Continue routine monitoring.'**
  String get cgActionGreen;

  /// No description provided for @cgActionYellow.
  ///
  /// In en, this message translates to:
  /// **'Keep monitoring and review the latest check-in.'**
  String get cgActionYellow;

  /// No description provided for @cgActionOrange.
  ///
  /// In en, this message translates to:
  /// **'Care team alerted — follow-up required.'**
  String get cgActionOrange;

  /// No description provided for @cgActionRed.
  ///
  /// In en, this message translates to:
  /// **'Immediate action required — take the patient to emergency care now.'**
  String get cgActionRed;

  /// No description provided for @cgEnterOnBehalf.
  ///
  /// In en, this message translates to:
  /// **'Enter today\'s check-in on behalf'**
  String get cgEnterOnBehalf;

  /// No description provided for @cgViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View check-in details'**
  String get cgViewDetails;

  /// No description provided for @cgOpenAlert.
  ///
  /// In en, this message translates to:
  /// **'Open alert details'**
  String get cgOpenAlert;

  /// No description provided for @cgCallName.
  ///
  /// In en, this message translates to:
  /// **'Call {name}'**
  String cgCallName(String name);

  /// No description provided for @cgPatientPhone.
  ///
  /// In en, this message translates to:
  /// **'Patient phone'**
  String get cgPatientPhone;

  /// No description provided for @cgContactsTitle.
  ///
  /// In en, this message translates to:
  /// **'One-touch care team contacts'**
  String get cgContactsTitle;

  /// No description provided for @cgActiveAlerts.
  ///
  /// In en, this message translates to:
  /// **'{n} Active'**
  String cgActiveAlerts(int n);

  /// No description provided for @cgActiveAlertsSub.
  ///
  /// In en, this message translates to:
  /// **'Unreviewed alerts'**
  String get cgActiveAlertsSub;

  /// No description provided for @cgNoActiveAlerts.
  ///
  /// In en, this message translates to:
  /// **'No active alerts'**
  String get cgNoActiveAlerts;

  /// No description provided for @cgCurrentMeds.
  ///
  /// In en, this message translates to:
  /// **'Current medication'**
  String get cgCurrentMeds;

  /// No description provided for @cgSymptomsTile.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get cgSymptomsTile;

  /// No description provided for @cgGradeTile.
  ///
  /// In en, this message translates to:
  /// **'Highest grade'**
  String get cgGradeTile;

  /// No description provided for @cgAlertTile.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get cgAlertTile;

  /// No description provided for @cgAlertNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get cgAlertNone;

  /// No description provided for @cgAlertSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get cgAlertSent;

  /// No description provided for @cgAlertSeen.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get cgAlertSeen;

  /// No description provided for @cgSos.
  ///
  /// In en, this message translates to:
  /// **'SOS - Alert my care team'**
  String get cgSos;

  /// No description provided for @cgChemoCycle.
  ///
  /// In en, this message translates to:
  /// **'Chemotherapy Cycle {cycle} • Day {day}'**
  String cgChemoCycle(int cycle, int day);

  /// No description provided for @cgResultBodyGreen.
  ///
  /// In en, this message translates to:
  /// **'The patient\'s latest check-in shows no concerning symptoms. Continue routine monitoring.'**
  String get cgResultBodyGreen;

  /// No description provided for @cgResultBodyYellow.
  ///
  /// In en, this message translates to:
  /// **'The patient\'s latest check-in indicates mild symptoms that need attention and continued monitoring.'**
  String get cgResultBodyYellow;

  /// No description provided for @cgResultBodyOrange.
  ///
  /// In en, this message translates to:
  /// **'The patient\'s latest check-in indicates an elevated risk level that requires prompt clinical follow-up.'**
  String get cgResultBodyOrange;

  /// No description provided for @cgResultBodyRed.
  ///
  /// In en, this message translates to:
  /// **'The patient\'s latest check-in includes a warning sign. Take the patient to emergency care now.'**
  String get cgResultBodyRed;

  /// No description provided for @cgActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended actions'**
  String get cgActionsTitle;

  /// No description provided for @cgBackHome.
  ///
  /// In en, this message translates to:
  /// **'Back to caregiver home'**
  String get cgBackHome;

  /// No description provided for @navAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get navAlerts;

  /// No description provided for @alertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alertsTitle;

  /// No description provided for @alertsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No alerts in the last 30 days.'**
  String get alertsEmpty;

  /// No description provided for @alertUrgentLabel.
  ///
  /// In en, this message translates to:
  /// **'Urgent alert'**
  String get alertUrgentLabel;

  /// No description provided for @alertHighLabel.
  ///
  /// In en, this message translates to:
  /// **'High alert'**
  String get alertHighLabel;

  /// No description provided for @alertReviewed.
  ///
  /// In en, this message translates to:
  /// **'Reviewed by the care team'**
  String get alertReviewed;

  /// No description provided for @alertWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for care team review'**
  String get alertWaiting;

  /// No description provided for @medsTitle.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medsTitle;

  /// No description provided for @medsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No active medications recorded.'**
  String get medsEmpty;

  /// No description provided for @medsManagedNote.
  ///
  /// In en, this message translates to:
  /// **'Medications are managed by the care team.'**
  String get medsManagedNote;

  /// No description provided for @meTitle.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get meTitle;

  /// No description provided for @meRoleCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get meRoleCaregiver;

  /// No description provided for @meHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get meHospital;

  /// No description provided for @mePatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get mePatient;

  /// No description provided for @meLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get meLanguage;

  /// No description provided for @loadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the data. Check your connection and try again.'**
  String get loadError;

  /// No description provided for @relSpouse.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get relSpouse;

  /// No description provided for @relSon.
  ///
  /// In en, this message translates to:
  /// **'Son'**
  String get relSon;

  /// No description provided for @relDaughter.
  ///
  /// In en, this message translates to:
  /// **'Daughter'**
  String get relDaughter;

  /// No description provided for @relMother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get relMother;

  /// No description provided for @relFather.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get relFather;

  /// No description provided for @relSibling.
  ///
  /// In en, this message translates to:
  /// **'Sibling'**
  String get relSibling;

  /// No description provided for @relRelative.
  ///
  /// In en, this message translates to:
  /// **'Relative'**
  String get relRelative;

  /// No description provided for @relFriend.
  ///
  /// In en, this message translates to:
  /// **'Friend'**
  String get relFriend;

  /// No description provided for @relOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get relOther;

  /// No description provided for @cgRelationshipLabel.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get cgRelationshipLabel;

  /// No description provided for @cgPrimaryCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Primary caregiver'**
  String get cgPrimaryCaregiver;

  /// No description provided for @cgYouArePrimary.
  ///
  /// In en, this message translates to:
  /// **'You are the primary caregiver'**
  String get cgYouArePrimary;

  /// No description provided for @yesLabel.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLabel;

  /// No description provided for @noLabel.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLabel;

  /// No description provided for @reportedByPatient.
  ///
  /// In en, this message translates to:
  /// **'Sent by the patient'**
  String get reportedByPatient;

  /// No description provided for @reportedByCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Reported by {name}'**
  String reportedByCaregiver(String name);

  /// No description provided for @reportedByCaregiverRel.
  ///
  /// In en, this message translates to:
  /// **'Reported by {name} ({relationship})'**
  String reportedByCaregiverRel(String name, String relationship);

  /// No description provided for @cgCaregiverLabelRel.
  ///
  /// In en, this message translates to:
  /// **'Caregiver: {name} ({relationship})'**
  String cgCaregiverLabelRel(String name, String relationship);

  /// No description provided for @cgMyPatientsTitle.
  ///
  /// In en, this message translates to:
  /// **'My patients'**
  String get cgMyPatientsTitle;

  /// No description provided for @cgMyPatientsCount.
  ///
  /// In en, this message translates to:
  /// **'My patients ({count})'**
  String cgMyPatientsCount(int count);

  /// No description provided for @cgPickerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the patient whose check-ins and alerts you want to see.'**
  String get cgPickerSubtitle;

  /// No description provided for @cgSwitchPatient.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get cgSwitchPatient;

  /// No description provided for @cgLookingAfter.
  ///
  /// In en, this message translates to:
  /// **'You look after {count} patients'**
  String cgLookingAfter(int count);

  /// No description provided for @cgOthersNeedAttention.
  ///
  /// In en, this message translates to:
  /// **'{count} other patient(s) need attention'**
  String cgOthersNeedAttention(int count);

  /// No description provided for @cgAlertsBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} alerts'**
  String cgAlertsBadge(int count);

  /// No description provided for @cgNoLongerAssigned.
  ///
  /// In en, this message translates to:
  /// **'You are no longer assigned to this patient. Your patient list was updated.'**
  String get cgNoLongerAssigned;

  /// No description provided for @profilePrimaryCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Primary Caregiver'**
  String get profilePrimaryCaregiver;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
