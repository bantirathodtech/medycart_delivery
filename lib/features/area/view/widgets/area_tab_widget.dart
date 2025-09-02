// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/constants/app_colors.dart';
// import '../../../../core/constants/app_text_styles.dart';
// import '../../../../core/helpers/provider_helper.dart';
// import '../../data/model/area_model.dart';
//
// class AreaTabWidget extends StatelessWidget {
//   final bool isTop;
//
//   const AreaTabWidget({super.key, required this.isTop});
//
//   @override
//   Widget build(BuildContext context) {
//     // final areaProvider = Provider.of<AreaProvider>(context);
//     final areaProvider = Providers.area(context);
//     if (areaProvider.isLoading) {
//       return SizedBox(
//         height: 40.h,
//         child: const Center(child: CircularProgressIndicator()),
//       );
//     }
//
//     if (areaProvider.error != null) {
//       return Center(
//         child: Text(
//           areaProvider.error!,
//           style:
//               AppTextStyles.bodyText1(context).copyWith(color: AppColors.error),
//         ),
//       );
//     }
//
//     return SizedBox(
//       height: 40.h,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           children: areaProvider.areas.map((AreaModel area) {
//             final isSelected = areaProvider.selectedArea?.areaId == area.areaId;
//             return Padding(
//               padding: EdgeInsets.symmetric(horizontal: 5.w),
//               child: GestureDetector(
//                 onTap: () => areaProvider.selectArea(area),
//                 child: Container(
//                   padding:
//                       EdgeInsets.symmetric(vertical: 0.h, horizontal: 10.w),
//                   decoration: BoxDecoration(
//                     color: isSelected
//                         ? AppColors.primary
//                         : AppColors.grey.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(8.r),
//                     border: Border.all(
//                       color: isSelected ? AppColors.primary : AppColors.grey,
//                       width: 1,
//                     ),
//                   ),
//                   child: Text(
//                     area.areaName ?? 'Unknown',
//                     style: AppTextStyles.bodyText1(context).copyWith(
//                       color: isSelected ? Colors.white : AppColors.textPrimary,
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }
