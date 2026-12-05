import 'package:flutter/material.dart';
import 'package:raqeeb/l10n/app_localizations.dart';
import 'package:raqeeb/ui/settings_screen/settings_screen.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../core/utils/relationship_text.dart';
import '../../core/utils/session_guard.dart';
import '../../data/models/patient_profile.dart';
import '../../services/api_exception.dart';
import '../../services/patient_service.dart';
import 'widgets/clinical_dossier_card.dart';
import 'widgets/oncology_protocol_card.dart';
import 'widgets/profile_header_bar.dart';
import 'widgets/profile_hero_card.dart';

/// Profile of the logged-in patient – real data from the RAQEEB backend.
///
/// DATA SOURCES (see PatientService.getProfile):
///   GET /api/Patients/{patientId}/overview      → name, age, MRN, patient id, doctor, nurse
///   GET /api/Patients/{patientId}/chemotherapy  → protocol, cycle timeline, status pill
///   GET /api/Patients/{patientId}/treatments    → clinical regimen (active medications)
///
/// RULE: any value the backend does not have (null / empty) shows "Not assigned"
/// (l.notAssigned). To connect a new API field later, only change the value passed
/// below – the widgets already accept plain strings.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _service = PatientService();

  PatientProfile? _profile;
  bool _loading = true;
  bool _noPatientLinked = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({bool refresh = false}) async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final profile = await _service.getProfile(refresh: refresh);
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _noPatientLinked = profile == null;
        _loading = false;
      });
    } on UnauthorizedException {
      if (mounted) goToLogin(context);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = AppLocalizations.of(context)!.profileLoadError;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    // Shown as a tab inside MainShell, which provides the Scaffold, safe area
    // and bottom navigation bar.
    return Column(
      children: [
        ProfileHeaderBar(
          onSettingsTap: () {
            Navigator.pushNamed(context, SettingsScreen.route);
          },
        ),
        Expanded(child: _buildBody(l)),
      ],
    );
  }

  Widget _buildBody(AppLocalizations l) {
    if (_loading && _profile == null) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primaryPink));
    }

    if (_error != null && _profile == null) {
      return _Message(text: _error!, buttonText: l.retryButton, onPressed: () => _load(refresh: true));
    }

    if (_noPatientLinked || _profile == null) {
      return _Message(text: l.profileNoPatientLinked, buttonText: l.retryButton, onPressed: () => _load(refresh: true));
    }

    final p = _profile!;
    final patient = p.patient;
    final chemo = p.chemotherapy;

    // "Not assigned" for anything the backend does not have yet.
    String v(String? value) => (value == null || value.trim().isEmpty) ? l.notAssigned : value.trim();

    final dossier = [
      // Full name – overview.patient.fullName (falls back to userName).
      DossierField(label: l.profileFullLegalName, value: patient.displayName),
      // Age – calculated by the backend from dateOfBirth (null if no birth date).
      DossierField(
        label: l.profileAge,
        value: patient.age == null ? l.notAssigned : l.profileAgeYears(patient.age!),
      ),
      // Medical record number – overview.patient.medicalRecordNumber.
      DossierField(
        label: l.profileMrn,
        value: v(patient.medicalRecordNumber),
        highlight: true,
      ),
      // Assigned doctor – overview.careTeam.treatingDoctor (from Patient Assignments).
      DossierField(
        label: l.profileAssignedDoctor,
        value: v(p.doctor?.displayName),
      ),
      // Assigned nurse – overview.careTeam.nurse (from Patient Assignments).
      DossierField(
        label: l.profileAssignedNurse,
        value: v(p.nurse?.displayName),
      ),
      // Primary caregiver – overview.careTeam.primaryCaregiver (+ relationship, set by the admin).
      DossierField(
        label: l.profilePrimaryCaregiver,
        value: p.caregiver == null
            ? l.notAssigned
            : (relationshipLabel(l, p.caregiver!.relationship) == null
                ? p.caregiver!.displayName
                : '${p.caregiver!.displayName} (${relationshipLabel(l, p.caregiver!.relationship)})'),
      ),
      // TODO(mobile team): more fields are already in the overview response if the design
      // needs them: patient.diagnosis, patient.stage, patient.bloodGroup, patient.gender,
      // patient.phoneNumber, careTeam.caregivers (all caregivers, p.caregivers).
    ];

    return RefreshIndicator(
      color: AppColors.primaryPink,
      onRefresh: () => _load(refresh: true),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          children: [
            ProfileHeroCard(
              name: patient.displayName,
              // TODO(mobile team): replace the initials with the patient's photo when the
              // backend has a profile picture endpoint (none yet).
              initials: patient.initials,
              // Patient id = overview.patient.id (short form). Status = patient.isActive.
              badgeText: l.profilePatientIdBadge(
                patient.shortId,
                patient.isActive ? l.profileEnrollmentActive : l.profileEnrollmentInactive,
              ),
            ),
            const SizedBox(height: 20),
            OncologyProtocolCard(
              // Protocol – chemotherapy.protocolName, otherwise overview.patient.protocol.
              protocol: v(p.protocolName),
              // Cycle timeline – chemotherapy.currentCycle / totalCycles / currentCycleDay.
              cycleTimeline: chemo == null || chemo.totalCycles == 0
                  ? l.notAssigned
                  : l.profileCycleTimelineValue(chemo.currentCycle, chemo.totalCycles, chemo.currentCycleDay),
              // TODO(mobile team): no backend field yet for the monitoring phase
              // (e.g. "High Monitoring Phase (Nadir Window)"). Connect it here when the
              // backend adds it; until then it shows "Not assigned".
              monitoringStatus: l.notAssigned,
              // Clinical regimen – active medications from /treatments,
              // otherwise overview.patient.treatment.
              regimen: v(p.regimen),
              // Status pill – chemotherapy.treatmentStatus (Active / Completed / On Hold).
              statusLabel: chemo == null
                  ? l.notAssigned
                  : (chemo.isActive ? l.profileActiveStatus : chemo.treatmentStatus),
            ),
            const SizedBox(height: 20),
            ClinicalDossierCard(
              fields: dossier,
              footerNote: l.profileDossierFooterNote,
            ),
          ],
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final String text;
  final String buttonText;
  final VoidCallback onPressed;

  const _Message({required this.text, required this.buttonText, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_rounded, size: 40, color: AppColors.mutedText),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 14)),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.primaryPink),
              onPressed: onPressed,
              child: Text(buttonText),
            ),
          ],
        ),
      ),
    );
  }
}
