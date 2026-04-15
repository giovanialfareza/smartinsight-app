import 'package:flutter/material.dart';
import '../model/user.dart';

class UserViewModel extends ChangeNotifier {
  User? _user;
  bool _isLogin = false;

  User? get user => _user;
  bool get isLogin => _isLogin;

  // REGISTER
  void register(String nama, String email, String noHp, String password) {
    _user = User(
      nama: nama,
      email: email,
      noHp: noHp,
      password: password,
    );
    notifyListeners();
  }

  // LOGIN
  bool login(String email, String password) {
    print("INPUT LOGIN: $email | $password");
    print("DATA USER: ${_user?.email} | ${_user?.password}");

    if (_user != null &&
        _user!.email == email &&
        _user!.password == password) {
      _isLogin = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  // UPDATE NAMA
  void updateNama(String newNama) {
    if (_user != null) {
      _user = User(
        nama: newNama,
        email: _user!.email,
        noHp: _user!.noHp,
        password: _user!.password,
      );
      notifyListeners();
    }
  }

  // UPDATE PASSWORD
  void updatePassword(String newPassword) {
    if (_user != null) {
      _user = User(
        nama: _user!.nama,
        email: _user!.email,
        noHp: _user!.noHp,
        password: newPassword,
      );
      notifyListeners();
    }
  }

  // LOGOUT
  void logout() {
    _isLogin = false;
    notifyListeners();
  }
}