// lib/services/calendar_service.dart

import 'package:add_2_calendar/add_2_calendar.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class CalendarService {
  CalendarService._private();
  static final CalendarService instance = CalendarService._private();

  Future<void> addToCalendar({
    required String title,
    required String description,
    required DateTime date,
  }) async {
    final event = Event(
      title: title,
      description: description,
      startDate: date,
      endDate: date.add(const Duration(hours: 1)),
    );

    await Add2Calendar.addEvent2Cal(event);
  }
}
