import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';

class QuantityControl extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback? onAddToCart; // Make this optional
  final double sizeFactor;

  const QuantityControl({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    this.onAddToCart, // Now optional
    this.sizeFactor = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 36.h * sizeFactor,
      child: quantity == 0 && onAddToCart != null
          ? _buildAddButton(context)
          : _buildQuantityControls(context),
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return ElevatedButton(
      onPressed: onAddToCart,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_shopping_cart, size: 16.sp * sizeFactor),
          SizedBox(width: 4.w * sizeFactor),
          Text(
            'ADD',
            style: AppTextStyles.button(context).copyWith(
              fontSize: 12.sp * sizeFactor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityControls(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Minus button - grayed out when quantity is 1 but still clickable
          _buildControlButton(
            icon: Icons.remove,
            onTap: onDecrement,
            isDisabled: quantity == 1,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w * sizeFactor),
            child: Text(
              quantity.toString(),
              style: AppTextStyles.bodyLarge(context).copyWith(
                fontSize: 14.sp * sizeFactor,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
          _buildControlButton(
            icon: Icons.add,
            onTap: onIncrement,
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onTap,
    bool isDisabled = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6.r * sizeFactor),
      child: Container(
        width: 28.w * sizeFactor,
        height: 28.h * sizeFactor,
        decoration: BoxDecoration(
          color: isDisabled ? AppColors.grey : AppColors.primary,
          borderRadius: BorderRadius.circular(6.r * sizeFactor),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 16.sp * sizeFactor,
        ),
      ),
    );
  }
}
