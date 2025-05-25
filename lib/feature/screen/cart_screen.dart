import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:iconly/iconly.dart';
import 'package:material_dialogs/dialogs.dart';
import 'package:provider/provider.dart';
import 'package:store/core/theme/app_colors.dart';
import 'package:store/feature/model/cart_provider.dart';
import 'package:store/feature/model/dark_mode_provider.dart';
import 'package:store/feature/model/product_model.dart';
import 'package:store/feature/screen/product_details_screen.dart';
import 'package:store/feature/widget/custom_button.dart';
import 'package:store/feature/widget/custom_cart_product_container.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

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
        // leading: GestureDetector(
        //   onTap: () => Navigator.pop(context),
        //   child: Container(
        //     width: 20.w,
        //     height: 20.h,
        //     margin: EdgeInsets.only(left: 20),
        //     decoration: BoxDecoration(
        //       shape: BoxShape.circle,
        //       border: Border.all(color: AppColors.title, width: 0.5),
        //     ),
        //     child: Icon(Icons.arrow_back, size: 20),
        //   ),
        // ),
        title: Text(
          'My Cart',
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          if (cartProvider.cartItems.isNotEmpty)
            GestureDetector(
              onTap:
                  () => _showClearCartDialog(
                    context,
                    "Number of products you will remove from the cart is ${cartProvider.cartItems.length} product",
                  ),
              child: Container(
                width: 35.w,
                height: 35.h,
                margin: EdgeInsets.only(right: 20),

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.title, width: 0.5),
                ),
                child: Icon(Icons.delete, size: 20),
              ),
            ),
        ],
      ),

      /// ✅ Body
      body:
          cartProvider.cartItems.isEmpty
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      IconlyBroken.bag,
                      size: 64.sp,
                      color: AppColors.subTitle.withOpacity(0.7),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Your cart is empty',
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: AppColors.subTitle,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Find something you love and add it to your cart.",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.subTitle.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              )
              : Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                child: ListView.builder(
                  itemCount: cartProvider.cartItems.length,
                  itemBuilder: (context, index) {
                    final product = cartProvider.cartItems[index];
                    return Slidable(
                      key: Key("${product.product.id}"),
                      // startActionPane: ActionPane(
                      //   motion: const ScrollMotion(),
                      //   children: [
                      //     SlidableAction(
                      //       onPressed:
                      //           (_) => _showDeleteDialog(
                      //             context,
                      //             product.product,
                      //             product.quantity,
                      //           ),
                      //       backgroundColor: Colors.red.withOpacity(0.4),
                      //       foregroundColor: Colors.white,
                      //       icon: IconlyBold.delete,
                      //     ),
                      //   ],
                      // ),
                      endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (_) {
                              _showDeleteDialog(
                                context,
                                product.product,
                                product.quantity,
                              );
                            },
                            backgroundColor: Colors.red.withOpacity(0.4),
                            foregroundColor: AppColors.text,
                            icon: IconlyBold.delete,
                          ),
                        ],
                      ),
                      child: CustomCartProductContainer(
                        imageUrl:
                            product.product.images.isNotEmpty
                                ? product.product.images[0]
                                : '',
                        price: product.product.price * product.quantity,
                        productName: product.product.title,
                        brandName: product.product.brand,
                        quantity: product.quantity,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => ProductDetailsScreen(
                                    product: product.product,
                                  ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),

      /// ✅ Bottom Navigation Bar
      bottomNavigationBar:
          cartProvider.cartItems.isEmpty
              ? SizedBox()
              : Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color:
                      Provider.of<UiProvider>(context, listen: false).isDark
                          ? AppColors.backgroundColorDark
                          : AppColors.backgroundColor,
                  border: Border(top: BorderSide(color: Colors.grey.shade300)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total', style: TextStyle(fontSize: 14.sp)),
                        Text(
                          '\$${cartProvider.totalPrice.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    CustomButton(
                      text: 'Checkout',
                      width: 150.w,
                      height: 50.h,
                      onTap: () => _proceedToCheckout(context),
                      color:
                          Provider.of<UiProvider>(context, listen: false).isDark
                              ? AppColors.backgroundColorDark
                              : AppColors.title,
                    ),
                  ],
                ),
              ),
    );
  }

  void _showDeleteDialog(BuildContext context, Product product, int quantity) {
    Dialogs.bottomMaterialDialog(
      title: 'Remove from Cart?',
      titleStyle: TextStyle(),
      context: context,
      color:
          Provider.of<UiProvider>(context, listen: false).isDark
              ? AppColors.backgroundColorDark
              : AppColors.backgroundColor,

      actions: [
        Column(
          children: [
            CustomCartProductContainer(
              imageUrl: product.thumbnail,
              productName: product.title,
              price: product.price,

              onTap: () {},
              brandName: product.brand,
              quantity: quantity,
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomButton(
                  text: 'Cancel',
                  width: 140.w,
                  height: 40.h,
                  onTap: () => Navigator.pop(context),

                  color: AppColors.subTitle.withOpacity(0.5),
                ),
                CustomButton(
                  text: 'Yes, Remove',
                  width: 140.w,
                  height: 40.h,
                  onTap: () {
                    Provider.of<CartProvider>(
                      context,
                      listen: false,
                    ).removeFromCart(product);
                    Navigator.pop(context);
                  },

                  color: AppColors.title,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  void _showClearCartDialog(BuildContext context, String text) {
    Dialogs.bottomMaterialDialog(
      title: 'Clear Shoping Cart ?',
      context: context,
      color:
          Provider.of<UiProvider>(context, listen: false).isDark
              ? AppColors.backgroundColorDark
              : AppColors.backgroundColor,
      actions: [
        Column(
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15.sp,
                color: AppColors.subTitle.withOpacity(0.7),
              ),
            ),
            SizedBox(height: 20.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomButton(
                  color: AppColors.subTitle.withOpacity(0.5),
                  text: "Cancel",
                  width: 140.w,
                  height: 40.h,
                  onTap: () => Navigator.pop(context),
                ),
                CustomButton(
                  color: AppColors.title,
                  text: "Yes,Clear",
                  width: 140.w,
                  height: 40.h,
                  onTap: () {
                    Provider.of<CartProvider>(
                      context,
                      listen: false,
                    ).clearCart();
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );

    // showDialog(
    //   context: context,
    //   builder:
    //       (context) => AlertDialog(
    //         icon: Container(
    //           width: 60.w,
    //           height: 60.h,
    //           decoration: BoxDecoration(
    //             shape: BoxShape.circle,
    //             color: Colors.red.withOpacity(0.5),
    //           ),
    //           child: Icon(IconlyBold.delete, color: AppColors.text),
    //         ),
    //         backgroundColor: AppColors.backgroundColor,
    //         title: Text(
    //           'Clear Cart',
    //           textAlign: TextAlign.center,
    //           style: TextStyle(fontSize: 20.sp),
    //         ),
    //         content: Text(
    //           'Are you sure you want to clear your cart ?',
    //           textAlign: TextAlign.center,
    //           style: TextStyle(color: AppColors.subTitle),
    //         ),
    //         actions: [
    //           CustomButton(
    //             color: AppColors.subTitle.withOpacity(0.5),
    //             textColor: AppColors.text,
    //             text: "Cancel",
    //             width: 100.w,
    //             height: 45.h,
    //             onTap: () => Navigator.pop(context),
    //           ),
    //           CustomButton(
    //             color: Colors.red.withOpacity(0.5),
    //             textColor: AppColors.text,
    //             text: "Clear",
    //             width: 100.w,
    //             height: 45.h,
    //             onTap: () {
    //               Provider.of<CartProvider>(context, listen: false).clearCart();
    //               Navigator.pop(context);
    //             },
    //           ),
    //         ],
    //       ),
    // );
  }

  void _proceedToCheckout(BuildContext context) {
    // Navigate to checkout screen if implemented
  }
}
