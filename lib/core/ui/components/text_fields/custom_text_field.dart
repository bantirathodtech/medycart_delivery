import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon; // ADD THIS
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.hintText,
    this.keyboardType,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixIcon, // ADD THIS
    this.validator,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white.withOpacity(0.8),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon, // ADD THIS
        labelStyle: AppTextStyles.bodyMedium(context),
        hintStyle: AppTextStyles.bodyMedium(context)?.copyWith(
          color: Colors.grey,
        ),
      ),
      style: AppTextStyles.bodyLarge(context),
    );
  }
}
