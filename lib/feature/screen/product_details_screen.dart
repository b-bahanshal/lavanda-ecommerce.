import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:store/core/theme/app_colors.dart';
import 'package:store/core/theme/app_font_style.dart';
import 'package:store/feature/model/cart_provider.dart';
import 'package:store/feature/model/dark_mode_provider.dart';
import 'package:store/feature/model/product_model.dart';
import 'package:store/feature/model/wish_list_provider.dart';
import 'package:store/feature/widget/custom_button.dart';
import 'package:store/feature/widget/custom_title.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _selectedImageIndex = 0;
  bool isFavoriteSelected = false;
  // String? selectedSize;
  // List<String> sizes = ['S', 'M', 'L', 'XL', 'XXL', 'XXXL'];
  // String? selectedColor;
  // // List<String> colors = ['blue', 'red', 'brown', 'green', 'black', 'white'];
  // Color _getStockColor(int totalStock, int selectedQuantity) {
  //   final available = totalStock - selectedQuantity;
  //   if (available <= 0) return Colors.red;
  //   if (available < 10) return Colors.orange;
  //   if (available < 50) return Colors.green.shade300;
  //   return Colors.green;
  // }
  // String _getStockText(int totalStock, int selectedQuantity) {
  //   final available = totalStock - selectedQuantity;
  //   if (available <= 0) return 'Out of Stock';
  //   if (available == 1) return 'Only 1 item left';
  //   if (available < 10) return 'Only $available items left';
  //   return '$available items available';
  // }

  @override
  Widget build(BuildContext context) {
    final images = widget.product.images;
    final mainImageUrl = images.isNotEmpty ? images[_selectedImageIndex] : null;
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Images Section
                Stack(
                  children: [
                    // Main Product Image
                    Container(
                      width: double.infinity,
                      height: 400.h,
                      padding: EdgeInsets.only(top: 60.h, bottom: 30),
                      color:
                          Provider.of<UiProvider>(context, listen: false).isDark
                              ? AppColors.background.withOpacity(0.5)
                              : AppColors.background,
                      child:
                          mainImageUrl != null
                              ? CachedNetworkImage(
                                imageUrl: mainImageUrl,
                                fit: BoxFit.contain,
                                placeholder:
                                    (context, url) => Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: AppColors.text,
                                      ),
                                    ),
                                errorWidget:
                                    (context, url, error) => Center(
                                      child: Icon(
                                        Icons.image_not_supported,
                                        size: 50.sp,
                                        color: AppColors.subTitle,
                                      ),
                                    ),
                              )
                              : Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  size: 50.sp,
                                  color: AppColors.subTitle,
                                ),
                              ),
                    ),
                    // SizedBox(height: 40.h),
                    // Thumbnail Gallery
                    if (images.length > 1)
                      Positioned(
                        bottom: 20.h,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 50.h,
                          width: 300.w,
                          margin: EdgeInsets.symmetric(horizontal: 20),

                          padding: EdgeInsets.symmetric(vertical: 2),
                          decoration: BoxDecoration(
                            color:
                                Provider.of<UiProvider>(
                                      context,
                                      listen: false,
                                    ).isDark
                                    ? AppColors.backgroundColorDark
                                    : AppColors.backgroundColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6.r,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            itemCount: images.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap:
                                    () => setState(
                                      () => _selectedImageIndex = index,
                                    ),
                                child: Container(
                                  width: 60.w,
                                  height: 60.h,
                                  margin: EdgeInsets.only(right: 10.w),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all(
                                      color:
                                          _selectedImageIndex == index
                                              ? Provider.of<UiProvider>(
                                                    context,
                                                    listen: false,
                                                  ).isDark
                                                  ? AppColors.backgroundColor
                                                  : AppColors.title
                                              : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child: CachedNetworkImage(
                                      imageUrl: images[index],
                                      fit: BoxFit.cover,
                                      placeholder:
                                          (context, url) => Center(
                                            child: CircularProgressIndicator(
                                              strokeWidth: 1,
                                              color: AppColors.title,
                                            ),
                                          ),
                                      errorWidget:
                                          (context, url, error) => Icon(
                                            Icons.broken_image,
                                            color: AppColors.subTitle,
                                          ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    // App Bar
                    Positioned(
                      top: 40.h,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                width: 40.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color:
                                        Provider.of<UiProvider>(
                                              context,
                                              listen: false,
                                            ).isDark
                                            ? AppColors.text
                                            : AppColors.title,
                                    width: 0.5,
                                  ),

                                  // color: AppColors.title,
                                ),
                                child: Icon(
                                  Icons.arrow_back,
                                  size: 20,
                                  color:
                                      Provider.of<UiProvider>(
                                            context,
                                            listen: false,
                                          ).isDark
                                          ? AppColors.text
                                          : AppColors.title,
                                ),
                              ),
                            ),

                            // Container(
                            //   padding: EdgeInsets.symmetric(
                            //     horizontal: 16.w,
                            //     vertical: 8.h,
                            //   ),
                            //   // decoration: BoxDecoration(
                            //   //   color: AppColors.backgroundColor.withOpacity(
                            //   //     0.8,
                            //   //   ),
                            //   //   borderRadius: BorderRadius.circular(20.r),
                            //   // ),
                            //   child: Text(
                            //     "Product Details",
                            //     style: TextStyle(
                            //       fontSize: 18.sp,
                            //       color: AppColors.title,
                            //       fontWeight: FontWeight.bold,
                            //     ),
                            //   ),
                            // ),
                            // Consumer<WishlistProvider>(
                            //   builder: (context, wishlist, child) {
                            //     final isFavorite = wishlist.isInWishlist(
                            //       "${widget.product.id}",
                            //     );
                            //     return GestureDetector(
                            //       onTap: () {
                            //         if (isFavorite) {
                            //           wishlist.removeFromWishlist(
                            //             "${widget.product.id}",
                            //           );
                            //           setState(() {
                            //             widget.product.isFavorite =
                            //                 false; // ✅ تعيين صحيح
                            //           });
                            //         } else {
                            //           wishlist.addToWishlist(widget.product);
                            //           setState(() {
                            //             widget.product.isFavorite =
                            //                 true; // ✅ تعيين صحيح
                            //           });
                            //         }
                            //       },
                            //       child: Container(
                            //         width: 40.w,
                            //         height: 40.h,
                            //         decoration: BoxDecoration(
                            //           shape: BoxShape.circle,
                            //           color: AppColors.backgroundColor
                            //               .withOpacity(0.8),
                            //         ),
                            //         child: Icon(
                            //           isFavorite
                            //               ? IconlyBold.heart
                            //               : IconlyLight.heart,
                            //           color:
                            //               isFavorite ? AppColors.title : null,
                            //         ),
                            //       ),
                            //     );
                            //   },
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Product Info Section
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Column(
                      //   children: [
                      //     LinearProgressIndicator(
                      //       value:
                      //           (widget.product.stock - _quantity) /
                      //           widget.product.stock,
                      //       backgroundColor: Colors.grey[200],
                      //       valueColor: AlwaysStoppedAnimation<Color>(
                      //         _getStockColor(widget.product.stock, _quantity),
                      //       ),
                      //     ),
                      //     SizedBox(height: 5.h),
                      //     Text(
                      //       _getStockText(widget.product.stock, _quantity),
                      //       style: TextStyle(
                      //         color: _getStockColor(
                      //           widget.product.stock,
                      //           _quantity,
                      //         ),
                      //         fontSize: 12,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      // SizedBox(height: 15.h),
                      Row(
                        children: [
                          Icon(
                            IconlyLight.category,
                            size: 16.sp,
                            color: AppColors.subTitle,
                          ),
                          SizedBox(width: 4.w),
                          Row(
                            children: [
                              Text(
                                widget.product.brand,
                                style: AppTextStyles.bodyMedium(context),
                              ),
                              SizedBox(width: 20.w),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),

                      // Title and Price
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.product.title,
                              style: AppTextStyles.headlineMedium(context),
                            ),
                          ),
                          Consumer<WishlistProvider>(
                            builder: (context, wishlist, child) {
                              final isFavorite = wishlist.isInWishlist(
                                "${widget.product.id}",
                              );

                              return GestureDetector(
                                onTap: () {
                                  if (isFavorite) {
                                    wishlist.removeFromWishlist(
                                      "${widget.product.id}",
                                    );
                                    setState(() {
                                      widget.product.isFavorite =
                                          false; // ✅ تعيين صحيح
                                    });
                                  } else {
                                    wishlist.addToWishlist(widget.product);
                                    setState(() {
                                      widget.product.isFavorite =
                                          true; // ✅ تعيين صحيح
                                    });
                                  }
                                },
                                child: Container(
                                  width: 40.w,

                                  child: Icon(
                                    isFavorite
                                        ? IconlyBold.heart
                                        : IconlyLight.heart,
                                    color:
                                        isFavorite
                                            ? Provider.of<UiProvider>(
                                                  context,
                                                  listen: false,
                                                ).isDark
                                                ? AppColors.backgroundColor
                                                : AppColors.title
                                            : null,
                                    size: 30,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),

                      // Category and Rating
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 85.w,
                            height: 24.h,
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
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
                              "${widget.product.stock} available",
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: AppColors.subTitle,
                              ),
                            ),
                          ),
                          SizedBox(width: 20.w),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 18.sp,
                                color:
                                    Provider.of<UiProvider>(
                                          context,
                                          listen: false,
                                        ).isDark
                                        ? AppColors.backgroundColor
                                        : AppColors.title,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                "${widget.product.rating}",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.subTitle,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),

                      // Line
                      Container(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: AppColors.subTitle.withOpacity(0.5),
                              width: 0.5,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),

                      // Description Title
                      Text(
                        'Description',
                        style: AppTextStyles.headlineSmall(context),
                      ),
                      SizedBox(height: 8.h),

                      // Description Paragrphe
                      Text(
                        widget.product.description,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.subTitle,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 10.h),

                      // Line
                      // Container(
                      //   decoration: BoxDecoration(
                      //     border: Border(
                      //       bottom: BorderSide(
                      //         color: AppColors.subTitle.withOpacity(0.5),
                      //         width: 0.5,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      SizedBox(height: 24.h),

                      // // Select Size
                      // Row(
                      //   children: [
                      //     CustomTitle(
                      //       title: "Select Size",
                      //       color: AppColors.title,
                      //       fontSize: 18.sp,
                      //     ),
                      //     SizedBox(width: 8.w),
                      //     Text(
                      //       selectedSize ??
                      //           "Not selected", // Shows the actual size value
                      //       style: TextStyle(
                      //         fontSize: 16.sp,
                      //         color: AppColors.primary,
                      //         fontWeight: FontWeight.bold,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      // Container(
                      //   height: 60.h,
                      //   padding: EdgeInsets.symmetric(vertical: 10.h),
                      //   child: ListView.builder(
                      //     shrinkWrap: true,
                      //     scrollDirection: Axis.horizontal,
                      //     itemCount: sizes.length,
                      //     itemBuilder: (context, index) {
                      //       final size = sizes[index];
                      //       bool isSelected = size == selectedSize;
                      //       return Container(
                      //         margin: EdgeInsets.only(right: 10.w),
                      //         child: GestureDetector(
                      //           onTap: () {
                      //             setState(() {
                      //               selectedSize =
                      //                   size; // Store the actual size value
                      //             });
                      //           },
                      //           child: CustomFlashSale(
                      //             text: size,
                      //             onTap: () {
                      //               setState(() {
                      //                 selectedSize =
                      //                     size; // Store the actual size value
                      //               });
                      //             },
                      //             color:
                      //                 isSelected
                      //                     ? AppColors.primary
                      //                     : AppColors.backgroundColor,
                      //             textcolor:
                      //                 isSelected
                      //                     ? AppColors.text
                      //                     : AppColors.title,
                      //           ),
                      //         ),
                      //       );
                      //     },
                      //   ),
                      // ),
                      // // Line
                      // Container(
                      //   decoration: BoxDecoration(
                      //     border: Border(
                      //       bottom: BorderSide(
                      //         color: AppColors.subTitle.withOpacity(0.5),
                      //         width: 0.5,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // SizedBox(height: 24.h),
                      // // Select Color
                      // Row(
                      //   children: [
                      //     CustomTitle(
                      //       title: "Select Color",
                      //       color: AppColors.title,
                      //       fontSize: 18.sp,
                      //     ),
                      //     SizedBox(width: 8.w),
                      //     Text(
                      //       selectedColor ??
                      //           "Not selected", // Shows the actual size value
                      //       style: TextStyle(
                      //         fontSize: 16.sp,
                      //         color: AppColors.primary,
                      //         fontWeight: FontWeight.bold,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      // Container(
                      //   height: 60.h,
                      //   padding: EdgeInsets.symmetric(vertical: 10.h),
                      //   child: ListView.builder(
                      //     shrinkWrap: true,
                      //     scrollDirection: Axis.horizontal,
                      //     itemCount: colors.length,
                      //     itemBuilder: (context, index) {
                      //       final color = colors[index];
                      //       bool isSelectedColor = color == selectedColor;
                      //       return Container(
                      //         margin: EdgeInsets.only(right: 10.w),
                      //         child: GestureDetector(
                      //           onTap: () {
                      //             setState(() {
                      //               selectedColor =
                      //                   color; // Store the actual size value
                      //             });
                      //           },
                      //           child: CustomFlashSale(
                      //             text: color,
                      //             onTap: () {
                      //               setState(() {
                      //                 selectedColor =
                      //                     color; // Store the actual size value
                      //               });
                      //             },
                      //             color:
                      //                 isSelectedColor
                      //                     ? AppColors.primary
                      //                     : AppColors.backgroundColor,
                      //             textcolor:
                      //                 isSelectedColor
                      //                     ? AppColors.text
                      //                     : AppColors.title,
                      //           ),
                      //         ),
                      //       );
                      //     },
                      //   ),
                      // ),
                      // Container(
                      //   decoration: BoxDecoration(
                      //     border: Border(
                      //       bottom: BorderSide(
                      //         color: AppColors.subTitle.withOpacity(0.5),
                      //         width: 0.5,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // SizedBox(height: 24.h),

                      // Quantity Selector
                      Consumer<CartProvider>(
                        builder: (context, cart, child) {
                          // final quantity = cart.getProductQuantity(
                          //   "${widget.product.id}",
                          // ); // جلب الكمية الصحيحة
                          // print(quantity);
                          return Row(
                            children: [
                              Text(
                                "Quantity",
                                style: TextStyle(fontSize: 18.sp),
                              ),
                              SizedBox(width: 30.w),
                              Container(
                                width: 120.w,
                                height: 37.h,
                                // alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(
                                  vertical: 5,
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                    color:
                                        Provider.of<UiProvider>(
                                              context,
                                              listen: false,
                                            ).isDark
                                            ? AppColors.backgroundColor
                                            : AppColors.backgroundDark,
                                    width: 1,
                                  ),
                                  color:
                                      Provider.of<UiProvider>(
                                            context,
                                            listen: false,
                                          ).isDark
                                          ? AppColors.backgroundColorDark
                                          : AppColors.background,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Decrease button
                                    InkWell(
                                      onTap:
                                          () => cart.decreaseQuantity(
                                            "${widget.product.id}",
                                          ),
                                      child: Icon(
                                        Icons.remove,
                                        color:
                                            Provider.of<UiProvider>(
                                                  context,
                                                  listen: false,
                                                ).isDark
                                                ? AppColors.backgroundColor
                                                : AppColors.title,
                                      ),
                                    ),
                                    // SizedBox(width: 12.w),

                                    // Quantity text
                                    Text(
                                      '${cartProvider.getProductQuantity("${widget.product.id}")}', // عرض الكمية
                                      style: AppTextStyles.bodyMedium(context),
                                    ),

                                    // SizedBox(width: 12.w),

                                    // Increase button
                                    InkWell(
                                      onTap:
                                          () => cart.increaseQuantity(
                                            "${widget.product.id}",
                                          ),
                                      child: Icon(
                                        Icons.add,
                                        color:
                                            Provider.of<UiProvider>(
                                                  context,
                                                  listen: false,
                                                ).isDark
                                                ? AppColors.backgroundColor
                                                : AppColors.title,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // FloatingActionButtonLocation
      bottomNavigationBar: Container(
        width: double.maxFinite,
        height: 70.h,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color:
              Provider.of<UiProvider>(context, listen: false).isDark
                  ? AppColors.backgroundColorDark
                  : AppColors.backgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 6.r,
              offset: Offset(0, 3),
            ),
          ],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(13),
            topRight: Radius.circular(13),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomTitle(title: "Total Price"),
                Text(
                  '\$${cartProvider.totalPrice.toStringAsFixed(2)}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            Consumer<CartProvider>(
              builder: (context, cart, child) {
                return CustomButton(
                  color:
                      Provider.of<UiProvider>(context, listen: false).isDark
                          ? AppColors.backgroundColorDark
                          : AppColors.title,

                  text: "Add to cart",

                  width: 200.w,
                  height: 50.h,
                  onTap: () {
                    setState(() {});
                    cart.addToCart(widget.product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Item added to cart'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                    // الانتقال إلى صفحة السلة بعد الإضافة
                    // Future.delayed(Duration(milliseconds: 300), () {
                    //   Navigator.push(
                    //     // ignore: use_build_context_synchronously
                    //     context,
                    //     MaterialPageRoute(builder: (_) => const RootScreen()),
                    //   );
                    // });
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
