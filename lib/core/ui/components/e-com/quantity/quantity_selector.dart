import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onAddToCart;
  final bool isLoading;
  final double sizeFactor;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    required this.onAddToCart,
    this.isLoading = false,
    this.sizeFactor = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    if (quantity == 0) {
      return _buildAddToCartButton(context);
    }

    return _buildQuantityControls(context);
  }

  Widget _buildAddToCartButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onAddToCart,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r * sizeFactor),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 20.w * sizeFactor,
                height: 20.h * sizeFactor,
                // Removed CircularProgressIndicator - shows nothing during loading
              )
            : Text(
                'Add to Cart',
                style: AppTextStyles.button(context).copyWith(
                  fontSize: 14.sp * sizeFactor,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  Widget _buildQuantityControls(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r * sizeFactor),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildControlButton(
            icon: quantity == 1 ? Icons.delete : Icons.remove,
            onTap: onDecrement,
            isDelete: quantity == 1,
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
    bool isDelete = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6.r * sizeFactor),
      child: Container(
        width: 28.w * sizeFactor,
        height: 28.h * sizeFactor,
        decoration: BoxDecoration(
          color: isDelete ? AppColors.error : AppColors.primary,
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
