import 'package:flutter/foundation.dart';

class KiddoAppState extends ChangeNotifier {
  int totalStars = 0;

  void addStars(int value) {
    totalStars += value;
    notifyListeners();
  }

  void resetStars() {
    totalStars = 0;
    notifyListeners();
  }
}

final KiddoAppState kiddoAppState = KiddoAppState();