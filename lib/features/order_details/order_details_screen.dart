// order_details_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/ui/components/appBar/app_bar.dart';
import '../../core/ui/components/button/custom_button.dart';
import '../../core/ui/components/drawer/custom_drawer.dart';
import '../../core/ui/constants/app_colors.dart';
import 'order_details_provider.dart';
import 'order_details_widget.dart';

class OrderDetailsScreen extends StatefulWidget {
  final String orderId;
  final double orderTotal; // Add this parameter

  const OrderDetailsScreen(
      {required this.orderId,
      required this.orderTotal, // Add this parameter
      super.key});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  @override
  void initState() {
    super.initState();

    // Use addPostFrameCallback to run after the build is complete
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<OrderDetailsProvider>(context, listen: false);
      provider.clear();
      provider.fetchOrderDetails(widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Order Details'),
      drawer: const CustomDrawer(),
      body: Column(
        children: [
          // Display order total at the top
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: AppColors.primary.withOpacity(0.1),
            child: Text(
              'Order Total: ₹${widget.orderTotal.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: OrderDetailsWidget(),
            ),
          ),
          // Add Delivery Button at the bottom using CustomButton
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(
              text: 'Collect Payment',
              onPressed: () {
                // Navigate to Delivery & Payment Screen with order total
                Navigator.pushNamed(
                  context,
                  '/delivery_payment',
                  arguments: {
                    'orderId': widget.orderId,
                    'orderTotal': widget.orderTotal, // Pass order total
                  },
                );
              },
              backgroundColor: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
