import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:knot_iq/core/ui/extensions.dart';
import 'package:knot_iq/l10n/app_localizations.dart';
import 'package:knot_iq/utils/colors.dart';

class OverviewCardWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String currentValue;
  final String totalValue;
  const OverviewCardWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.currentValue,
    required this.totalValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6.r),
                decoration: BoxDecoration(
                  color: Appcolors.grey1Color,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: SvgPicture.asset(
                  icon,
                  height: 20.h,
                  width: 20.w,
                  color: Appcolors.blackColor,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Appcolors.blackColor,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),
          Row(
            children: [
              Text(
                "${AppLocalizations.of(context)!.currencySymbol}$currentValue",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Text(
                "/${AppLocalizations.of(context)!.currencySymbol}$totalValue",
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
