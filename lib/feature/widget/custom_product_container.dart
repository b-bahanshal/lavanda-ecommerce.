import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:store/core/theme/app_colors.dart';
import 'package:store/core/theme/app_font_style.dart';
import 'package:store/feature/model/dark_mode_provider.dart';

class CustomProductContainer extends StatelessWidget {
  const CustomProductContainer({
    super.key,
    required this.productName,
    required this.price,
    required this.onTap,
    this.imageUrl, // Changed from Image? to String for network images
    this.isFavorite = false,
    this.onFavoriteTap,
    this.stock,
    this.rating = 4.9, // Added rating parameter
  });

  final String productName;
  final double price;
  final String? imageUrl; // Now accepts network image URL
  final void Function()? onTap;
  final bool isFavorite;
  final void Function()? onFavoriteTap;
  final double rating;
  final int? stock;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: Container(
        // margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color:
              Provider.of<UiProvider>(context, listen: false).isDark
                  ? AppColors.backgroundColorDark
                  : AppColors.backgroundColor,
          // boxShadow: [
          //   BoxShadow(
          //     color:
          //         Provider.of<UiProvider>(context, listen: false).isDark
          //             ? AppColors.backgroundColor
          //             : AppColors.backgroundColorDark,
          //     blurRadius: 6.r,
          //     blurStyle: BlurStyle.outer,
          //     offset: Offset(0, 3),
          //   ),
          // ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image Container
                Container(
                  width: double.infinity,
                  height: 150.h,
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color:
                        Provider.of<UiProvider>(context, listen: false).isDark
                            ? AppColors.background.withOpacity(0.5)
                            : AppColors.background,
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
                SizedBox(height: 10.h),
                // Product Name and Rating
                Expanded(
                  child: Text(
                    productName,
                    style: AppTextStyles.bodyLarge(context),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          IconlyBold.star,
                          color:
                              Provider.of<UiProvider>(
                                    context,
                                    listen: false,
                                  ).isDark
                                  ? AppColors.backgroundColor
                                  : AppColors.title,
                          size: 16.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          rating.toStringAsFixed(1), // Show 1 decimal place
                          style: AppTextStyles.bodySmall(context),
                        ),
                      ],
                    ),
                    Text(" | "),
                    Container(
                      width: 85.w,
                      height: 20.h,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color:
                              Provider.of<UiProvider>(
                                    context,
                                    listen: false,
                                  ).isDark
                                  ? AppColors.background
                                  : Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(7),
                        color:
                            Provider.of<UiProvider>(
                                  context,
                                  listen: false,
                                ).isDark
                                ? AppColors.backgroundColorDark
                                : AppColors.background,
                      ),

                      child: Text(
                        "${stock} available",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.subTitle,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
                // Product Price
                Text(
                  "\$${price.toStringAsFixed(2)}", // Format price to 2 decimal places
                  style: AppTextStyles.bodyMedium(context),
                ),
              ],
            ),
            // Favorite Heart Button
            // Visibility(
            //   visible: isFavorite == true,
            //   child:
            Positioned(
              top: 8.h,
              right: 8.w,
              child: InkWell(
                onTap: onFavoriteTap,
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  width: 30.w,
                  height: 30.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.title,
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.black.withOpacity(0.1),
                    //     blurRadius: 4.r,
                    //     offset: Offset(0, 2),
                    //   ),
                    // ],
                  ),
                  child:
                      isFavorite
                          ? Icon(
                            IconlyBold.heart,

                            color:
                                isFavorite ? AppColors.text : AppColors.title,
                            size: 18.sp,
                          )
                          : Icon(
                            IconlyLight.heart,
                            color:
                                isFavorite ? AppColors.title : AppColors.text,
                            size: 18.sp,
                          ),
                ),
              ),
            ),
            // ),
          ],
        ),
      ),
    );
  }
}
