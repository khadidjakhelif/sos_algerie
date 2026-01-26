import 'package:flutter/cupertino.dart';
import 'package:sos_algerie/models/user_model.dart';
import 'package:sos_algerie/models/emergency_model.dart';


class HomeController extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isEmergencyActive = false;

  UserModel? get currentUser => _currentUser;
  bool get isEmergencyActive => _isEmergencyActive;

  void setUser(UserModel user) {
    _currentUser = user;
    notifyListeners();
  }

  Future<void> triggerEmergency() async {
    _isEmergencyActive = true;
    notifyListeners();

    // TODO: Implement emergency logic
    // - Send location
    // - Alert contacts
    // - Record incident
  }

  Future<void> cancelEmergency() async {
    _isEmergencyActive = false;
    notifyListeners();
  }
}

// controllers/emergency_controller.dart
class EmergencyController extends ChangeNotifier {
  List<EmergencyModel> _emergencyHistory = [];

  List<EmergencyModel> get emergencyHistory => _emergencyHistory;

  Future<void> loadEmergencyHistory() async {
    // TODO: Load from database/API
    notifyListeners();
  }

  Future<void> addEmergency(EmergencyModel emergency) async {
    _emergencyHistory.insert(0, emergency);
    notifyListeners();
    // TODO: Save to database
  }

  Future<void> deleteEmergency(String id) async {
    _emergencyHistory.removeWhere((e) => e.id == id);
    notifyListeners();
    // TODO: Delete from database
  }
}