import '../data/models/app_notification.dart';
import '../data/models/check_in.dart';
import 'checkin_service.dart';

/// Care-team alerts, as seen from the patient app.
///
/// HOW ALERTS WORK ON THE BACKEND (today):
/// - The backend creates an alert automatically when a check-in is serious:
///     * "Urgent" → an answer is a warning sign (e.g. blood in vomit), even at grade 1
///     * "High"   → a symptom reached CTCAE grade 3
/// - The alert goes to the assigned doctor / nurse on the dashboard
///   (GET /api/Alerts + PATCH /api/Alerts/{id}/acknowledge – staff only, a patient gets 403).
/// - The patient sees the alert in the check-in result (`alert` field) and in the
///   check-in history, including whether the care team has acknowledged it.
///
/// READY FOR LATER (TODO mobile team, when the backend adds them):
/// - GET   /api/notifications/me          → patient / caregiver notifications (push + in-app)
/// - PATCH /api/notifications/{id}/read   → mark as read
/// - POST  /api/sos                       → SOS button
/// Only [fetchRecentAlerts] needs to change: the screens use [PatientAlert] / [toNotification].
class AlertService {
  final CheckInService _checkIns = CheckInService();

  /// Alerts of the patient's recent check-ins (newest first).
  /// Built from GET /api/Patients/{patientId}/checkins because the patient cannot
  /// call GET /api/Alerts (staff only).
  Future<List<PatientAlert>> fetchRecentAlerts({int days = 30}) async {
    final history = await _checkIns.getHistory(days: days);
    return history
        .where((c) => c.alert != null)
        .map((c) => PatientAlert.fromCheckIn(c))
        .toList();
  }
}

/// One alert, independent of where it comes from (check-in today, notifications endpoint later).
class PatientAlert {
  final String id;
  final String severity; // High / Urgent
  final bool acknowledged; // seen by the care team
  final DateTime? createdAt; // UTC
  final String? checkInId;
  final List<String> symptomNamesEn;
  final List<String> symptomNamesAr;

  const PatientAlert({
    required this.id,
    required this.severity,
    required this.acknowledged,
    this.createdAt,
    this.checkInId,
    this.symptomNamesEn = const [],
    this.symptomNamesAr = const [],
  });

  bool get isUrgent => severity.toLowerCase() == 'urgent';

  factory PatientAlert.fromCheckIn(CheckInResult c) {
    final serious = c.symptoms.where((s) => s.isUrgent || (s.grade ?? 0) >= 3).toList();
    return PatientAlert(
      id: c.alert!.alertId,
      severity: c.alert!.severity,
      acknowledged: c.alert!.isAcknowledged,
      createdAt: c.submittedAt,
      checkInId: c.checkInId,
      symptomNamesEn: serious.map((s) => s.nameEn).toList(),
      symptomNamesAr: serious.map((s) => s.nameAr).toList(),
    );
  }

  /// Converts the alert to the existing notification card model, so it can be shown
  /// in NotificationsScreen without changing that screen.
  /// TODO(mobile team): call this in HomeScreen when you want real alerts in the
  /// notifications list (e.g. `_notifications = [...alerts.map((a) => a.toNotification(isArabic)), ...]`).
  AppNotification toNotification(bool arabic) {
    final names = (arabic ? symptomNamesAr : symptomNamesEn).join(arabic ? '، ' : ', ');
    final time = createdAt?.toLocal();
    final meta = time == null
        ? ''
        : '${time.year}-${_two(time.month)}-${_two(time.day)} ${_two(time.hour)}:${_two(time.minute)}';

    return AppNotification(
      id: 'alert-$id', // not n1..n4, so the card uses these texts directly
      kind: isUrgent ? NotificationKind.urgentEvent : NotificationKind.clinicalAssessment,
      category: NotificationCategory.riskReports,
      tag: arabic ? (isUrgent ? 'تنبيه عاجل' : 'تنبيه مرتفع') : (isUrgent ? 'Urgent Alert' : 'High Alert'),
      meta: meta,
      title: arabic
          ? (acknowledged ? 'راجع فريق الرعاية تسجيلك' : 'تم إبلاغ فريق الرعاية')
          : (acknowledged ? 'Your care team reviewed your check-in' : 'Your care team has been informed'),
      body: names.isEmpty ? '' : names,
      actionLabel: arabic ? 'عرض' : 'View',
      opensScreen: 'checkin:${checkInId ?? ''}',
      isRead: acknowledged,
    );
  }

  static String _two(int n) => n.toString().padLeft(2, '0');
}
