import 'package:flutter/material.dart';

/// "9:30 AM" for today, "4/12 • 9:30 AM" for other days (local time of the phone).
String shortDateTime(BuildContext context, DateTime? utcOrLocal) {
  if (utcOrLocal == null) return '';
  final t = utcOrLocal.toLocal();
  final now = DateTime.now();
  final time = TimeOfDay.fromDateTime(t).format(context);
  final sameDay = t.year == now.year && t.month == now.month && t.day == now.day;
  return sameDay ? time : '${t.day}/${t.month} • $time';
}

/// True when [date] (a check-in day from the backend, e.g. "2026-12-05T00:00:00") is today.
bool isToday(DateTime? date) {
  if (date == null) return false;
  final now = DateTime.now();
  return date.year == now.year && date.month == now.month && date.day == now.day;
}
