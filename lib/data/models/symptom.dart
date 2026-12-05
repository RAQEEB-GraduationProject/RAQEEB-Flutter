import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'symptom_definition.dart';

enum SymptomCategory { digestive, general, painNeuro }

extension SymptomCategoryX on SymptomCategory {
  String get label => switch (this) {
        SymptomCategory.digestive => 'Digestive',
        SymptomCategory.general => 'General',
        SymptomCategory.painNeuro => 'Pain & Neuro',
      };

  String labelLocalized(AppLocalizations l) => switch (this) {
        SymptomCategory.digestive => l.symptomCategoryDigestive,
        SymptomCategory.general => l.symptomCategoryGeneral,
        SymptomCategory.painNeuro => l.symptomCategoryPainNeuro,
      };
}

/// UI model of one symptom card on the check-in screen.
///
/// Built from the backend (GET /api/Symptoms) with [Symptom.fromDefinition] –
/// the old hard-coded placeholder list was removed so the app always shows the
/// symptoms the backend can grade (codes must match, otherwise POST returns 400).
class Symptom {
  final String id; // = backend symptom "code" (e.g. "nausea")
  final String name; // English name
  final String? nameAr; // Arabic name from the API
  final String description;
  final IconData icon;
  final SymptomCategory category;

  const Symptom({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.category,
    this.nameAr,
  });

  /// Card for a backend symptom. The backend has no description text, so known
  /// codes reuse the app's translated descriptions and others show the category.
  factory Symptom.fromDefinition(SymptomDefinition d) => Symptom(
        id: d.code,
        name: d.nameEn,
        nameAr: d.nameAr,
        description: d.category,
        icon: iconForSymptomCode(d.code),
        category: categoryFromApi(d.category),
      );

  String nameLocalized(AppLocalizations l) {
    if (nameAr != null) {
      return l.localeName.startsWith('ar') && nameAr!.isNotEmpty ? nameAr! : name;
    }
    return switch (id) {
      'nausea' => l.symptomNauseaName,
      'fatigue' => l.symptomFatigueName,
      'vomiting' => l.symptomVomitingName,
      'shortness_of_breath' => l.symptomShortnessBreathName,
      'numbness' => l.symptomNumbnessName,
      'fever' => l.symptomFeverName,
      'diarrhea' => l.symptomDiarrheaName,
      'headache' => l.symptomHeadacheName,
      _ => name,
    };
  }

  String descriptionLocalized(AppLocalizations l) => switch (id) {
        'nausea' => l.symptomNauseaDesc,
        'fatigue' => l.symptomFatigueDesc,
        'vomiting' => l.symptomVomitingDesc,
        'shortness_of_breath' => l.symptomShortnessBreathDesc,
        'numbness' => l.symptomNumbnessDesc,
        'fever' => l.symptomFeverDesc,
        'diarrhea' => l.symptomDiarrheaDesc,
        'headache' => l.symptomHeadacheDesc,
        _ => category.labelLocalized(l),
      };
}

/// Backend category text → chip category. Unknown categories go to "General".
SymptomCategory categoryFromApi(String category) {
  final c = category.toLowerCase();
  if (c.contains('digest')) return SymptomCategory.digestive;
  if (c.contains('pain') || c.contains('neuro')) return SymptomCategory.painNeuro;
  return SymptomCategory.general;
}

/// Icon per backend symptom code. New codes from the backend get a default icon.
IconData iconForSymptomCode(String code) => switch (code) {
      'nausea' => Icons.sick_outlined,
      'fatigue' => Icons.battery_2_bar_rounded,
      'vomiting' => Icons.stars_outlined,
      'numbness' => Icons.fingerprint_rounded,
      'diarrhea' => Icons.water_drop_outlined,
      'fever' => Icons.device_thermostat_rounded,
      'headache' => Icons.psychology_alt_outlined,
      'shortness_of_breath' => Icons.air_rounded,
      _ => Icons.healing_outlined,
    };
