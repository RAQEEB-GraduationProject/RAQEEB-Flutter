import 'package:flutter/material.dart';

import '../../services/patient_service.dart';
import '../../ui/login_screen/login_screen.dart';

/// Call when the backend answers 401 (UnauthorizedException): the token expired
/// (after 7 days) or the account was deactivated. The session is already cleared
/// by ApiService; this clears cached data and returns to the Login screen.
void goToLogin(BuildContext context) {
  PatientService.clearCache();
  Navigator.of(context).pushNamedAndRemoveUntil(LoginScreen.route, (_) => false);
}

/// True when the app is shown in Arabic (used to pick nameAr / textAr from the API).
bool isArabic(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'ar';
