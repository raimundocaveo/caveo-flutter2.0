import 'package:flutter/material.dart';

class LoadingNotifier with ChangeNotifier {
  final Map<String, bool> _loadingStates = {};

  void setLoadingState(String key, bool isLoading) {
    _loadingStates[key] = isLoading;
    notifyListeners();
  }

  bool getLoadingState(String key) {
    return _loadingStates[key] ?? false;
  }

  void clearLoadingState(String key) {
    _loadingStates.remove(key);
    notifyListeners();
  }

  void clearAllLoadingStates() {
    _loadingStates.clear();
    notifyListeners();
  }
}
