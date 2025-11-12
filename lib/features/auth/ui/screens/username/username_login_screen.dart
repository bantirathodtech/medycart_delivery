import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../core/api/shared/validate/validators.dart';
import '../../../../../core/states/helpers/provider_helper.dart';
import '../../../../../core/ui/components/button/custom_button.dart';
import '../../../../../core/ui/components/text_fields/custom_text_field.dart';
import '../../../../../core/ui/constants/app_colors.dart';
import '../../../../../core/ui/constants/app_strings.dart';
import '../../../../../core/ui/constants/app_text_styles.dart';
import '../../../../../core/ui/navigation/routes/routes.dart';
import '../../../../../core/ui/utils/responsive_utils.dart';
import '../../../viewmodel/auth_provider.dart';

class UsernameLoginScreen extends StatefulWidget {
  const UsernameLoginScreen({super.key});

  @override
  _UsernameLoginScreenState createState() => _UsernameLoginScreenState();
}

class _UsernameLoginScreenState extends State<UsernameLoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final isLoggedIn = await ProvidersHelper.auth(context, listen: false)
        .isLoggedInPersistent();

    if (isLoggedIn && mounted) {
      await ProvidersHelper.auth(context, listen: false).refreshUserData();
      // FIXED: Navigate to main instead of home_screen
      Navigator.pushReplacementNamed(context, AppRoutes.main);
    }
  }

  void _login() async {
    final authProvider = ProvidersHelper.auth(context);
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    // Clear previous errors
    authProvider.setErrorMessage(null);

    // Validate inputs
    if (username.isEmpty || password.isEmpty) {
      authProvider.setErrorMessage('Please enter username and password');
      return;
    }

    try {
      await authProvider.loginWithUsername(username, password);
      if (authProvider.user != null && mounted) {
        // FIXED: Navigate to main instead of home_screen
        Navigator.pushReplacementNamed(context, AppRoutes.main);
      }
    } catch (e) {
      if (mounted) {
        authProvider
            .setErrorMessage('Login failed. Please check your credentials.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: ResponsiveUtils.getPadding(context),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                      height: ResponsiveUtils.getImageHeight(context,
                          baseHeight: 60)),
                  Text(
                    'MedyCart Delivery App',
                    style: AppTextStyles.headline1(context).copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(
                      height: ResponsiveUtils.getImageHeight(context,
                          baseHeight: 32)),
                  Image.asset('assets/images/login.png',
                      height: ResponsiveUtils.getImageHeight(context,
                          baseHeight: 160)),
                  SizedBox(
                      height: ResponsiveUtils.getImageHeight(context,
                          baseHeight: 60)),
                  CustomTextField(
                    controller: _usernameController,
                    labelText: 'Username',
                    keyboardType:
                        TextInputType.text, // Allows both text and numbers
                    validator: Validators.validateUsername,
                  ),
                  SizedBox(height: 10.h),
                  CustomTextField(
                    controller: _passwordController,
                    labelText: 'Password',
                    obscureText: !_isPasswordVisible,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: () => setState(
                          () => _isPasswordVisible = !_isPasswordVisible),
                    ),
                    validator: Validators.validateUsernamePassword,
                  ),
                  SizedBox(height: 20.h),
                  Consumer<AuthProvider>(
                    builder: (context, authProvider, child) =>
                        authProvider.isLoading
                            ? const CircularProgressIndicator()
                            : CustomButton(
                                text: AppStrings.login,
                                onPressed: _login,
                              ),
                  ),
                  if (Provider.of<AuthProvider>(context).errorMessage != null)
                    Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: Text(
                        Provider.of<AuthProvider>(context).errorMessage!,
                        style: TextStyle(color: AppColors.error),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
