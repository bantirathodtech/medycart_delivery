import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../constants/app_colors.dart';
import '../../utils/responsive_utils.dart';

class ShimmerLoading extends StatelessWidget {
  final String layoutType; // 'grid', 'list', 'single'
  final int? itemCount;
  final double? height;
  final double? width;
  final double borderRadius;

  const ShimmerLoading({
    super.key,
    required this.layoutType,
    this.itemCount,
    this.height,
    this.width,
    this.borderRadius = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    final count = itemCount ?? (layoutType == 'single' ? 1 : 6);

    return Shimmer.fromColors(
      baseColor: AppColors.grey.withOpacity(0.3),
      highlightColor: AppColors.grey.withOpacity(0.1),
      period: const Duration(milliseconds: 1200),
      child: _buildLayout(context, count),
    );
  }

  Widget _buildLayout(BuildContext context, int count) {
    if (layoutType == 'single') {
      return _buildSingleShimmer(context);
    } else if (layoutType == 'list') {
      return _buildListShimmer(context, count);
    } else {
      return _buildGridShimmer(context, count);
    }
  }

  Widget _buildSingleShimmer(BuildContext context) {
    return Container(
      height: height ?? 200.h,
      width: width ?? double.infinity,
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(borderRadius.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }

  Widget _buildListShimmer(BuildContext context, int count) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: count,
      itemBuilder: (context, index) => Container(
        height: height ?? 100.h,
        margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridShimmer(BuildContext context, int count) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: ResponsiveUtils.getPadding(context),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ResponsiveUtils.getGridCrossAxisCount(context),
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 0.85,
      ),
      itemCount: count,
      itemBuilder: (context, index) => Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: ResponsiveUtils.getImageHeight(context, baseHeight: 120),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(borderRadius.r)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(8.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 16.h,
                      width: double.infinity,
                      color: Colors.white,
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      height: 14.h,
                      width: 100.w,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
