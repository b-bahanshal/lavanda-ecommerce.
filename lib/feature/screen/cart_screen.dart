import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:iconly/iconly.dart';
import 'package:material_dialogs/dialogs.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/feature/model/cart_provider.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';
import 'package:lavanda/feature/model/product_model.dart';
import 'package:lavanda/feature/screen/check_out_screen.dart';
import 'package:lavanda/feature/screen/product_details_screen.dart';
import 'package:lavanda/feature/widget/custom_button.dart';
import 'package:lavanda/feature/widget/custom_cart_product_container.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final isDarkMode = Provider.of<UiProvider>(context).isDark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            isDarkMode
                ? AppColors.backgroundColorDark
                : AppColors.backgroundColor,
        surfaceTintColor:
            isDarkMode
                ? AppColors.backgroundColorDark
                : AppColors.backgroundColor,
        elevation: 0.05,
        shadowColor:
            isDarkMode
                ? AppColors.backgroundColor
                : AppColors.backgroundColorDark,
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
                    "${cartProvider.cartItems.length} - product in cart will be removed",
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
      body:
          cartProvider.cartItems.isEmpty
              ? _buildEmptyCart()
              : _buildCartItems(cartProvider),
      bottomNavigationBar:
          cartProvider.cartItems.isEmpty
              ? SizedBox()
              : _buildCheckoutBar(context, cartProvider),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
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
            style: TextStyle(fontSize: 18.sp, color: AppColors.subTitle),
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
    );
  }

  Widget _buildCartItems(CartProvider cartProvider) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: ListView.builder(
        itemCount: cartProvider.cartItems.length,
        itemBuilder: (context, index) {
          final product = cartProvider.cartItems[index];
          return Slidable(
            key: Key("${product.product.id}"),
            endActionPane: ActionPane(
              motion: const ScrollMotion(),
              children: [
                SlidableAction(
                  onPressed: (_) {
                    _showDeleteDialog(
                      context,
                      product.product,
                      product.quantity,
                      product.product.price * product.quantity,
                    );
                  },
                  backgroundColor: Colors.red.withOpacity(0.4),
                  foregroundColor: AppColors.text,
                  icon: IconlyBold.delete,
                ),
              ],
            ),
            child: CustomCartProductContainer(
              imageUrl: product.product.thumbnail,
              price: product.product.price * product.quantity,
              productName: product.product.title,
              brandName: product.product.category,
              quantity: product.quantity,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                            ProductDetailsScreen(product: product.product),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildCheckoutBar(BuildContext context, CartProvider cartProvider) {
    final isDarkMode = Provider.of<UiProvider>(context).isDark;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color:
            isDarkMode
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
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          OpenContainer(
            closedBuilder: (_, openContainer) {
              return CustomButton(
                text: 'Checkout',
                width: 150.w,
                height: 50.h,
                onTap: openContainer,
                color:
                    isDarkMode
                        ? AppColors.backgroundColorDark
                        : AppColors.title,
              );
            },
            openBuilder: (_, __) {
              return CheckOutScreen(); // تأكد من أنك ترجع الصفحة
            },
            transitionDuration: const Duration(milliseconds: 700),
            transitionType: ContainerTransitionType.fadeThrough,
            closedColor:
                isDarkMode ? AppColors.backgroundColorDark : AppColors.title,
            openColor:
                isDarkMode ? AppColors.backgroundColorDark : Colors.white,
            middleColor:
                isDarkMode ? Colors.blueGrey.shade800 : Colors.blue.shade100,
            closedElevation: 0,
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    Product product,
    int quantity,
    double price,
  ) {
    final isDarkMode = Provider.of<UiProvider>(context, listen: false).isDark;

    Dialogs.bottomMaterialDialog(
      title: 'Remove from Cart?',
      titleStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
      context: context,
      color:
          isDarkMode
              ? AppColors.backgroundColorDark
              : AppColors.backgroundColor,
      actions: [
        Column(
          children: [
            CustomCartProductContainer(
              imageUrl: product.thumbnail,
              productName: product.title,
              price: price,
              onTap: () {},
              brandName: product.category,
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
    final isDarkMode = Provider.of<UiProvider>(context, listen: false).isDark;

    Dialogs.bottomMaterialDialog(
      title: 'Clear Shopping Cart?',
      titleStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
      context: context,
      color:
          isDarkMode
              ? AppColors.backgroundColorDark
              : AppColors.backgroundColor,
      actions: [
        Column(
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15.sp),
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
                  text: "Yes, Clear",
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
  }
}
