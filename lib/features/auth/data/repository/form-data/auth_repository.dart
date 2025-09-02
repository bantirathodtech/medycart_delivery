import 'package:universal_io/io.dart';

import '../../../../../core/api/custom/endpoints/api_endpoints.dart';
import '../../../../../core/api/shared/service/api_service.dart';
import '../../../../../core/data/local/shared_prefs.dart';
import '../../models/user_model.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();

  // 3. Update user profile
  /// Update profile returns updated UserModel
  Future<UserModel> updateProfile({
    required String userId,
    required String name,
    required String email,
    required String phone,
    required String areaId,
    String? imagePath,
  }) async {
    try {
      final fields = {
        'user_id': userId,
        'full_name': name,
        'email': email,
        'phone_number': phone,
        'area_id': areaId,
      };

      dynamic response;
      if (imagePath != null) {
        final file = File(imagePath);
        response = await _apiService.postWithFile(
          ApiEndpoints.updateProfileApi,
          fields,
          file,
          'image',
        );

        if (response['status'] == 'success' && response['image_url'] != null) {
          imagePath = response['image_url'];
        }
      } else {
        response = await _apiService.post(
          ApiEndpoints.updateProfileApi,
          fields,
          forceFormData: true,
        );
      }

      if (response['status'] != 'success') {
        throw Exception(response['message'] ?? 'Profile update failed');
      }

      return UserModel(
        deliveryBoyId: userId,
        email: email,
        name: name,
        phoneNumber: phone,
        areaId: areaId,
        // imageUrl: imagePath,
      );
    } catch (e) {
      rethrow;
    }
  }

  // 6. Login with username
  /// Handles authentication using username/email and password
  /// Returns UserModel on successful login
  Future<UserModel> loginWithUsername(String username, String password) async {
    try {
      // Make API call to login endpoint
      final response = await _apiService.post(
        ApiEndpoints.loginDeliveryBoyApi,
        {
          'username': username,
          'password': password,
        },
        forceFormData: true,
      );

      // DEBUG: Print response for troubleshooting
      print('Login API Response: $response');

      // CORRECTED: Check for 'delivery_boy_id' instead of 'id'
      // The API response contains 'delivery_boy_id' field, not 'id'
      if (response['delivery_boy_id'] != null) {
        // Parse response into UserModel object
        final user = UserModel.fromJson(response);

        // Save user data to persistent storage
        await Future.wait([
          SharedPrefs.setUserId(user.deliveryBoyId ?? ''),
          SharedPrefs.setUserEmail(user.email ?? ''),
          SharedPrefs.setUserName(user.name ?? ''),
          SharedPrefs.setUserPhone(user.phoneNumber ?? ''),
          SharedPrefs.setUserAreaId(user.areaId ?? ''),
          SharedPrefs.setLoggedIn(true),
        ]);

        print('Login successful for user: ${user.name}');
        return user;
      } else {
        // Handle login failure - no delivery_boy_id in response
        final errorMessage = response['message'] ?? 'Invalid credentials';
        print('Login failed: $errorMessage');
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('Login with username error: $e');
      throw Exception('Login error: $e');
    }
  }
}
