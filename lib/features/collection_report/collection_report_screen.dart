import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/ui/components/appBar/app_bar.dart';
import '../../core/ui/components/drawer/custom_drawer.dart';
import '../../core/ui/constants/app_colors.dart';
import 'collection_report_provider.dart';

class CollectionReportScreen extends StatefulWidget {
  final String deliveryBoyId;

  const CollectionReportScreen({required this.deliveryBoyId, super.key});

  @override
  State<CollectionReportScreen> createState() => _CollectionReportScreenState();
}

class _CollectionReportScreenState extends State<CollectionReportScreen> {
  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _fetchReport();
  }

  void _fetchReport() {
    final provider =
        Provider.of<CollectionReportProvider>(context, listen: false);
    final formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);
    provider.fetchReports(widget.deliveryBoyId, formattedDate);
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
      _fetchReport();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Daily Earnings'),
      drawer: const CustomDrawer(),
      body: Consumer<CollectionReportProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              // Date Selection
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.grey[100],
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 20,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      DateFormat('EEE, MMM dd yyyy').format(selectedDate),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => _selectDate(context),
                      icon: const Icon(
                        Icons.edit,
                        size: 20,
                        color: AppColors.primary,
                      ),
                      tooltip: 'Change Date',
                    ),
                  ],
                ),
              ),

              // Summary Card
              // Summary Card - Full width version
              if (provider.summary != null)
                Container(
                  width: double.infinity, // This makes it full width
                  padding: const EdgeInsets.all(16),
                  color: Colors.green[50],
                  child: Column(
                    children: [
                      Text(
                        'Total Collected',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.green[800],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '₹${provider.summary!.totalCollectedAmount.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.green[800],
                        ),
                      ),
                    ],
                  ),
                ),

              // Orders List Header
              Container(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                color: Colors.grey[50],
                child: const Row(
                  children: [
                    Text(
                      'Order Collections',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              // Orders List
              Expanded(
                child: provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : provider.error != null
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                provider.error!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                          )
                        : provider.reports.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.receipt_long,
                                        size: 48, color: Colors.grey),
                                    const SizedBox(height: 16),
                                    const Text(
                                      'No collections found',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text(
                                      'for ${DateFormat('MMM dd, yyyy').format(selectedDate)}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.only(bottom: 16),
                                itemCount: provider.reports.length,
                                itemBuilder: (context, index) {
                                  final report = provider.reports[index];
                                  return Container(
                                    margin:
                                        const EdgeInsets.fromLTRB(16, 4, 16, 4),
                                    decoration: BoxDecoration(
                                      border:
                                          Border.all(color: Colors.grey[200]!),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: ListTile(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 16),
                                      leading: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.blue[50],
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(Icons.receipt,
                                            size: 20, color: Colors.blue),
                                      ),
                                      title: Text(
                                        'Order #${report.orderId}',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      subtitle: Text(
                                        DateFormat('MMM dd, yyyy').format(
                                            DateTime.parse(
                                                report.selectedDate)),
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                      trailing: Text(
                                        '₹${report.collectedAmount.toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.green,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
              ),
            ],
          );
        },
      ),
    );
  }
}
