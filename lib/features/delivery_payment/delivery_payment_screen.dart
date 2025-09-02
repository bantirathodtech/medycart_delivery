// delivery_payment_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/ui/components/appBar/app_bar.dart';
import '../../core/ui/components/button/custom_button.dart';
import '../../core/ui/components/drawer/custom_drawer.dart';
import '../../core/ui/components/text_fields/custom_text_field.dart';
import 'delivery_payment_provider.dart';

class DeliveryPaymentScreen extends StatefulWidget {
  final String orderId;
  final double orderTotal; // Add this parameter

  const DeliveryPaymentScreen(
      {required this.orderId,
      required this.orderTotal, // Add this parameter
      super.key});

  @override
  State<DeliveryPaymentScreen> createState() => _DeliveryPaymentScreenState();
}

class _DeliveryPaymentScreenState extends State<DeliveryPaymentScreen> {
  final _amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Pre-fill the amount field with the order total
    _amountController.text = widget.orderTotal.toStringAsFixed(2);
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Delivery & Payment'),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<DeliveryPaymentProvider>(
          builder: (context, provider, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Display Order ID
                Text(
                  'Order ID: ${widget.orderId}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                // Display Amount to Collect
                Text(
                  'Amount to Collect: ₹${widget.orderTotal.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  controller: _amountController,
                  labelText: 'Amount Collected',
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*\.?\d{0,2}')),
                  ],
                  prefixIcon: const Icon(Icons.currency_rupee),
                ),
                const SizedBox(height: 20),

                provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : CustomButton(
                        text: 'Mark Delivered & Paid',
                        onPressed: () {
                          final amountText = _amountController.text.trim();
                          final amount = double.tryParse(amountText);
                          if (amount == null || amount <= 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Enter valid amount')),
                            );
                            return;
                          }
                          provider.payAndDeliver(widget.orderId, amount);
                        },
                        backgroundColor: Colors.green,
                      ),

                if (provider.error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      provider.error!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  ),

                if (provider.isSuccess)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      'Order marked as Delivered & Paid successfully!',
                      style: TextStyle(
                        color: Colors.green[700],
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
