import 'package:flutter/foundation.dart';
import 'package:trekmitra/models/onboarding_model.dart';

// Onboarding page ko state
class OnboardingViewModel extends ChangeNotifier {
  // Ahile kun page ma cha
  int currentIndex = 0;

  List<OnboardingModel> get pages => onboardingList;

  // Last page ho ki haina
  bool get isLastPage => currentIndex == pages.length - 1;

  void setPage(int index) {
    currentIndex = index;
    notifyListeners();
  }
}
