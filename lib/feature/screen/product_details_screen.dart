import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/core/theme/app_font_style.dart';
import 'package:lavanda/feature/model/cart_provider.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';
import 'package:lavanda/feature/model/product_model.dart';
import 'package:lavanda/feature/model/wish_list_provider.dart';
import 'package:lavanda/feature/widget/custom_button.dart';
import 'package:lavanda/feature/widget/custom_title.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _selectedImageIndex = 0;
  bool isFavoriteSelected = false;

  // دالة لتحديد لون المخزون بناء على الكمية المتبقية
  Color _getStockColor(int availableStock) {
    if (availableStock <= 0) return Colors.red;
    if (availableStock < 10) return Colors.orange;
    if (availableStock < 50) return Colors.green.shade300;
    return Colors.green;
  }

  // دالة لعرض نص المخزون المتبقي
  String _getStockText(int availableStock) {
    if (availableStock <= 0) return 'Out of Stock';
    if (availableStock == 1) return 'Only 1 item left';
    if (availableStock < 10) return 'Only $availableStock items left';
    return '$availableStock items available';
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.product.images;
    final mainImageUrl = images.isNotEmpty ? images[_selectedImageIndex] : null;
    final cartProvider = Provider.of<CartProvider>(context);

    // حساب المخزون المتبقي
    final availableStock =
        widget.product.stock -
        cartProvider.getProductQuantity("${widget.product.id}");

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
                      // SizedBox(height: 10.h),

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
                                      widget.product.isFavorite = false;
                                    });
                                  } else {
                                    wishlist.addToWishlist(widget.product);
                                    setState(() {
                                      widget.product.isFavorite = true;
                                    });
                                  }
                                },
                                child: Container(
                                  width: 60.w,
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
                        children: [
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
                                    widget.product.category,
                                    style: AppTextStyles.bodyMedium(context),
                                  ),
                                  SizedBox(width: 20.w),
                                ],
                              ),
                            ],
                          ),
                          // Container(
                          //   padding: EdgeInsets.symmetric(
                          //     horizontal: 10,
                          //     vertical: 5,
                          //   ),
                          //   decoration: BoxDecoration(
                          //     border: Border.all(
                          //       color:
                          //           Provider.of<UiProvider>(
                          //                 context,
                          //                 listen: false,
                          //               ).isDark
                          //               ? AppColors.background
                          //               : Colors.transparent,
                          //     ),
                          //     borderRadius: BorderRadius.circular(7),
                          //     color:
                          //         Provider.of<UiProvider>(
                          //               context,
                          //               listen: false,
                          //             ).isDark
                          //             ? AppColors.backgroundColorDark
                          //             : AppColors.background,
                          //   ),
                          //   child: Text(
                          //     "${availableStock} available",
                          //     style: TextStyle(
                          //       fontSize: 11.sp,
                          //       color: AppColors.subTitle,
                          //     ),
                          //   ),
                          // ),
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
                                        ? AppColors.subTitle
                                        : AppColors.title,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                "${widget.product.rating}",
                                style: AppTextStyles.bodyMedium(context),
                              ),
                            ],
                          ),
                          SizedBox(width: 80.w),

                          Text(
                            '\$ ${widget.product.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      // عرض حالة المخزون
                      Column(
                        children: [
                          LinearProgressIndicator(
                            value: availableStock / widget.product.stock,
                            backgroundColor: Colors.grey[200],
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _getStockColor(availableStock),
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            _getStockText(availableStock),
                            style: TextStyle(
                              color: _getStockColor(availableStock),
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15.h),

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
                      SizedBox(height: 20.h),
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
                      // Quantity Selector
                      Row(
                        children: [
                          Consumer<CartProvider>(
                            builder: (context, cart, child) {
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
                                        // InkWell(
                                        //   onTap: () {
                                        //     cartProvider.decreaseQuantity(
                                        //       "${widget.product.id}",
                                        //     );
                                        //     setState(() {});
                                        //   },
                                        //   child: Icon(
                                        //     Icons.remove,
                                        //     color:
                                        //         cartProvider.getProductQuantity(
                                        //                   "${widget.product.id}",
                                        //                 ) >
                                        //                 0
                                        //             ? Provider.of<UiProvider>(
                                        //                   context,
                                        //                   listen: false,
                                        //                 ).isDark
                                        //                 ? AppColors
                                        //                     .backgroundColor
                                        //                 : AppColors.title
                                        //             : Colors.grey,
                                        //   ),
                                        // ),
                                        InkWell(
                                          onTap: () {
                                            final wasDeleted = cartProvider
                                                .decreaseQuantity(
                                                  "${widget.product.id}",
                                                );

                                            if (wasDeleted) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "The product was removed from the cart.",
                                                    style: TextStyle(
                                                      color: AppColors.text,
                                                    ),
                                                  ),
                                                  backgroundColor: Colors.red
                                                      .withOpacity(0.5),
                                                  duration: Duration(
                                                    seconds: 2,
                                                  ),
                                                ),
                                              );
                                            }

                                            setState(() {});
                                          },
                                          child: Icon(
                                            Icons.remove,
                                            color:
                                                cartProvider.getProductQuantity(
                                                          "${widget.product.id}",
                                                        ) >
                                                        0
                                                    ? Provider.of<UiProvider>(
                                                          context,
                                                          listen: false,
                                                        ).isDark
                                                        ? AppColors
                                                            .backgroundColor
                                                        : AppColors.title
                                                    : Colors.grey,
                                          ),
                                        ),

                                        // Quantity text
                                        Text(
                                          '${cartProvider.getProductQuantity("${widget.product.id}")}',
                                          style: AppTextStyles.bodyMedium(
                                            context,
                                          ),
                                        ),

                                        // Increase button
                                        InkWell(
                                          onTap: () {
                                            if (cart.getProductQuantity(
                                                  "${widget.product.id}",
                                                ) <
                                                availableStock) {
                                              cart.increaseQuantity(
                                                "${widget.product.id}",
                                              );
                                              setState(() {});
                                            } else {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Can not add - out of stock',
                                                    style: TextStyle(
                                                      color: AppColors.text,
                                                    ),
                                                  ),
                                                  backgroundColor: Colors.blue
                                                      .withOpacity(0.5),
                                                  duration: Duration(
                                                    seconds: 1,
                                                  ),
                                                ),
                                              );
                                            }
                                          },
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
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
                  '\$${(widget.product.price * cartProvider.getProductQuantity("${widget.product.id}")).toStringAsFixed(2)}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            Consumer<CartProvider>(
              builder: (context, cart, child) {
                final quantity = cart.getProductQuantity(
                  "${widget.product.id}",
                );
                return CustomButton(
                  color:
                      Provider.of<UiProvider>(context, listen: false).isDark
                          ? AppColors.backgroundColorDark
                          : AppColors.title,
                  text: quantity > 0 ? "Update Cart" : "Add to cart",
                  width: 200.w,
                  height: 50.h,
                  onTap: () {
                    if (availableStock > 0) {
                      if (quantity == 0) {
                        cart.addToCart(widget.product);
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                              quantity > 0
                                  ? Text(
                                    'Cart updated',
                                    style: TextStyle(color: AppColors.text),
                                  )
                                  : Text(
                                    'Product added to cart',
                                    style: TextStyle(color: AppColors.text),
                                  ),
                          backgroundColor: Colors.green.withOpacity(0.5),

                          duration: Duration(seconds: 1),
                        ),
                      );
                      setState(() {});
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "The product is out of stock.",
                            style: TextStyle(color: AppColors.text),
                          ),
                          backgroundColor: Colors.red.withOpacity(0.5),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    }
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
