import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/user.dart';

class AuthService {
  static const String _usersFileName = 'users.json';

  // Dummy users for testing
  static final List<User> _dummyUsers = [
    User(
      id: '1',
      username: 'doctor1',
      email: 'doctor1@example.com',
      password: 'password123',
      fullName: 'Dr. John Smith',
    ),
    User(
      id: '2',
      username: 'nurse1',
      email: 'nurse1@example.com',
      password: 'password123',
      fullName: 'Nurse Jane Doe',
    ),
    User(
      id: '3',
      username: 'admin',
      email: 'admin@example.com',
      password: 'admin123',
      fullName: 'Administrator',
    ),
  ];

  static Future<File> _getUsersFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$_usersFileName');
  }

  static Future<void> _initializeUsersFile() async {
    final file = await _getUsersFile();
    if (!await file.exists()) {
      final usersJson = _dummyUsers.map((user) => user.toJson()).toList();
      await file.writeAsString(jsonEncode(usersJson));
    }
  }

  static Future<List<User>> _loadUsers() async {
    await _initializeUsersFile();
    final file = await _getUsersFile();
    final contents = await file.readAsString();
    final List<dynamic> usersJson = jsonDecode(contents);
    return usersJson.map((json) => User.fromJson(json)).toList();
  }

  static Future<User?> authenticate(String username, String password) async {
    try {
      final users = await _loadUsers();
      for (final user in users) {
        if ((user.username == username || user.email == username) &&
            user.password == password) {
          return user;
        }
      }
      return null;
    } catch (e) {
      print('Authentication error: $e');
      return null;
    }
  }

  static Future<bool> registerUser(User user) async {
    try {
      final users = await _loadUsers();

      // Check if username or email already exists
      for (final existingUser in users) {
        if (existingUser.username == user.username ||
            existingUser.email == user.email) {
          return false;
        }
      }

      users.add(user);
      final file = await _getUsersFile();
      final usersJson = users.map((user) => user.toJson()).toList();
      await file.writeAsString(jsonEncode(usersJson));
      return true;
    } catch (e) {
      print('Registration error: $e');
      return false;
    }
  }
}
