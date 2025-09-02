import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/responsive_utils.dart';

void showCustomDialog(
  BuildContext context, {
  required String title,
  required String content,
  List<Widget>? actions,
}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title, style: AppTextStyles.headline2(context)),
      content: Text(content, style: AppTextStyles.bodyLarge(context)),
      actions: actions ??
          [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK',
                  style: AppTextStyles.bodyLarge(context)
                      .copyWith(color: AppColors.primary)),
            ),
          ],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      contentPadding: ResponsiveUtils.getPadding(context),
    ),
  );
}
