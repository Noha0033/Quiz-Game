import 'package:flutter/material.dart';
import 'dart:convert';

class ProfileViewModel extends ChangeNotifier {
  // User profile data
  String _name = "السعرين أحمد";
  int _points = 2150;
  String _phoneNumber = "+966 50 123 4567";
  String _imageUrl = "https://randomuser.me/api/portraits/men/32.jpg";
  String _email = "user@example.com";
  DateTime? _registrationDate;

  // Getters
  String get name => _name;
  int get points => _points;
  String get phoneNumber => _phoneNumber;
  String get imageUrl => _imageUrl;
  String get email => _email;
  DateTime? get registrationDate => _registrationDate;

  // Initialize from storage
  void initializeFromStorage(Map<String, dynamic>? data) {
    if (data != null) {
      _name = data['name'] ?? _name;
      _points = data['points'] ?? _points;
      _phoneNumber = data['phoneNumber'] ?? _phoneNumber;
      _imageUrl = data['imageUrl'] ?? _imageUrl;
      _email = data['email'] ?? _email;

      if (data['registrationDate'] != null) {
        _registrationDate = DateTime.parse(data['registrationDate']);
      }
    }
    notifyListeners();
  }

  // Update methods
  void updateName(String newName) {
    _name = newName;
    _saveToStorage();
    notifyListeners();
  }

  void updatePhoneNumber(String newPhoneNumber) {
    _phoneNumber = newPhoneNumber;
    _saveToStorage();
    notifyListeners();
  }

  void updatePoints(int newPoints) {
    _points = newPoints;
    _saveToStorage();
    notifyListeners();
  }

  void updateEmail(String newEmail) {
    _email = newEmail;
    _saveToStorage();
    notifyListeners();
  }

  void updateProfileImage(String newImageUrl) {
    _imageUrl = newImageUrl;
    _saveToStorage();
    notifyListeners();
  }

  // Method to format registration date
  String get formattedRegistrationDate {
    if (_registrationDate == null) return "غير محدد";
    return "${_registrationDate!.year}/${_registrationDate!.month}/${_registrationDate!.day}";
  }

  // Private method to save to storage
  void _saveToStorage() {
    // You can implement GetStorage or SharedPreferences here
    final data = {
      'name': _name,
      'points': _points,
      'phoneNumber': _phoneNumber,
      'imageUrl': _imageUrl,
      'email': _email,
      'registrationDate': _registrationDate?.toIso8601String(),
    };
    // Example: GetStorage().write('profile', jsonEncode(data));
  }

  // Logout method
  Future<bool> logout() async {
    try {
      // Clear user data
      // GetStorage().remove('userToken');
      // GetStorage().remove('profile');
      await Future.delayed(const Duration(milliseconds: 500));
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get user rank based on points (for integration with leaderboard)
  String get userRank {
    if (_points >= 3000) return "المستوى الذهبي";
    if (_points >= 2000) return "المستوى الفضي";
    if (_points >= 1000) return "المستوى البرونزي";
    return "المبتدئ";
  }
}