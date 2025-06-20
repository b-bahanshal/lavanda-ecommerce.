import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';

class CustomCategory extends StatelessWidget {
  const CustomCategory({
    required this.text,
    // required this.textcolor,
    required this.color,
    required this.onTap,
    super.key,
    this.imageUrl,
  });

  final String text;
  // final Color textcolor;
  final Color color;
  final VoidCallback onTap;
  final String? imageUrl; // Now accepts network image URL

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      highlightColor: Colors.transparent, // إزالة التأثير عند الضغط
      splashColor: Colors.transparent,
      child: Column(
        children: [
          Container(
            width: 55.w,
            height: 55.h,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              // borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: AppColors.background, width: 1.5),
              shape: BoxShape.circle,
              // color: AppColors.background,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child:
                  imageUrl != null
                      ? CachedNetworkImage(
                        imageUrl: imageUrl!,
                        fit: BoxFit.cover,
                        placeholder:
                            (context, url) => Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color:
                                    Provider.of<UiProvider>(
                                          context,
                                          listen: false,
                                        ).isDark
                                        ? AppColors.text
                                        : AppColors.title,
                              ),
                            ),
                        errorWidget:
                            (context, url, error) => Icon(
                              Icons.image_not_supported,
                              color: AppColors.subTitle,
                            ),
                      )
                      : Center(
                        child: Icon(
                          Icons.image_outlined,
                          size: 40.sp,
                          color: AppColors.subTitle,
                        ),
                      ),
            ),
          ),
          // Text(text, style: TextStyle(fontSize: 13.sp)),
        ],
      ),
    );
  }
}
