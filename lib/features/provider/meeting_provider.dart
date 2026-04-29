import 'package:flutter/material.dart';
import 'package:meeting_app/features/models/meeting_models.dart';

class MeetingProvider extends ChangeNotifier {
  final List<Meeting> _meetings = [];

  // 🏢 Liste mta3 les clubs (default ones)
  final List<Club> _clubs = [
    Club(name: "IEEE"),
    Club(name: "SOS"),
    Club(name: "MTC"),
    Club(name: "CPC"),
  ];

  List<Meeting> get meetings => _meetings;
  List<Club> get clubs => _clubs; // 👈 Getter lel clubs

  // ➕ Funktion bech tzid club jdid
  void addClub(String name) {
    _clubs.add(Club(name: name));
    notifyListeners();
  }

  DateTime _toDateTime(Meeting m) {
    final parts = m.date.split('/');
    return DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
      int.parse(m.time.split(':')[0]),
      int.parse(m.time.split(':')[1]),
    );
  }

  List<Meeting> get notTodayMeetings {
    final now = DateTime.now();
    return _meetings.where((m) {
      final mt = _toDateTime(m);
      final isToday = mt.year == now.year && mt.month == now.month && mt.day == now.day;
      return !isToday && mt.isAfter(now);
    }).toList()..sort((a, b) => _toDateTime(a).compareTo(_toDateTime(b)));
  }

  Meeting? get nextMeeting {
    final now = DateTime.now();
    final upcoming = _meetings.where((m) => _toDateTime(m).isAfter(now)).toList()
      ..sort((a, b) => _toDateTime(a).compareTo(_toDateTime(b)));
    return upcoming.isEmpty ? null : upcoming.first;
  }

  List<Meeting> get activeTodayMeetings {
    final now = DateTime.now();
    return _meetings.where((m) {
      final mt = _toDateTime(m);
      final isToday = mt.year == now.year && mt.month == now.month && mt.day == now.day;
      return isToday && mt.isAfter(now);
    }).toList()..sort((a, b) => _toDateTime(a).compareTo(_toDateTime(b)));
  }

  List<Meeting> get historyMeetings {
    final now = DateTime.now();
    return _meetings.where((m) => _toDateTime(m).isBefore(now)).toList()
      ..sort((a, b) => _toDateTime(b).compareTo(_toDateTime(a)));
  }

  void addMeeting(Meeting meeting) {
    _meetings.add(meeting);
    notifyListeners();
  }

  void deleteMeeting(Meeting meeting) {
    _meetings.remove(meeting);
    notifyListeners();
  }
}