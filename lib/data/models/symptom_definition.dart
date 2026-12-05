// Symptom library from GET /api/Symptoms.
//
// The questions are NOT hard-coded in the app: the medical team changes them on the
// backend (symptom JSON file) and the app picks them up automatically.
// The response has no grades / urgent flags on purpose: the backend grades the answers.

class SymptomLibrary {
  final String version;
  final List<SymptomDefinition> symptoms;
  final List<WarningSign> warningSigns; // emergency signs for the SOS screen

  const SymptomLibrary({
    required this.version,
    required this.symptoms,
    required this.warningSigns,
  });

  SymptomDefinition? byCode(String code) {
    for (final s in symptoms) {
      if (s.code == code) return s;
    }
    return null;
  }

  factory SymptomLibrary.fromJson(Map<String, dynamic> j) => SymptomLibrary(
        version: '${j['version'] ?? ''}',
        symptoms: ((j['symptoms'] as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(SymptomDefinition.fromJson)
            .toList(),
        warningSigns: ((j['warningSigns'] as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map((w) => WarningSign(en: '${w['en'] ?? ''}', ar: '${w['ar'] ?? ''}'))
            .toList(),
      );
}

class SymptomDefinition {
  final String id; // e.g. SYM-01
  final String code; // e.g. nausea  ← sent back with the answers
  final String nameEn;
  final String nameAr;
  final String category; // Digestive / General / Pain & Neuro
  final String categoryAr;
  final List<SymptomQuestion> questions; // already sorted by "order"

  const SymptomDefinition({
    required this.id,
    required this.code,
    required this.nameEn,
    required this.nameAr,
    required this.category,
    required this.categoryAr,
    required this.questions,
  });

  String name(bool arabic) => arabic && nameAr.isNotEmpty ? nameAr : nameEn;

  factory SymptomDefinition.fromJson(Map<String, dynamic> j) {
    final questions = ((j['questions'] as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(SymptomQuestion.fromJson)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));

    return SymptomDefinition(
      id: '${j['id'] ?? ''}',
      code: '${j['code'] ?? ''}',
      nameEn: '${j['nameEn'] ?? ''}',
      nameAr: '${j['nameAr'] ?? ''}',
      category: '${j['category'] ?? ''}',
      categoryAr: '${j['categoryAr'] ?? ''}',
      questions: questions,
    );
  }
}

class SymptomQuestion {
  static const typeSingleChoice = 'single_choice';
  static const typeNumber = 'number';

  final String id; // e.g. SYM-01-Q3  ← sent back with the answer
  final int order;
  final String textEn;
  final String textAr;
  final String type; // single_choice | number
  final List<SymptomOption> options; // single_choice only
  final int? min; // number only
  final int? max;
  final String? unitEn;
  final String? unitAr;

  const SymptomQuestion({
    required this.id,
    required this.order,
    required this.textEn,
    required this.textAr,
    required this.type,
    this.options = const [],
    this.min,
    this.max,
    this.unitEn,
    this.unitAr,
  });

  bool get isNumber => type == typeNumber;

  String text(bool arabic) => arabic && textAr.isNotEmpty ? textAr : textEn;

  String? unit(bool arabic) => arabic ? (unitAr ?? unitEn) : (unitEn ?? unitAr);

  factory SymptomQuestion.fromJson(Map<String, dynamic> j) => SymptomQuestion(
        id: '${j['id'] ?? ''}',
        order: (j['order'] as num?)?.toInt() ?? 0,
        textEn: '${j['textEn'] ?? ''}',
        textAr: '${j['textAr'] ?? ''}',
        type: '${j['type'] ?? ''}',
        options: ((j['options'] as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map((o) => SymptomOption(
                  value: '${o['value'] ?? ''}',
                  labelEn: '${o['labelEn'] ?? ''}',
                  labelAr: '${o['labelAr'] ?? ''}',
                ))
            .toList(),
        min: (j['min'] as num?)?.toInt(),
        max: (j['max'] as num?)?.toInt(),
        unitEn: j['unitEn'] as String?,
        unitAr: j['unitAr'] as String?,
      );
}

class SymptomOption {
  final String value; // ← what is sent; never shown
  final String labelEn;
  final String labelAr;

  const SymptomOption({required this.value, required this.labelEn, required this.labelAr});

  String label(bool arabic) => arabic && labelAr.isNotEmpty ? labelAr : labelEn;
}

class WarningSign {
  final String en;
  final String ar;

  const WarningSign({required this.en, required this.ar});

  String text(bool arabic) => arabic && ar.isNotEmpty ? ar : en;
}
