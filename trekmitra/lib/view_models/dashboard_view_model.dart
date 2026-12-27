import 'package:flutter/foundation.dart';
import 'package:trekmitra/models/trek_model.dart';
import 'package:trekmitra/repositories/trek_repository.dart';

// Dashboard ko state: tab, search, filter ra saved treks
class DashboardViewModel extends ChangeNotifier {
  DashboardViewModel({TrekRepository? repository})
    : treks = (repository ?? DummyTrekRepository()).getTreks();

  static const List<String> difficulties = ["All", "Easy", "Moderate", "Hard"];

  final List<TrekModel> treks;
  final Set<String> _savedIds = {}; // app band garda harauncha

  int tabIndex = 0;
  String query = "";
  String difficulty = "All";

  // Search ra filter anusar ko list
  List<TrekModel> get filteredTreks => treks
      .where(
        (trek) =>
            (difficulty == "All" || trek.difficulty == difficulty) &&
            trek.matches(query),
      )
      .toList();

  List<TrekModel> get savedTreks =>
      treks.where((trek) => isSaved(trek)).toList();

  bool isSaved(TrekModel trek) => _savedIds.contains(trek.id);

  void setTab(int index) {
    tabIndex = index;
    notifyListeners();
  }

  void search(String value) {
    query = value;
    notifyListeners();
  }

  void setDifficulty(String value) {
    difficulty = value;
    notifyListeners();
  }

  void toggleSaved(TrekModel trek) {
    if (!_savedIds.remove(trek.id)) _savedIds.add(trek.id);
    notifyListeners();
  }
}
