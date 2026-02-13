import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/events_service.dart';

class EventsProvider extends ChangeNotifier {
  final EventsService _service = EventsService();

  List<Event> _events = [];
  bool _isLoading = false;
  String? _error;

  List<Event> get events => _events;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadEvents() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _events = await _service.fetchAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Event> getByCategory(String category) {
    return _events.where((e) => e.category == category).toList();
  }

  List<String> get categories {
    return _events.map((e) => e.category).toSet().toList();
  }
}
