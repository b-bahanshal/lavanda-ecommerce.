import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:store/core/theme/app_colors.dart';
import 'package:store/feature/model/dark_mode_provider.dart';

class CustomCartProductContainer extends StatelessWidget {
  const CustomCartProductContainer({
    super.key,
    required this.productName,
    required this.brandName,
    required this.price,
    required this.onTap,
    this.imageUrl,
    this.isFavorite = false,
    this.onFavoriteTap,
    this.rating = 4.9,
    this.quantity = 1,
  });

  final String productName;
  final double price;
  final String? imageUrl;
  final String brandName;
  final VoidCallback? onTap;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final double rating;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: _buildCartItem(context),
    );
  }

  Widget _buildCartItem(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      width: double.infinity,
      decoration: BoxDecoration(
        color:
            Provider.of<UiProvider>(context, listen: false).isDark
                ? AppColors.backgroundColorDark
                : AppColors.backgroundColor,
        border: Border(
          bottom: BorderSide(
            color:
                Provider.of<UiProvider>(context, listen: false).isDark
                    ? AppColors.backgroundColor
                    : AppColors.title,
            width: 0.1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProductImage(
            Provider.of<UiProvider>(context, listen: false).isDark
                ? AppColors.backgroundColorDark
                : AppColors.backgroundColor,
            Provider.of<UiProvider>(context, listen: false).isDark
                ? AppColors.background
                : Colors.transparent,
          ),
          SizedBox(width: 20.w),
          _buildProductDetails(context),
        ],
      ),
    );
  }

  Widget _buildProductImage(Color color, Color borderColor) {
    return Container(
      width: 100.w,
      height: 90.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: borderColor, width: 1),
        color: color,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child:
            imageUrl != null ? _buildNetworkImage() : _buildPlaceholderIcon(),
      ),
    );
  }

  Widget _buildNetworkImage() {
    return CachedNetworkImage(
      imageUrl: imageUrl!,
      fit: BoxFit.cover,
      placeholder:
          (context, url) => Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.title,
            ),
          ),
      errorWidget:
          (context, url, error) =>
              Icon(Icons.image_not_supported, color: AppColors.subTitle),
    );
  }

  Widget _buildPlaceholderIcon() {
    return Center(
      child: Icon(Icons.image_outlined, size: 40.sp, color: AppColors.subTitle),
    );
  }

  Widget _buildProductDetails(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildProductName(),
          SizedBox(height: 5.h),
          _buildBrandName(),
          SizedBox(height: 10.h),
          _buildPriceAndQuantityControls(),
        ],
      ),
    );
  }

  Widget _buildProductName() {
    return Text(
      productName,
      style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.normal),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildPriceAndQuantityControls() {
    return _buildPriceText();
  }

  Widget _buildBrandName() {
    return Row(
      children: [
        Icon(IconlyLight.category, size: 15),
        SizedBox(width: 5.w),
        Text(
          brandName,
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.subTitle,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceText() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Qty : $quantity",
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.subTitle,
            fontWeight: FontWeight.normal,
          ),
        ),
        Text(
          "\$${price.toStringAsFixed(2)}",
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
