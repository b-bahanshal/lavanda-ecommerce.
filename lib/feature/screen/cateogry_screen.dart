import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';
import 'package:lavanda/feature/model/product_provider.dart';
import 'package:lavanda/feature/model/wish_list_provider.dart';
import 'package:lavanda/feature/screen/product_details_screen.dart';
import 'package:lavanda/feature/widget/custom_product_container.dart';

class CateogryScreen extends StatefulWidget {
  final String category; // معلمة لتحديد الفئة

  const CateogryScreen({super.key, required this.category});

  @override
  State<CateogryScreen> createState() => _CateogryScreenState();
}

class _CateogryScreenState extends State<CateogryScreen> {
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final wishlist = Provider.of<WishlistProvider>(context);

    // تصفية المنتجات حسب الفئة من ProductProvider
    final filteredProducts = productProvider.getProductsByCategory(
      widget.category,
    );

    return Scaffold(
      appBar: AppBar(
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
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 25.w,
            height: 25.h,
            margin: EdgeInsets.only(left: 20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  Provider.of<UiProvider>(context, listen: false).isDark
                      ? AppColors.backgroundColorDark
                      : AppColors.backgroundColor.withOpacity(0.8),
              border: Border.all(
                color:
                    Provider.of<UiProvider>(context, listen: false).isDark
                        ? AppColors.backgroundColor
                        : AppColors.title.withOpacity(0.5),
                width: 0.5,
              ),
            ),
            child: Icon(
              Icons.arrow_back,
              size: 20,
              color:
                  Provider.of<UiProvider>(context, listen: false).isDark
                      ? AppColors.backgroundColor
                      : AppColors.backgroundColorDark,
            ),
          ),
        ),

        title: Text(
          widget.category.toUpperCase(),
          style: TextStyle(
            fontSize: 18.sp,
            // fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true, // عرض اسم الفئة في العنوان
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: GridView.builder(
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 15,
            childAspectRatio: 0.6,
          ),
          itemCount: filteredProducts.length,
          itemBuilder: (context, index) {
            final product = filteredProducts[index];
            return CustomProductContainer(
              productName: product.title,
              price: product.price,
              stock: product.availabilityStatus,
              imageUrl: product.thumbnail,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => ProductDetailsScreen(product: product),
                  ),
                );
              },
              isFavorite: wishlist.wishlistItems.any(
                (item) => item.id == product.id,
              ),
              onFavoriteTap: () {
                if (wishlist.wishlistItems.any(
                  (item) => item.id == product.id,
                )) {
                  wishlist.removeFromWishlist(product.id.toString());
                } else {
                  wishlist.addToWishlist(product);
                }
              },
              rating: product.rating,
            );
          },
        ),
      ),
    );
  }
}
