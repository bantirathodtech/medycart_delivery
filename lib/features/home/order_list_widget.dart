import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/loading/shimmer_effects/shimmer_listview_default/shimmer_listview_default.dart';
import '../../core/ui/constants/app_colors.dart';
import '../../core/ui/constants/app_strings.dart';
import '../../core/ui/utils/responsive_utils.dart';
import 'order_provider.dart';

class OrderListWidget extends StatelessWidget {
  final String deliveryBoyId;

  const OrderListWidget({required this.deliveryBoyId, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return ShimmerListViewDefault(
            isLoading: true,
            itemCount: 12,
            child: const SizedBox.shrink(),
          );
        }

        if (!provider.isOn) {
          return Center(
            child: Text(
              "Switch ON to get orders",
              style: ResponsiveUtils.responsiveTextStyle(
                baseSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
          );
        }

        if (provider.error != null) {
          return Center(
            child: Text(
              provider.error!,
              style: ResponsiveUtils.responsiveTextStyle(
                baseSize: 16,
                color: AppColors.error,
              ),
            ),
          );
        }

        if (provider.orders.isEmpty) {
          return Center(
            child: Text(
              AppStrings.noOrders,
              style: ResponsiveUtils.responsiveTextStyle(
                baseSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: ResponsiveUtils.getPadding(context),
          itemCount: provider.orders.length,
          itemBuilder: (context, index) {
            final order = provider.orders[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              color: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: InkWell(
                onTap: () {
                  // Navigate to order details screen with order total
                  Navigator.pushNamed(
                    context,
                    '/order_details',
                    arguments: {
                      'orderId': order.orderId,
                      'orderTotal': order.orderValue, // Pass order total
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Order Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Order #${order.orderId}",
                              style: ResponsiveUtils.responsiveTextStyle(
                                baseSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Customer: ${order.customerName}",
                              style: ResponsiveUtils.responsiveTextStyle(
                                baseSize: 13,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              "Phone: ${order.phone}",
                              style: ResponsiveUtils.responsiveTextStyle(
                                baseSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            Text(
                              "Address: ${order.address}",
                              style: ResponsiveUtils.responsiveTextStyle(
                                baseSize: 13,
                                color: AppColors.textSecondary,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 8),

                      // Price + Payment Type
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "₹${order.orderValue.toStringAsFixed(2)}",
                            style: ResponsiveUtils.responsiveTextStyle(
                              baseSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: _getPaymentTypeColor(order.paymentType),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              _formatPaymentType(order.paymentType),
                              style: ResponsiveUtils.responsiveTextStyle(
                                baseSize: 11,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Color _getPaymentTypeColor(String paymentType) {
    final type = paymentType.toLowerCase();
    if (type.contains('cash')) {
      return AppColors.success;
    } else if (type.contains('online')) {
      return AppColors.primary;
    } else if (type.contains('card')) {
      return AppColors.accent;
    } else {
      return AppColors.grey;
    }
  }

  String _formatPaymentType(String paymentType) {
    if (paymentType.toLowerCase().contains('cash')) {
      return 'CASH';
    } else if (paymentType.toLowerCase().contains('online')) {
      return 'ONLINE';
    } else if (paymentType.toLowerCase().contains('card')) {
      return 'CARD';
    } else {
      return paymentType.toUpperCase();
    }
  }
}
