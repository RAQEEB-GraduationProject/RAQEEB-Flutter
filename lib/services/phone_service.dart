import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';

/// Opens the phone dialer (tel: link). Used by the care-team / patient / emergency buttons.
///
/// Phone numbers come from the backend:
///   patient   → overview.patient.phoneNumber
///   doctor    → overview.careTeam.treatingDoctor.phoneNumber
///   nurse     → overview.careTeam.nurse.phoneNumber
/// If a number is missing the user sees "Not assigned".
class PhoneService {
  static Future<void> call(BuildContext context, String? phone) async {
    final l = AppLocalizations.of(context)!;
    final number = (phone ?? '').replaceAll(RegExp(r'[^0-9+]'), '');

    if (number.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.notAssigned), behavior: SnackBarBehavior.floating),
      );
      return;
    }

    final ok = await launchUrl(Uri(scheme: 'tel', path: number));
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(number), behavior: SnackBarBehavior.floating),
      );
    }
  }
}
