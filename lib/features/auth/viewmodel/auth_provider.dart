// lib/feature_mvvm/auth/viewmodel/auth_provider.dart
import 'package:flutter/material.dart';

import '../../../core/data/local/shared_prefs.dart';
import '../data/models/user_model.dart';
import '../data/repository/form-data/auth_repository.dart';

/// Authentication state manager that handles user login, registration,
/// logout, and profile management using ChangeNotifier for state updates
class AuthProvider with ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository();
  UserModel? _user; // Current user data (runtime state)
  bool _isLoading = false; // Loading state for async operations
  String? _errorMessage; // Latest error message, if any

  // --- Public Getters ---

  /// Returns the current user model (null if not logged in)
  UserModel? get user => _user;

  /// Returns true if an authentication operation is in progress
  bool get isLoading => _isLoading;

  /// Returns the latest error message from authentication operations
  String? get errorMessage => _errorMessage;

  /// Returns true if a user is currently logged in (runtime state check)
  /// This is the primary source of truth for login status
  bool get isLoggedIn => _user != null;

  /// Checks login status from persistent storage (for app startup only)
  /// Use isLoggedIn for runtime checks, this is for persistence verification
  Future<bool> isLoggedInPersistent() async {
    return await SharedPrefs.isLoggedIn();
  }

  /// Saves user data to persistent storage (SharedPreferences)
  /// This should be called after successful login/registration
  Future<void> saveUserDataToPrefs(UserModel user) async {
    await SharedPrefs.setUserId(user.deliveryBoyId ?? '');
    await SharedPrefs.setUserEmail(user.email ?? '');
    await SharedPrefs.setUserName(user.name ?? '');
    await SharedPrefs.setUserPhone(user.phoneNumber ?? '');
    await SharedPrefs.setUserAreaId(user.areaId ?? '');
    // You can add areaDetails if required in your persistence layer
    await SharedPrefs.setLoggedIn(true);
  }

  /// Updates user profile information
  /// Supports optional image upload if imagePath is provided
  Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
    required String areaId,
    String? imagePath,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Check if user is logged in using runtime state
      if (_user == null || _user!.deliveryBoyId == null) {
        throw Exception('User not logged in');
      }

      // Update profile through repository
      final updatedUser = await _authRepository.updateProfile(
        userId: _user!.deliveryBoyId!, // Use runtime state, not storage
        name: name,
        email: email,
        phone: phone,
        areaId: areaId,
        imagePath: imagePath,
      );

      // Update runtime state and persist changes
      _user = updatedUser;
      await saveUserDataToPrefs(updatedUser);
      notifyListeners();
    } catch (e) {
      // Handle update errors
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Logs out the current user by clearing both runtime state and persistent storage
  Future<void> logout() async {
    // Clear runtime state first
    _user = null;

    // Clear persistent storage
    await Future.wait([
      SharedPrefs.setUserId(''),
      SharedPrefs.setUserEmail(''),
      SharedPrefs.setUserName(''),
      SharedPrefs.setUserPhone(''),
      SharedPrefs.setUserAreaId(''),
      SharedPrefs.setUserImageUrl(''),
      SharedPrefs.setLoggedIn(false),
    ]);

    notifyListeners(); // Notify widgets of logout
  }

  /// Refreshes user data from persistent storage
  /// Only used when runtime state is empty (app startup or state loss)
  Future<void> refreshUserData() async {
    if (_user == null) {
      final id = await SharedPrefs.getUserId();
      if (id != null && id.isNotEmpty) {
        // rebuild user model from persistent storage
        _user = UserModel(
          deliveryBoyId: id,
          email: await SharedPrefs.getUserEmail() ?? '',
          name: await SharedPrefs.getUserName() ?? '',
          phoneNumber: await SharedPrefs.getUserPhone() ?? '',
          areaId: await SharedPrefs.getUserAreaId() ?? '',
          // areaDetails if stored can be retrieved as well
        );
        notifyListeners();
      }
    }
  }

  /// Sets or clears the error message
  void setErrorMessage(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  /// Login method using username instead of email
  Future<void> loginWithUsername(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Call repository to perform actual login
      _user = await _authRepository.loginWithUsername(username, password);

      // Save user data to shared preferences
      await saveUserDataToPrefs(_user!);

      notifyListeners();
    } catch (e) {
      // Handle login errors
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

/// Extension methods for AuthProvider
extension AuthProviderExtension on AuthProvider {
  /// Manually sets the user data (for testing or special cases)
  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }
}
