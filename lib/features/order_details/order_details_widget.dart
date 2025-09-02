import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/ui/constants/app_colors.dart';
import '../../core/ui/utils/responsive_utils.dart';
import 'order_details_provider.dart';

class OrderDetailsWidget extends StatelessWidget {
  const OrderDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderDetailsProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.error != null) {
          return Center(
            child: Text(
              'Error: ${provider.error!}',
              style: ResponsiveUtils.responsiveTextStyle(
                baseSize: 16,
                color: AppColors.error,
              ),
            ),
          );
        }

        if (provider.orderItems.isEmpty) {
          return Center(
            child: Text(
              'No order items found',
              style: ResponsiveUtils.responsiveTextStyle(
                baseSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: ResponsiveUtils.getPadding(context),
          itemCount: provider.orderItems.length,
          itemBuilder: (context, index) {
            final item = provider.orderItems[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              color: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.productName,
                            style: ResponsiveUtils.responsiveTextStyle(
                              baseSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Shop: ${item.medicalShopName}",
                            style: ResponsiveUtils.responsiveTextStyle(
                              baseSize: 13,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            "Seller: ${item.sellerName}",
                            style: ResponsiveUtils.responsiveTextStyle(
                              baseSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            "Item ID: ${item.orderItemId}",
                            style: ResponsiveUtils.responsiveTextStyle(
                              baseSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Quantity + Price
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Qty: ${item.quantity}",
                          style: ResponsiveUtils.responsiveTextStyle(
                            baseSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "₹${item.price.toStringAsFixed(2)}",
                          style: ResponsiveUtils.responsiveTextStyle(
                            baseSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
