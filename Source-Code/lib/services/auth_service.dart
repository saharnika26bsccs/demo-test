import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuthUser {
  const AuthUser({
    required this.name,
    required this.email,
    required this.passwordHash,
    required this.salt,
  });

  final String name;
  final String email;
  final String passwordHash;
  final String salt;

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'passwordHash': passwordHash,
        'salt': salt,
      };

  factory AuthUser.fromJson(Map<String, dynamic> json) => AuthUser(
        name: json['name'] as String? ?? 'Friend',
        email: json['email'] as String? ?? '',
        passwordHash: json['passwordHash'] as String? ?? '',
        salt: json['salt'] as String? ?? '',
      );
}

class AuthResult {
  const AuthResult.success(this.user) : error = null;
  const AuthResult.failure(this.error) : user = null;

  final AuthUser? user;
  final String? error;

  bool get isSuccess => user != null;
}

class AuthService {
  static const _usersKey = 'laughlub_users';
  static const _sessionEmailKey = 'laughlub_session_email';

  /// Pure-Dart salted hash (FNV-1a 64-bit style, repeated rounds) so passwords
  /// are never stored in plain text without adding extra dependencies.
  static String _hashPassword(String password, String salt) {
    final input = '$salt:$password:laughlub';
    final bytes = utf8.encode(input);
    var hash = 0xcbf29ce484222325;
    for (var round = 0; round < 64; round++) {
      for (final b in bytes) {
        hash ^= (b + round) & 0xff;
        hash = (hash * 0x100000001b3) & 0x7fffffffffffffff;
      }
    }
    return hash.toRadixString(16).padLeft(16, '0');
  }

  static Future<List<AuthUser>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => AuthUser.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> _saveUsers(List<AuthUser> users) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(users.map((u) => u.toJson()).toList());
    await prefs.setString(_usersKey, encoded);
  }

  static Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final cleanName = name.trim();
    final cleanEmail = email.trim().toLowerCase();

    if (cleanName.isEmpty) {
      return const AuthResult.failure('Please enter your name.');
    }
    if (!cleanEmail.contains('@') || !cleanEmail.contains('.')) {
      return const AuthResult.failure('Please enter a valid email address.');
    }
    if (password.length < 6) {
      return const AuthResult.failure('Password must be at least 6 characters.');
    }

    final users = await _loadUsers();
    if (users.any((u) => u.email == cleanEmail)) {
      return const AuthResult.failure('An account with this email already exists.');
    }

    final salt = DateTime.now().microsecondsSinceEpoch.toRadixString(16);
    final user = AuthUser(
      name: cleanName,
      email: cleanEmail,
      passwordHash: _hashPassword(password, salt),
      salt: salt,
    );
    users.add(user);
    await _saveUsers(users);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionEmailKey, cleanEmail);

    return AuthResult.success(user);
  }

  static Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final users = await _loadUsers();

    AuthUser? match;
    for (final u in users) {
      if (u.email == cleanEmail) {
        match = u;
        break;
      }
    }

    if (match == null) {
      return const AuthResult.failure('No account found for that email.');
    }

    final computed = _hashPassword(password, match.salt);
    if (computed != match.passwordHash) {
      return const AuthResult.failure('Incorrect password. Please try again.');
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionEmailKey, match.email);

    return AuthResult.success(match);
  }

  static Future<AuthUser?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(_sessionEmailKey);
    if (email == null || email.isEmpty) return null;

    final users = await _loadUsers();
    for (final u in users) {
      if (u.email == email) return u;
    }
    return null;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionEmailKey);
  }
}
