import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel _user = UserModel();
  bool _isLoggedIn = false;
  String _phone = '';

  UserModel get user => _user;
  bool get isLoggedIn => _isLoggedIn;
  String get phone => _phone;

  void setPhone(String phone) {
    _phone = phone;
    notifyListeners();
  }

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void updateUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _user = UserModel();
    notifyListeners();
  }
}
