import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../features/auth/viewmodel/auth_provider.dart';
import '../../../data/local/shared_prefs.dart';
import '../../constants/app_colors.dart';
import '../../navigation/app_navigation_service.dart';
import '../../navigation/routes/routes.dart';
import 'footer/copyright_footer.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  Future<String?> _getDeliveryUserName() async {
    return await SharedPrefs.getUserName() ?? 'Guest';
  }

  void _logout(BuildContext context) async {
    // Use the provider's logout method
    await Provider.of<AuthProvider>(context, listen: false).logout();

    // Clear navigation stack and go to login
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.usernameLogin,
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          FutureBuilder<String?>(
            future: _getDeliveryUserName(),
            builder: (context, snapshot) {
              final deliveryUserName = snapshot.data ?? 'Guest';
              return DrawerHeader(
                decoration: const BoxDecoration(color: AppColors.primary),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.account_circle_outlined,
                          size: 30, color: AppColors.primary),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Hello, $deliveryUserName',
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              // Provider.of<TabIndexProvider>(context, listen: false).setIndex(0);
              AppNavigationService().switchTab(0); // Switch to Home tab
              Navigator.pop(context); // Close the drawer
            },
          ),
          // ListTile(
          //   leading: const Icon(Icons.shopping_bag),
          //   title: const Text('Products'),
          //   onTap: () {
          //     // Navigate to product list screen (you need to create this screen)
          //     Navigator.pop(context); // Close the drawer
          //     // Show a message that this feature is not implemented yet
          //     ScaffoldMessenger.of(context).showSnackBar(
          //       const SnackBar(content: Text('Products feature coming soon!')),
          //     );
          //   },
          // ),
          // ListTile(
          //   leading: const Icon(Icons.payment),
          //   title: const Text('Payment'),
          //   onTap: () {
          //     // Navigate to payment screen (you need to create this screen)
          //     Navigator.pop(context); // Close the drawer
          //     // Show a message that this feature is not implemented yet
          //     ScaffoldMessenger.of(context).showSnackBar(
          //       const SnackBar(
          //           content:
          //               Text('Please select an order first to make payment')),
          //     );
          //   },
          // ),
          ListTile(
            leading: const Icon(Icons.attach_money),
            title: const Text('Collection'),
            onTap: () {
              // Navigate to collection report screen
              Navigator.pop(context); // Close the drawer
              final authProvider =
                  Provider.of<AuthProvider>(context, listen: false);
              final deliveryBoyId = authProvider.user?.deliveryBoyId ?? '';
              Navigator.pushNamed(
                context,
                AppRoutes.collectionReport,
                arguments: {'deliveryBoyId': deliveryBoyId},
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.of(context, rootNavigator: true)
                  .pushNamed(AppRoutes.profile);
            },
          ),
          const SizedBox(height: 50),
          Container(
            margin: const EdgeInsets.all(40),
            child: ElevatedButton(
              onPressed: () => _logout(context),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(60, 60),
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Log Out',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
          ),
          const CopyrightFooter(),
        ],
      ),
    );
  }
}
