import 'dart:convert';
import '../../core/constants/api_constants.dart';
import '../../core/services/api_service.dart';
import '../../core/services/storage_service.dart';
import '../models/user_model.dart';

class AuthRepository {
  final ApiService _apiService;
  final StorageService _storageService;

  AuthRepository(this._apiService, this._storageService);

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.userLogin,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final token = data['access_token'] ?? data['token'] ?? data['data']?['token'] ?? data['data']?['access_token'] ?? '';
        final userData = data['user'] ?? data['data']?['user'] ?? data['data'];

        if (token.isNotEmpty) {
          await _storageService.saveToken(token);
        }

        if (userData != null) {
          await _storageService.saveUserData(jsonEncode(userData));
          
          return {
            'success': true,
            'token': token,
            'user': UserModel.fromJson(userData),
          };
        }
      }

      return {
        'success': false,
        'message': 'Login failed - Invalid response',
      };
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String gender,
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.userRegister,
        data: {
          'name': name,
          'email': email,
          'gender': gender,
          'phone': phone,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        final userData = data['user'] ?? data['data'];

        return {
          'success': true,
          'user': UserModel.fromJson(userData),
        };
      }

      return {
        'success': false,
        'message': 'Registration failed',
      };
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  Future<void> logout() async {
    await _storageService.clearAll();
  }

  bool isLoggedIn() {
    return _storageService.hasToken() || _storageService.getUserData() != null;
  }

  UserModel? getCurrentUser() {
    final userData = _storageService.getUserData();
    if (userData != null) {
      try {
        return UserModel.fromJson(jsonDecode(userData));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  String? getToken() {
    return _storageService.getToken();
  }
}