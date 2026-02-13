import 'package:flutter/material.dart';
import '../services/schedule_service.dart';

class ScheduleProvider extends ChangeNotifier {
  final ScheduleService _service = ScheduleService();

  // userId temporário — futuramente virá da autenticação
  final String userId = 'user-temp-001';

  Set<String> _scheduledEventIds = {};
  bool _isLoading = false;

  Set<String> get scheduledEventIds => _scheduledEventIds;
  bool get isLoading => _isLoading;

  bool isScheduled(String eventId) => _scheduledEventIds.contains(eventId);

  Future<void> loadSchedule() async {
    _isLoading = true;
    notifyListeners();

    try {
      final items = await _service.fetchByUser(userId);
      _scheduledEventIds =
          items.map((i) => i['eventId'] as String).toSet();
    } catch (_) {
      // silently fail on load
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggle(String eventId) async {
    if (_scheduledEventIds.contains(eventId)) {
      await _service.removeFromSchedule(userId: userId, eventId: eventId);
      _scheduledEventIds.remove(eventId);
    } else {
      await _service.addToSchedule(userId: userId, eventId: eventId);
      _scheduledEventIds.add(eventId);
    }
    notifyListeners();
  }
}
