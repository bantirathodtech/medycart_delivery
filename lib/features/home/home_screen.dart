import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/ui/components/appBar/app_bar_toggle.dart';
import '../../core/ui/constants/app_colors.dart';
import '../../core/ui/utils/responsive_utils.dart';
import 'order_list_widget.dart';
import 'order_provider.dart'; // Add this import

class HomeScreen extends StatelessWidget {
  final String deliveryBoyId;
  const HomeScreen({required this.deliveryBoyId, super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure OrderProvider is initialized with OFF state
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBarToggle(deliveryBoyId: deliveryBoyId),
      // drawer: const CustomDrawer(),
      body: OrderListWidget(deliveryBoyId: deliveryBoyId),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(
          context,
          '/collection_report',
          arguments: {'deliveryBoyId': deliveryBoyId},
        ),
        label: Text(
          "Earnings",
          style: ResponsiveUtils.responsiveTextStyle(
            baseSize: 14,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        icon: Icon(
          Icons.attach_money,
          size: ResponsiveUtils.getIconSize(context),
          color: Colors.white,
        ),
        backgroundColor: AppColors.primary,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
