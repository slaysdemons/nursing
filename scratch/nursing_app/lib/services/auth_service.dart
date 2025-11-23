import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../utils/constants.dart';

class AuthService {
  // Hash de contraseña
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Registrar nuevo usuario (usando SharedPreferences en lugar de SQLite)
  Future<bool> register(String name, String email, String password) async {
    try {
      print('=== INICIO REGISTRO ===');
      print('Nombre: $name');
      print('Email: $email');

      final prefs = await SharedPreferences.getInstance();

      // Verificar si el email ya existe
      final existingUsers = prefs.getStringList('users') ?? [];
      for (var userJson in existingUsers) {
        final userData = json.decode(userJson);
        if (userData['email'] == email) {
          print('Error: El email ya está registrado');
          return false;
        }
      }

      // Crear nuevo usuario
      final user = {
        'id': DateTime.now().millisecondsSinceEpoch,
        'name': name,
        'email': email,
        'password_hash': _hashPassword(password),
        'created_at': DateTime.now().toIso8601String(),
      };

      // Guardar usuario
      existingUsers.add(json.encode(user));
      await prefs.setStringList('users', existingUsers);

      print('Usuario registrado exitosamente');
      print('=== FIN REGISTRO EXITOSO ===');
      return true;
    } catch (e, stackTrace) {
      print('=== ERROR EN REGISTRO ===');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      print('=== FIN ERROR ===');
      return false;
    }
  }

  // Iniciar sesión
  Future<User?> login(String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existingUsers = prefs.getStringList('users') ?? [];

      for (var userJson in existingUsers) {
        final userData = json.decode(userJson);
        if (userData['email'] == email &&
            userData['password_hash'] == _hashPassword(password)) {
          return User(
            id: userData['id'],
            name: userData['name'],
            email: userData['email'],
            passwordHash: userData['password_hash'],
            createdAt: DateTime.parse(userData['created_at']),
          );
        }
      }

      return null;
    } catch (e) {
      print('Error al iniciar sesión: $e');
      return null;
    }
  }

  // Guardar sesión
  Future<void> saveSession(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyIsLoggedIn, true);
    await prefs.setInt(AppConstants.keyUserId, user.id!);
    await prefs.setString(AppConstants.keyUserName, user.name);
  }

  // Cerrar sesión
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyIsLoggedIn, false);
    await prefs.remove(AppConstants.keyUserId);
    await prefs.remove(AppConstants.keyUserName);
  }

  // Verificar si hay sesión activa
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(AppConstants.keyIsLoggedIn) ?? false;
  }

  // Obtener ID de usuario actual
  Future<int?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(AppConstants.keyUserId);
  }

  // Obtener nombre de usuario actual
  Future<String?> getCurrentUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.keyUserName);
  }
}
