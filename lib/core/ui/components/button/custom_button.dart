import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/responsive_utils.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor; // New optional parameter
  final Color? foregroundColor; // Optional foreground color

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor, // Added as optional
    this.foregroundColor, // Added as optional
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ??
            AppColors.primary, // Use provided color or default
        foregroundColor:
            foregroundColor ?? Colors.white, // Use provided color or default
        minimumSize: Size(double.infinity, ResponsiveUtils.getFontSize(36)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(text, style: AppTextStyles.button(context)),
    );
  }
}
