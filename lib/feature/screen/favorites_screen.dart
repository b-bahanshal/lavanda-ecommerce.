// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/core/theme/app_font_style.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';
import 'package:lavanda/feature/model/wish_list_provider.dart';
import 'package:lavanda/feature/screen/product_details_screen.dart';
import 'package:lavanda/feature/widget/custom_product_container.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context);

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
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text("My Favorites", style: AppTextStyles.bodyLarge(context)),
      ),
      body:
          wishlist.wishlistItems.isEmpty
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 50.sp,
                      color: AppColors.subTitle.withOpacity(0.5),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'No favorite items yet',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.subTitle,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Tap the heart icon to add items',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.subTitle.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              )
              : Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 15,
                    childAspectRatio: 0.6,
                  ),
                  itemCount: wishlist.wishlistItems.length,
                  itemBuilder: (context, index) {
                    final product = wishlist.wishlistItems[index];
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
                                (context) =>
                                    ProductDetailsScreen(product: product),
                          ),
                        );
                      },
                      isFavorite: true,
                      onFavoriteTap: () {
                        wishlist.removeFromWishlist("${product.id}");
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Removed from favorites'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      rating: product.rating,
                    );
                  },
                ),
              ),
    );
  }
}
   //  SingleChildScrollView(
      //   child: Padding(
      //     padding: const EdgeInsets.only(
      //       left: 20,
      //       right: 20,
      //       top: 10,
      //     ),
      //     child: Column(
      //       children: [
      //         Container(
      //           height: 60.h,
      //           padding: EdgeInsets.symmetric(vertical: 10),
      //           width: double.maxFinite,
      //           child: ListView.builder(
      //             shrinkWrap: true,
      //             scrollDirection: Axis.horizontal,
      //             itemCount: categories.length,
      //             itemBuilder: (context, index) {
      //               bool isSelected =
      //                   index == selectedIndex; // تحقق إذا كان الزر هو المختار
      //               return Container(
      //                 margin: EdgeInsets.only(right: 10),
      //                 child: GestureDetector(
      //                   onTap: () {
      //                     setState(() {
      //                       selectedIndex = index; // تحديث الزر المختار
      //                     });
      //                   },
      //                   child: CustomFlashSale(
      //                     text: categories[index],
      //                     onTap: () {
      //                       setState(() {
      //                         selectedIndex = index; // تحديث الزر المختار
      //                       });
      //                     },
      //                     color:
      //                         isSelected
      //                             ? AppColors.primary
      //                             : AppColors.backgroundColor,
      //                     textcolor:
      //                         isSelected ? AppColors.text : AppColors.title,
      //                   ),
      //                 ),
      //               );
      //             },
      //           ),
      //         ),
      //         FutureBuilder<List<Product>>(
      //           future: fetchProducts(),
      //           builder: (context, snapshot) {
      //             if (snapshot.connectionState == ConnectionState.waiting) {
      //               return Padding(
      //                 padding: const EdgeInsets.only(top: 250),
      //                 child: CircularProgressIndicator(color: AppColors.title),
      //               );
      //             } else if (snapshot.hasError) {
      //               return Row(
      //                 mainAxisAlignment: MainAxisAlignment.center,
      //                 children: [
      //                   Icon(
      //                     Icons
      //                         .signal_wifi_statusbar_connected_no_internet_4_outlined,
      //                     color: AppColors.subTitle,
      //                   ),
      //                   SizedBox(width: 10.w),
      //                   Text("Check your connection"),
      //                 ],
      //               );
      //             } else if (snapshot.hasData) {
      //               final products = snapshot.data!;
      //               return Padding(
      //                 padding: const EdgeInsets.only(bottom: 100),
      //                 child: GridView.builder(
      //                   shrinkWrap: true,
      //                   physics: const NeverScrollableScrollPhysics(),
      //                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //                     crossAxisCount: 2,
      //                     mainAxisSpacing: 0,
      //                     crossAxisSpacing: 15,
      //                     childAspectRatio: 0.6,
      //                   ),
      //                   itemCount:
      //                       products
      //                           .length, // استخدام عدد المنتجات الفعلي بدلاً من 10
      //                   itemBuilder: (context, index) {
      //                     final product = products[index];
      //                     return CustomProductContainer(
      //                       productName: product.title,
      //                       price: product.price,
      //                       imageUrl:
      //                           product
      //                               .thumbnail, // استخدام thumbnail بدلاً من images[0]
      //                       onTap: () {
      //                         Navigator.push(
      //                           context,
      //                           MaterialPageRoute(
      //                             builder:
      //                                 (context) => ProductDetailsScreen(
      //                                   product: product,
      //                                 ),
      //                           ),
      //                         );
      //                       },
      //                       isFavorite: false,
      //                       onFavoriteTap: () {},
      //                       rating: product.rating, // التقييم من API
      //                       // discountPercentage: product.discountPercentage, // إضافة نسبة الخصم إن وجدت
      //                       // brand: product.brand, // إضافة العلامة التجارية
      //                     );
      //                   },
      //                 ),
      //               );
      //             } else {
      //               return const Center(child: Text('No products found.'));
      //             }
      //           },
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
 