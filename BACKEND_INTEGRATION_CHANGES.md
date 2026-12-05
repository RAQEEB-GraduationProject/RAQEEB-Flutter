# Backend integration – what changed (for the mobile team)

Server: `https://raqeeb.tryasp.net` (Swagger: `/swagger`). All calls send the login token.
Search the code for `TODO(mobile team)` to find every place that is ready for a future API.

## New files
| File | What it does |
|---|---|
| `lib/services/api_exception.dart` | `ApiException` (backend `message`, `errorCode`, field `errors`) and `UnauthorizedException` (401). |
| `lib/services/patient_service.dart` | Profile = overview + chemotherapy + treatments (parallel, cached). Finds the patient id for caregivers via `GET /api/Patients`. |
| `lib/services/checkin_service.dart` | `GET /api/Symptoms` (cached), `POST …/checkins`, history, `hasCheckInToday()`. |
| `lib/services/alert_service.dart` | Alerts ready for later: `PatientAlert` model + `toNotification()` mapper. Today built from check-in history (a patient cannot call `GET /api/Alerts`). |
| `lib/data/models/patient_profile.dart` | `PatientInfo`, `CareTeamPerson`, `ChemotherapyRecord`, `TreatmentRecord`, `PatientProfile`. |
| `lib/data/models/symptom_definition.dart` | Symptom library from the API (symptoms, questions, options, number limits, warning signs). |
| `lib/data/models/check_in.dart` | Check-in result: grade, risk level, alert, symptoms, answers. |
| `lib/core/utils/session_guard.dart` | `goToLogin(context)` after a 401; `isArabic(context)`. |
| `lib/ui/checkin_screen/checkin_questions_screen.dart` | **Step 2**: the questions of each selected symptom (from the API). |
| `lib/ui/checkin_result_screen/checkin_result_screen.dart` | **Step 4**: result (Thank you / care team informed / Urgent + SOS) with grades. |

## Changed files
| File | Change |
|---|---|
| `lib/core/api_config.dart` | + 20 s timeout. |
| `lib/services/api_service.dart` | `getData` / `postData`: token, timeout, unwraps `{success, data}`, 401 → logout + `UnauthorizedException`. Old `get` kept. |
| `lib/services/auth_service.dart` | Saves expiration, userName, hospitalName, role; getters `patientId`, `fullName`, `hospitalName`, `role`, `hasValidSession`; clears the old session before saving a new one. |
| `lib/ui/profile_screen/profile_screen.dart` | Real data, loading / error / retry, pull-to-refresh. Missing values → **"Not assigned"**. |
| `lib/ui/profile_screen/widgets/oncology_protocol_card.dart` | Optional `statusLabel` for the status pill. |
| `lib/data/models/symptom.dart` | Placeholder list removed; `Symptom.fromDefinition` (API), icon/category helpers. |
| `lib/ui/checkin_screen/checkin_symptoms_screen.dart` | Symptoms from `GET /api/Symptoms`; Continue → questions screen; "I feel fine" → result (not sent, see TODO). |
| `lib/ui/checkin_analysis_screen/checkin_analysis_screen.dart` | **Step 3**: sends the check-in while animating (min 1.8 s) → result; on error goes back with the message. |
| `lib/ui/home_screen/home_screen.dart` | Real first name, real doctor / nurse, check-in "completed" read from the backend. |
| `lib/ui/settings_screen/widgets/settings_logout_button.dart` | Log out now really clears the session and returns to Login. |
| `lib/l10n/*` | 41 new texts (EN + AR): `notAssigned`, profile, questions, result, risk levels. |

## Profile screen – where each value comes from
| On screen | Source | If missing |
|---|---|---|
| Name, avatar initials | `overview.patient.fullName` (→ userName) | – |
| Badge "Patient ID #… • status" | `overview.patient.id` (first 8 chars), `isActive` | – |
| Chemotherapy Protocol | `chemotherapy[].protocolName` (active) → `patient.protocol` | Not assigned |
| Cycle Timeline | `chemotherapy.currentCycle / totalCycles / currentCycleDay` | Not assigned |
| Status pill | `chemotherapy.treatmentStatus` | Not assigned |
| Monitoring Status | **no backend field yet** (TODO) | Not assigned |
| Clinical Regimen | active `treatments[]` (name, dose, route, frequency) → `patient.treatment` | Not assigned |
| Full Name, Age, MRN | `patient.fullName`, `patient.age`, `patient.medicalRecordNumber` | Not assigned |
| Assigned Doctor / Nurse | `overview.careTeam.treatingDoctor` / `.nurse` | Not assigned |
| Photo | no backend endpoint yet (TODO) | initials |

## Check-in flow
Home → **1** symptoms (API) → **2** questions (API) → **3** analysis (POST) → **4** result → Home (status re-read from the backend).
Body sent: `{ "symptoms": [ { "code": "nausea", "answers": [ { "questionId": "SYM-01-Q1", "value": "moderate" } ] } ] }`.

## Test
1. Log in as a patient → Profile shows the real data; empty fields say "Not assigned".
2. Pull down on Profile → reloads.
3. Check-in: pick Nausea → answer all 5 → Send → result. Vomiting + "blood in vomit = Yes" → **Urgent** + SOS button.
4. Home shows the check-in as completed after returning.
5. Settings → Log out → Login screen; reopening needs a new login.
6. Airplane mode → friendly error + Retry, no crash.

---

# Update 2 – new designs + caregiver app

Run `flutter pub get` first (new package: **url_launcher**, for the call buttons).

## Patient check-in (designs M-04, M-05, P-07, P-08)
Flow: **1 Symptoms → 2 Follow-up Questions → 3 Final Review → Result** (`CheckinFlow.totalSteps = 3`).
| Screen | File | What changed |
|---|---|---|
| Symptoms | `checkin_symptoms_screen.dart`, `widgets/feel_fine_card.dart`, `widgets/symptom_card.dart` | App bar "Symptom Check"; "I feel fine" = lime card, symptom cards dimmed; "Continue to Follow-up Questions (Step 2)" / "Cancel & Return to Home". |
| Follow-up Questions | `checkin_questions_screen.dart` | M-05 look: "SYMPTOM 1 OF 2 TRACKED", "Q1 OF 5" chips, 2 options = big tiles, more = numbered rows, tip card, Continue / Previous Step. |
| **Final Review (new)** | `checkin_review_screen.dart` | P-07 look. **Vitals removed** → "Check-in Summary" (symptoms, answers, mood, time). Reported symptoms with chosen answers, care team routing, treatment context, Submit with "Sending..." state. |
| Result | `checkin_result_screen.dart` | P-08 Green / Yellow / Orange / Red: status card, symptom clusters with grades, care team status, plan (3 steps), call / SOS buttons, safety note. |
| Colours | `data/models/care_status.dart` | None → Green · Low/Moderate → Yellow · High → Orange (alert) · Urgent → Red (alert). |

All vital-sign texts were removed from the app (no vitals in RAQEEB check-ins).
The header logo is the app's own asset (`assets/images/raqeeb_ribbon.png`).

## Caregiver app (designs M-17 + Caregiver Check-in)
Login with the **Caregiver** role → `CaregiverShell` (Home · Alerts · Meds · Me).
| Screen | File | Data / buttons |
|---|---|---|
| Home | `ui/caregiver/caregiver_home_screen.dart` | Patient card, status card (Green / Yellow / Orange / Red / **Missing check-in**), check-in tiles instead of vitals, one-touch dialers (care team, patient, emergency), active alerts, current medication, SOS. |
| On-behalf check-in | same check-in screens with `CheckinFlow(onBehalf: true)` | "How is Fatima feeling?", "Reporting on behalf of…", patient card + caregiver + **authorization checkbox** on the review. Sent with the caregiver token (backend allows Caregiver for assigned patients). |
| Result (caregiver) | `checkin_result_screen.dart` (caregiver body) | M-17 result: status card, recommended actions, dialers, back to caregiver home. |
| Alerts | `caregiver_alerts_screen.dart` | Check-ins with an alert (last 30 days), reviewed / waiting; tap → details. |
| Meds | `caregiver_meds_screen.dart` | Active medications from `/treatments`. |
| Me | `caregiver_me_screen.dart` | Name, hospital, linked patient, language, log out. |
Data: `services/caregiver_service.dart` (overview + chemotherapy + treatments + check-ins).

## Shown as "Not assigned" (no backend data yet) – search `TODO(mobile team)`
Next scheduled check-in · medication times · hospital phone (emergency number in `core/app_contacts.dart`) · mood (not sent) · photos (initials) · SOS endpoint.


# Update 3 – caregiver with several patients (backend caregiver assignments)

The backend now has real caregiver ↔ patient links (set by the hospital admin on the dashboard):
- a caregiver can look after **several patients**, each with a **relationship** (Daughter, Son, Spouse…) and a **primary caregiver** flag;
- the caregiver is the patient's supervisor: a check-in the caregiver sends is saved **on the patient** (same grading, same alerts), only labelled **"reported by <caregiver> (<relationship>)"**.

## Endpoints used
| Endpoint | Used for |
|---|---|
| `GET /api/Caregivers/me/patients` | Patient switcher + choosing the patient (relationship, primary, today's status, active alerts). Replaces `GET /api/Patients` for caregivers. |
| `GET /api/Patients/{id}/overview` | `careTeam.caregivers[]` and `careTeam.primaryCaregiver` now carry `relationship` + `isPrimaryCaregiver`. |
| `POST/GET /api/Patients/{id}/checkins` | `submittedBy` = `{ userId, name, role, relationship, onBehalfOfPatient }`. |

## New files
| File | What |
|---|---|
| `data/models/caregiver_patient.dart` | One item of `/api/Caregivers/me/patients` (+ colour status, "needs attention"). |
| `core/utils/relationship_text.dart` | Translated relationship words and the "Reported by Sara (Daughter)" / "Sent by the patient" text. |
| `ui/caregiver/widgets/caregiver_patient_picker.dart` | "My patients" bottom sheet, the switcher bar on Home, the patient row (used on Me too). |

## Changed files
| File | Change |
|---|---|
| `services/caregiver_service.dart` | Loads `/api/Caregivers/me/patients` first, keeps the selected patient valid (if the admin removed it, moves to the first remaining one), `switchTo(patientId)`. Dashboard has `patients`, `link` (relationship / primary), `otherPatientsNeedingAttention`. |
| `services/patient_service.dart` | Caregiver patient id = the selected patient (fallback: first of `/me/patients`); `selectPatient()`, `clearSelectedPatient()`; parses `careTeam.caregivers`. |
| `services/auth_service.dart` | `clearPatientId()`. |
| `data/models/check_in.dart` | `submittedByRole`, `submittedByRelationship`, `onBehalfOfPatient`. |
| `data/models/patient_profile.dart` | `CareTeamPerson.relationship` / `isPrimaryCaregiver`, `PatientProfile.caregivers`. |
| `ui/checkin_screen/checkin_flow.dart` | `relationship` of the caregiver. |
| `ui/caregiver/caregiver_home_screen.dart` | Switcher bar (2+ patients, red dot when another patient needs attention), relationship pill (was "Not assigned"), "You are the primary caregiver". |
| `ui/caregiver/caregiver_shell.dart` | Me tab can switch patient (goes Home and reloads every tab). |
| `ui/caregiver/caregiver_me_screen.dart` | Relationship, primary caregiver, list of all patients (tap = switch). |
| `ui/caregiver/caregiver_alerts_screen.dart`, `widgets/caregiver_status_card.dart` | "Reported by Sara (Daughter)" / "Sent by the patient" on each alert and on today's status card. |
| `ui/checkin_screen/checkin_review_screen.dart` | "Caregiver: Sara (Daughter)"; if the admin removed the link meanwhile (404) → message + back Home (Home reloads the list). |
| `ui/checkin_result_screen/checkin_result_screen.dart` | Relationship pill (caregiver); "Reported by …" line on the patient result when a caregiver sent it. |
| `ui/profile_screen/profile_screen.dart` | Patient profile shows the primary caregiver + relationship. |
| `l10n` | 27 new keys (EN + AR). |

## Flow in the app
1. Caregiver logs in → Home calls `/api/Caregivers/me/patients` and opens the selected patient (first time: the first one = the one needing attention most).
2. 2+ patients → bar "You look after 3 patients · Switch" → sheet with every patient (status, relationship, primary, alerts) → tap → every tab shows that patient.
3. "Enter check-in on behalf" → same check-in screens → sent to `POST /api/Patients/{selected}/checkins` → saved on the patient, `submittedBy.role = Caregiver`.
4. Alerts and the status card show who reported each check-in.
5. Admin removes the caregiver → the patient disappears on the next load; a check-in sent at that moment gets 404 → "You are no longer assigned…" → Home reloads.

## Test (after the backend migration is applied)
1. Dashboard / Swagger (admin): `POST /api/CaregiverAssignments` to link `demo.caregiver` to a second patient (`"relationship": "Daughter"`).
2. Log in as the caregiver → the switcher bar appears; switch patients; check Me.
3. Send a check-in → the result and Alerts show "Reported by … (Daughter)"; log in as that patient → the profile shows the primary caregiver.
