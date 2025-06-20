import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/core/theme/app_font_style.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key, required this.title, this.onTap});

  final String title;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor:
          Provider.of<UiProvider>(context).isDark
              ? AppColors.backgroundColorDark
              : AppColors.backgroundColor,
      surfaceTintColor:
          Provider.of<UiProvider>(context).isDark
              ? AppColors.backgroundColorDark
              : AppColors.backgroundColor,
      elevation: 0.05,
      shadowColor:
          Provider.of<UiProvider>(context).isDark
              ? AppColors.backgroundColor
              : AppColors.backgroundColorDark,

      title: Row(
        children: [
          CircleAvatar(backgroundImage: AssetImage("assets/Img/avatar.jpg")),
          SizedBox(width: 10.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Good Morning", style: AppTextStyles.bodyMedium(context)),
              Row(
                children: [
                  Text("Bilal Ali", style: AppTextStyles.bodyLarge(context)),
                ],
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {
            final uiProvider = Provider.of<UiProvider>(context, listen: false);
            uiProvider.changeTheme(!uiProvider.isDark); //
          },
          icon: Icon(
            Provider.of<UiProvider>(context).isDark
                ? Icons.wb_sunny
                : Icons.dark_mode,
            color: AppColors.subTitle,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize {
    // double bottomHeight = buttom?.preferredSize.height ?? 0.0;
    return Size.fromHeight(kToolbarHeight);
  }
}
