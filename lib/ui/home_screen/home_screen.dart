import 'package:flutter/material.dart';
import 'package:raqeeb/data/models/app_notification.dart';
import 'package:raqeeb/l10n/app_localizations.dart';
import 'package:raqeeb/ui/checkin_screen/checkin_symptoms_screen.dart';
import 'package:raqeeb/ui/notifications_screen/notifications_screen.dart';
import 'package:raqeeb/ui/home_screen/widgets/care_journey_card.dart';
import 'package:raqeeb/ui/home_screen/widgets/care_team_section.dart';
import 'package:raqeeb/ui/home_screen/widgets/daily_word_card.dart';
import 'package:raqeeb/ui/home_screen/widgets/evening_checkin_card.dart';
import 'package:raqeeb/ui/home_screen/widgets/home_header.dart';
import 'package:raqeeb/ui/home_screen/widgets/medication_card.dart';
import 'package:raqeeb/ui/sos_screens/sos_confirmation_screen.dart';
import 'package:raqeeb/ui/sos_screens/widgets/sos_button.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/session_guard.dart';
import '../../data/models/patient_profile.dart';
import '../../services/api_exception.dart';
import '../../services/auth_service.dart';
import '../../services/checkin_service.dart';
import '../../services/patient_service.dart';

class HomeScreen extends StatefulWidget {
  // Asks the shell to switch to the Profile tab.
  final VoidCallback onOpenProfileTab;

  static const String route = '/home';

  const HomeScreen({super.key, required this.onOpenProfileTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Today's care journey = evening check-in + 2 doses + hydration.
  // The morning dose and the hydration goal are already done in the design.
  static const int _morningDosesTaken = 1;
  static const int _totalDoses = 2;
  static const int _hydrationDone = 1;
  static const int _totalTasks = 1 + _totalDoses + 1;

  Mood? _mood; // no default: nothing selected until the patient taps
  bool _checkinDone = false;
  DoseStatus _tamoxifen = DoseStatus.pending;
  List<AppNotification> _notifications = sampleNotifications;

  // --- Real data from the backend ---
  String? _firstName; // from login (fullName / userName)
  PatientProfile? _profile; // care team (GET /api/Patients/{id}/overview)

  @override
  void initState() {
    super.initState();
    _loadFromBackend();
  }

  Future<void> _loadFromBackend() async {
    final name = await AuthService().fullName;
    if (mounted && name != null && name.trim().isNotEmpty) {
      setState(() => _firstName = name.trim().split(RegExp(r'\s+')).first);
    }
    await _refreshCheckinStatus();
    try {
      final profile = await PatientService().getProfile();
      if (mounted) setState(() => _profile = profile);
    } on UnauthorizedException {
      if (mounted) goToLogin(context);
    } catch (_) {
      // Home still works with the default texts if the profile cannot be loaded.
    }
  }

  /// "Completed" if the backend already has a check-in for today
  /// (GET /api/Patients/{patientId}/checkins?days=1).
  Future<void> _refreshCheckinStatus() async {
    try {
      final done = await CheckInService().hasCheckInToday();
      if (mounted && done) setState(() => _checkinDone = true);
    } on UnauthorizedException {
      if (mounted) goToLogin(context);
    } catch (_) {
      // Keep the current status (e.g. no internet).
    }
  }

  int get _medsTaken =>
      _morningDosesTaken + (_tamoxifen == DoseStatus.taken ? 1 : 0);

  int get _completedTasks =>
      (_checkinDone ? 1 : 0) + _medsTaken + _hydrationDone;

  // --- Actions that work locally (no navigation) ---

  void _selectMood(Mood mood) => setState(() => _mood = mood);

  // Tapping the active button again undoes it.
  void _markTaken() => setState(() {
        _tamoxifen = _tamoxifen == DoseStatus.taken
            ? DoseStatus.pending
            : DoseStatus.taken;
      });

  void _markSkipped() => setState(() {
        _tamoxifen = _tamoxifen == DoseStatus.skipped
            ? DoseStatus.pending
            : DoseStatus.skipped;
      });

  bool get _hasUnreadNotifications => _notifications.any((n) => !n.isRead);

  // --- Navigation to existing screens ---

  // Opens the check-in flow with the mood picked on the emoji row.
  Future<void> _startCheckin() async {
    final done = await Navigator.pushNamed(
      context,
      CheckinSymptomsScreen.route,
      arguments: _mood,
    );
    // `true` = "I feel fine" (nothing sent). After a real check-in the result screen
    // returns here and the status is read again from the backend.
    if (!mounted) return;
    if (done == true) setState(() => _checkinDone = true);
    await _refreshCheckinStatus();
  }

  // The notifications screen returns the updated list (read / removed),
  // and whether the patient tapped its profile avatar.
  Future<void> _openNotifications() async {
    final result = await Navigator.pushNamed(
      context,
      NotificationsScreen.route,
      arguments: _notifications,
    );
    if (result == null || !mounted) return;
    final notifResult = result as NotificationsResult;
    setState(() => _notifications = notifResult.notifications);
    if (notifResult.openProfile) widget.onOpenProfileTab();
  }

  void _openSos() {
    Navigator.pushNamed(context, SosConfirmationScreen.route);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    final schedule = [
      ScheduleItem(
        time: '11:30 AM',
        title: l.scheduleHydrationTitle,
        status: l.scheduleStatusScheduled,
        color: const Color(0xFF3B82F6),
      ),
      ScheduleItem(
        time: '04:00 PM',
        title: l.scheduleRestTitle,
        status: l.scheduleStatusUpcoming,
        color: const Color(0xFFA855F7),
      ),
    ];

    // Care team from the backend (overview.careTeam). Before it loads, the design
    // texts are shown; if nobody is assigned, "Not assigned".
    // TODO(mobile team): onCallTap can use doctor.phoneNumber / nurse.phoneNumber (url_launcher).
    final profile = _profile;
    final careTeam = [
      CareTeamMember(
        name: profile == null ? l.careTeamDoctorName : (profile.doctor?.displayName ?? l.notAssigned),
        role: l.careTeamDoctorRole,
        initials: profile == null ? 'KA' : _initials(profile.doctor?.displayName),
        avatarColor: AppColors.tealBg,
        accentColor: AppColors.tealAccent,
      ),
      CareTeamMember(
        name: profile == null ? l.careTeamNurseName : (profile.nurse?.displayName ?? l.notAssigned),
        role: l.careTeamNurseRole,
        initials: profile == null ? 'SN' : _initials(profile.nurse?.displayName),
        avatarColor: AppColors.softLavender,
        accentColor: AppColors.violetAccent,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Column(
            children: [
              HomeHeader(
                name: _firstName ?? l.homePatientName,
                // TODO(mobile team): homeSubtitle ("Cycle 3 • Day 5 ...") can use
                // _profile?.chemotherapy (currentCycle, currentCycleDay, protocolName).
                subtitle: l.homeSubtitle,
                hasUnreadNotifications: _hasUnreadNotifications,
                onBellTap: _openNotifications,
              ),
              const SizedBox(height: 16),
              DailyWordCard(
                day: 5,
                quote: l.dailyWordQuote,
                tip: l.dailyWordTip,
              ),
              const SizedBox(height: 16),
              EveningCheckinCard(
                dueTime: '8:30 PM',
                completed: _checkinDone,
                selectedMood: _mood,
                onMoodSelected: _selectMood,
                onStart: _startCheckin,
              ),
              const SizedBox(height: 16),
              CareJourneyCard(
                completed: _completedTasks,
                total: _totalTasks,
                checkinDone: _checkinDone,
                medsTaken: _medsTaken,
                medsTotal: _totalDoses,
              ),
              const SizedBox(height: 16),
              MedicationCard(
                name: l.medTamoxifenName,
                dose: l.medTamoxifenDose,
                period: l.medEveningPeriod,
                dueText: l.medTamoxifenDue,
                status: _tamoxifen,
                schedule: schedule,
                nextDose: l.medNextDose,
                onTaken: _markTaken,
                onSkip: _markSkipped,
                onViewSchedule: () {
                  // TODO: navigate to schedule & meds screen (no screen yet)
                },
              ),
              const SizedBox(height: 20),
              CareTeamSection(
                members: careTeam,
                onDirectoryTap: () {
                  // TODO: navigate to clinic directory (no screen yet)
                },
                onCallTap: (member) {
                  // TODO: launch phone dialer (url_launcher)
                },
              ),
              const SizedBox(height: 20),
              SosButton(
                text: l.sosAlertButton,
                icon: Icons.error_rounded,
                type: SosButtonType.danger,
                onPressed: _openSos,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _initials(String? name) {
    if (name == null || name.trim().isEmpty) return '?';
    final parts = name.trim().split(RegExp(r'\s+'));
    final first = parts.first.substring(0, 1);
    final last = parts.length > 1 ? parts.last.substring(0, 1) : '';
    return (first + last).toUpperCase();
  }
}
