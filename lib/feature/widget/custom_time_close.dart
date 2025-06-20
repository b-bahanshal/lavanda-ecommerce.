import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/core/theme/app_font_style.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';

class CustomTimeClose extends StatelessWidget {
  const CustomTimeClose({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "Closing in : ",
          style: TextStyle(color: AppColors.subTitle, fontSize: 12.sp),
        ),
        _buildContainer(
          Text("02", style: AppTextStyles.bodySmall(context)),
          context,
        ),
        SizedBox(child: Text(" : ")),
        _buildContainer(
          Text("12", style: AppTextStyles.bodySmall(context)),
          context,
        ),
        SizedBox(child: Text(" : ")),

        _buildContainer(
          Text("56", style: AppTextStyles.bodySmall(context)),
          context,
        ),
      ],
    );
  }

  Widget _buildContainer(Widget child, BuildContext context) {
    return Container(
      width: 22.w,
      height: 20.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color:
              Provider.of<UiProvider>(context, listen: false).isDark
                  ? AppColors.background
                  : Colors.transparent,
        ),
        color:
            Provider.of<UiProvider>(context, listen: false).isDark
                ? AppColors.backgroundColorDark
                : AppColors.background,
      ),
      child: child,
    );
  }
}
