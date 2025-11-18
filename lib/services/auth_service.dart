import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthService {
  static const String _sessionKey = 'loggedInUsername';
  final Box<UserModel> _userBox = Hive.box<UserModel>('userBox');

  Future<bool> registerUser(String username, String password) async {
    if (_userBox.values.any((user) => user.username == username)) {
      return false; // Username sudah terdaftar
    }

    final newUser = UserModel(username: username, password: password);
    await _userBox.add(newUser);
    return true; // Register berhasil
  }

  Future<bool> loginUser(String username, String password) async {
    final user = _userBox.values.firstWhere(
      (user) => user.username == username && user.password == password,
      orElse: () => UserModel(username: '', password: ''),
    );

    if (user.username.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_sessionKey, username);
      return true; // Login berhasil
    }
    return false; // Login gagal
  }

  Future<void> logoutUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
  
  Future<String?> getSessionUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_sessionKey);
  }
}