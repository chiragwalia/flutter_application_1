import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityProvider with ChangeNotifier {
  final List<Activity> _activities = [];

  List<Activity> get activities => [..._activities];

  void addActivity(String title) {
    _activities.add(
      Activity(
        id: DateTime.now().toString(),
        title: title,
        timestamp: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}
