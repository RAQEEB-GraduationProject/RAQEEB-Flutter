import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../services/caregiver_service.dart';
import 'caregiver_alerts_screen.dart';
import 'caregiver_home_screen.dart';
import 'caregiver_me_screen.dart';
import 'caregiver_meds_screen.dart';
import 'widgets/caregiver_bottom_nav.dart';

/// Caregiver app (after logging in with the "Caregiver" role): Home · Alerts · Meds · Me.
///
/// The Home tab loads the data (CaregiverService) and shares it with the other tabs,
/// so all tabs show the same, fresh information after a check-in or a pull-to-refresh.
///
/// A caregiver can look after several patients: every tab shows the SELECTED patient.
/// The patient is switched from Home ("Switch patient") or from the "Me" tab.
class CaregiverShell extends StatefulWidget {
  static const String route = '/caregiver_shell';

  const CaregiverShell({super.key});

  @override
  State<CaregiverShell> createState() => _CaregiverShellState();
}

class _CaregiverShellState extends State<CaregiverShell> {
  static const int _homeTab = 0;
  static const int _alertsTab = 1;
  static const int _medsTab = 2;

  int _index = _homeTab;
  CaregiverDashboard? _data;
  final _homeKey = GlobalKey<CaregiverHomeScreenState>();

  void _select(int i) {
    if (i != _index) setState(() => _index = i);
  }

  /// From the "Me" tab: go Home and show the chosen patient.
  Future<void> _switchPatient(String patientId) async {
    _select(_homeTab);
    await _homeKey.currentState?.switchPatient(patientId);
  }

  Future<void> _refresh() async {
    try {
      final data = await CaregiverService().load(refresh: true);
      if (mounted) setState(() => _data = data);
    } catch (_) {
      // The Home tab shows errors; the other tabs keep their last data.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blushBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: IndexedStack(
                index: _index,
                children: [
                  CaregiverHomeScreen(
                    key: _homeKey,
                    onOpenAlerts: () => _select(_alertsTab),
                    onOpenMeds: () => _select(_medsTab),
                    onDataLoaded: (d) => setState(() => _data = d),
                  ),
                  CaregiverAlertsScreen(data: _data, onRefresh: _refresh),
                  CaregiverMedsScreen(data: _data, onRefresh: _refresh),
                  CaregiverMeScreen(data: _data, onSwitchPatient: _switchPatient),
                ],
              ),
            ),
            CaregiverBottomNav(
              currentIndex: _index,
              onTap: _select,
              alertDot: _data?.activeAlerts.isNotEmpty ?? false,
            ),
          ],
        ),
      ),
    );
  }
}
