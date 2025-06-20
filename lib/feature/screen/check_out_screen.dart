import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/feature/model/cart_provider.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';

class CheckOutScreen extends StatelessWidget {
  const CheckOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // تفريغ السلة بعد عرض الشاشة مباشرة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CartProvider>(context, listen: false).clearCart();
    });

    final isDark = Provider.of<UiProvider>(context).isDark;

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
                  isDark
                      ? AppColors.backgroundColorDark
                      : AppColors.backgroundColor.withOpacity(0.8),
              border: Border.all(
                color:
                    isDark
                        ? AppColors.backgroundColor
                        : AppColors.title.withOpacity(0.5),
                width: 0.5,
              ),
            ),
            child: Icon(
              Icons.arrow_back,
              size: 20,
              color:
                  isDark
                      ? AppColors.backgroundColor
                      : AppColors.backgroundColorDark,
            ),
          ),
        ),
        title: const Text('Checkout'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 100, color: Colors.green),
            const SizedBox(height: 20),
            const Text(
              'Order Placed Successfully!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
