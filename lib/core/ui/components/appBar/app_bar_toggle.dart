// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../core/constants/app_colors.dart';
// import '../../../core/utils/responsive_utils.dart';
// import '../../../features/home/order_provider.dart';
//
// class AppBarToggle extends StatelessWidget implements PreferredSizeWidget {
//   final String deliveryBoyId;
//
//   const AppBarToggle({
//     super.key,
//     required this.deliveryBoyId,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       backgroundColor: AppColors.primary,
//       centerTitle: true,
//       iconTheme: const IconThemeData(color: AppColors.white),
//       elevation: 0,
//       title: Consumer<OrderProvider>(
//         builder: (context, provider, _) => Container(
//           padding: const EdgeInsets.symmetric(
//             horizontal: 14,
//             vertical: 2, // 👈 reduced height
//           ),
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.2),
//             borderRadius: BorderRadius.circular(20), // 👈 oval pill shape
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 "OFF",
//                 style: ResponsiveUtils.responsiveTextStyle(
//                   baseSize: 13,
//                   // CHANGED: Highlight "OFF" text when switch is OFF
//                   color: provider.isOn ? Colors.white70 : Colors.white,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               Switch(
//                 materialTapTargetSize: MaterialTapTargetSize
//                     .shrinkWrap, // 👈 reduces extra padding
//                 // CHANGED: Starts with value = false (OFF position)
//                 value: provider.isOn,
//                 onChanged: (val) => provider.toggleSwitch(val, deliveryBoyId),
//                 activeColor: AppColors.accent,
//                 activeTrackColor: Colors.white.withOpacity(0.7),
//                 inactiveThumbColor: AppColors.grey,
//                 inactiveTrackColor: Colors.white24,
//               ),
//               Text(
//                 "ON",
//                 style: ResponsiveUtils.responsiveTextStyle(
//                   baseSize: 13,
//                   // CHANGED: Highlight "ON" text when switch is ON
//                   color: provider.isOn ? Colors.white : Colors.white70,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../features/auth/viewmodel/auth_provider.dart';
import '../../../../features/home/order_provider.dart';
import '../../constants/app_colors.dart';
import '../../utils/responsive_utils.dart';

class AppBarToggle extends StatelessWidget implements PreferredSizeWidget {
  final String deliveryBoyId;

  const AppBarToggle({
    super.key,
    required this.deliveryBoyId,
  });

  void _logout(BuildContext context) async {
    // Use the provider's logout method
    await Provider.of<AuthProvider>(context, listen: false).logout();

    // Clear navigation stack and go to login
    Navigator.of(context).pushNamedAndRemoveUntil(
      '/username-login',
      (Route<dynamic> route) => false,
    );
  }

  void _navigateToProfile(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pushNamed('/profile');
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      centerTitle: true,
      iconTheme: const IconThemeData(color: AppColors.white),
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.only(left: 4),
        child: IconButton(
          icon: const Icon(Icons.person, size: 30, color: AppColors.white),
          onPressed: () => _navigateToProfile(context),
          tooltip: 'Profile',
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 4),
          child: IconButton(
            icon: const Icon(Icons.logout, size: 30, color: AppColors.white),
            onPressed: () => _logout(context),
            tooltip: 'Logout',
          ),
        ),
      ],
      title: Consumer<OrderProvider>(
        builder: (context, provider, _) => Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 2, // 👈 reduced height
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20), // 👈 oval pill shape
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "OFF",
                style: ResponsiveUtils.responsiveTextStyle(
                  baseSize: 13,
                  // CHANGED: Highlight "OFF" text when switch is OFF
                  color: provider.isOn ? Colors.white70 : Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Switch(
                materialTapTargetSize: MaterialTapTargetSize
                    .shrinkWrap, // 👈 reduces extra padding
                // CHANGED: Starts with value = false (OFF position)
                value: provider.isOn,
                onChanged: (val) => provider.toggleSwitch(val, deliveryBoyId),
                activeThumbColor: AppColors.accent,
                activeTrackColor: Colors.white.withOpacity(0.7),
                inactiveThumbColor: AppColors.grey,
                inactiveTrackColor: Colors.white24,
              ),
              Text(
                "ON",
                style: ResponsiveUtils.responsiveTextStyle(
                  baseSize: 13,
                  // CHANGED: Highlight "ON" text when switch is ON
                  color: provider.isOn ? Colors.white : Colors.white70,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
