import 'package:flutter/material.dart';
import '../models/event_model.dart';

class CalendarViewModel extends ChangeNotifier {
  DateTime _selectedDate = DateTime.now();
  DateTime _focusedMonth = DateTime.now();
  String _searchQuery = '';
  String _selectedCategoryFilter = 'All';
  ThemeMode _themeMode = ThemeMode.light;

  List<EventModel> _events = [];

  CalendarViewModel() {
    _loadInitialEvents();
  }

  DateTime get selectedDate => _selectedDate;
  DateTime get focusedMonth => _focusedMonth;
  String get searchQuery => _searchQuery;
  String get selectedCategoryFilter => _selectedCategoryFilter;
  ThemeMode get themeMode => _themeMode;

  void _loadInitialEvents() {
    final now = DateTime.now();
    _events = [
      EventModel(
        id: '1',
        title: 'Product Strategy Meeting',
        description: 'Discuss Q1 Roadmap and MVVM Architecture with team lead.',
        date: DateTime(now.year, now.month, now.day),
        startTime: const TimeOfDay(hour: 9, minute: 30),
        endTime: const TimeOfDay(hour: 10, minute: 30),
        category: 'Work',
        color: Colors.blue,
      ),
      EventModel(
        id: '2',
        title: 'Flutter UI Refactoring',
        description: 'Migrate legacy widgets to Material 3 components.',
        date: DateTime(now.year, now.month, now.day),
        startTime: const TimeOfDay(hour: 11, minute: 0),
        endTime: const TimeOfDay(hour: 13, minute: 0),
        category: 'Work',
        color: Colors.indigo,
      ),
      EventModel(
        id: '3',
        title: 'Gym & Cardio Workout',
        description: 'Upper body strength and 30 mins cardio on treadmill.',
        date: DateTime(now.year, now.month, now.day),
        startTime: const TimeOfDay(hour: 17, minute: 30),
        endTime: const TimeOfDay(hour: 18, minute: 30),
        category: 'Health',
        color: Colors.green,
      ),
      EventModel(
        id: '4',
        title: 'Dinner with Sarah',
        description: 'Italian restaurant downtown at 8 PM.',
        date: DateTime(now.year, now.month, now.day + 1),
        startTime: const TimeOfDay(hour: 20, minute: 0),
        endTime: const TimeOfDay(hour: 22, minute: 0),
        category: 'Personal',
        color: Colors.orange,
      ),
      EventModel(
        id: '5',
        title: 'Doctor Appointment',
        description: 'Annual health checkup at City Clinic.',
        date: DateTime(now.year, now.month, now.day + 2),
        startTime: const TimeOfDay(hour: 10, minute: 0),
        endTime: const TimeOfDay(hour: 11, minute: 0),
        category: 'Health',
        color: Colors.teal,
      ),
    ];
    notifyListeners();
  }

  // Getters for filtered data
  List<EventModel> get eventsForSelectedDate {
    return _events.where((event) {
      return event.date.year == _selectedDate.year &&
          event.date.month == _selectedDate.month &&
          event.date.day == _selectedDate.day;
    }).toList();
  }

  List<EventModel> get filteredEvents {
    return _events.where((event) {
      final matchesQuery = event.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          event.description.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategoryFilter == 'All' || event.category == _selectedCategoryFilter;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  // Actions
  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setFocusedMonth(DateTime month) {
    _focusedMonth = month;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategoryFilter(String category) {
    _selectedCategoryFilter = category;
    notifyListeners();
  }

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void addEvent(EventModel event) {
    _events.add(event);
    notifyListeners();
  }

  void updateEvent(EventModel updatedEvent) {
    final index = _events.indexWhere((e) => e.id == updatedEvent.id);
    if (index != -1) {
      _events[index] = updatedEvent;
      notifyListeners();
    }
  }

  void deleteEvent(String id) {
    _events.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void toggleEventCompletion(String id) {
    final index = _events.indexWhere((e) => e.id == id);
    if (index != -1) {
      _events[index] = _events[index].copyWith(isCompleted: !_events[index].isCompleted);
      notifyListeners();
    }
  }

  // Analytics Helpers
  int get totalEventsCount => _events.length;
  int get completedEventsCount => _events.where((e) => e.isCompleted).length;
  int get upcomingEventsCount => _events.where((e) => e.date.isAfter(DateTime.now().subtract(const Duration(days: 1)))).length;
}
