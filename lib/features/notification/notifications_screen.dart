import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/ui/components/appBar/app_bar.dart';
import '../../core/ui/constants/app_colors.dart';
import '../../core/ui/constants/app_text_styles.dart';
import 'notification_provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  IconData _getIconForType(String type) {
    switch (type) {
      case 'delivery_status':
        return Icons.local_shipping;
      case 'offer':
        return Icons.local_offer;
      case 'order_placed':
        return Icons.shopping_cart;
      case 'shop_status':
        return Icons.store;
      default:
        return Icons.notifications;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Notifications'),
      body: Consumer<NotificationProvider>(
        builder: (context, notificationProvider, child) {
          final notifications = notificationProvider.notifications;
          if (notifications.isEmpty) {
            return Center(
              child: Text(
                'No notifications available',
                style: AppTextStyles.bodyLarge(context).copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            );
          }
          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return Card(
                color:
                    notification.isRead ? AppColors.lightGrey : AppColors.white,
                elevation: notification.isRead ? 1 : 3,
                margin: EdgeInsets.symmetric(vertical: 5.h),
                child: ListTile(
                  leading: Icon(
                    _getIconForType(notification.type),
                    color: notification.isRead
                        ? AppColors.textSecondary
                        : AppColors.primary,
                    size: 24.sp,
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  title: Text(
                    notification.title,
                    style: AppTextStyles.headline1(context).copyWith(
                      fontWeight: notification.isRead
                          ? FontWeight.normal
                          : FontWeight.bold,
                      color: notification.isRead
                          ? AppColors.textSecondary
                          : AppColors.black,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4.h),
                      Text(
                        notification.body,
                        style: AppTextStyles.bodyLarge(context).copyWith(
                          color: notification.isRead
                              ? AppColors.textSecondary
                              : AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        DateFormat('MMM dd, yyyy • hh:mm a')
                            .format(notification.timestamp),
                        style: AppTextStyles.caption(context).copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    if (!notification.isRead) {
                      notificationProvider
                          .markNotificationAsRead(notification.id);
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
