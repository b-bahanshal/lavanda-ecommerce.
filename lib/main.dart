import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/comment_widget/root_widget.dart';
import 'package:lavanda/core/theme/app_theme.dart';
import 'package:lavanda/feature/model/cart_provider.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';
import 'package:lavanda/feature/model/product_provider.dart';
import 'package:lavanda/feature/model/wish_list_provider.dart';

void main() {
  runApp(
    // const NikeApp(),
    // DevicePreview(
    //   enabled: true,
    //   // enabled: !kReleaseMode,
    //   builder:
          // (context) =>
           MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) => UiProvider()),
              ChangeNotifierProvider(create: (_) => CartProvider()),
              ChangeNotifierProvider(create: (_) => WishlistProvider()),
              ChangeNotifierProvider(create: (_) => ProductProvider()),
            ],
            child: const LavandaStore(),
          ), // Wrap your app
    // ),
  );
}

class LavandaStore extends StatelessWidget {
  const LavandaStore({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_, child) {
        return ChangeNotifierProvider(
          create: (BuildContext context) => UiProvider()..init(),
          child: Consumer<UiProvider>(
            builder: (context, UiProvider notifier, child) {
              return MaterialApp(
                // ignore: deprecated_member_use
                useInheritedMediaQuery: true,
                locale: DevicePreview.locale(context),
                builder: DevicePreview.appBuilder,
                debugShowCheckedModeBanner: false,
                // thus we have added all the fonts used in the project..
                theme: ThemeApp.lightMode,
                darkTheme: ThemeApp.darkMode,
                themeMode: notifier.isDark ? ThemeMode.dark : ThemeMode.light,

                home: const RootScreen(),
              );
            },
          ),
        );
      },
    );
  }
}
    //  ThemeData(
                //   textTheme: TextTheme(
                //     // This font we will ues later 'H1'
                //     headlineLarge: TextStyle(
                //       color: AppColors.title,
                //       fontFamily: 'Cairo',
                //       fontSize: 22.sp,
                //       fontWeight: FontWeight.w700,
                //     ),
                //     // This font we will ues later 'H2'
                //     headlineMedium: TextStyle(
                //       fontFamily: 'Cairo',
                //       fontSize: 17.sp,
                //       fontWeight: FontWeight.w700,
                //     ),
                //     // This font we ues later 'H3'
                //     headlineSmall: TextStyle(
                //       fontFamily: 'Cairo',
                //       fontSize: 15.sp,
                //       fontWeight: FontWeight.w700,
                //     ),
                //     // This font we ues later 'P1'
                //     bodyLarge: TextStyle(
                //       fontFamily: 'Cairo',
                //       fontSize: 17.sp,
                //       fontWeight: FontWeight.w500,
                //     ),
                //     // This font we ues later 'P2'
                //     bodyMedium: TextStyle(
                //       fontFamily: 'Cairo',
                //       fontSize: 15.sp,
                //       fontWeight: FontWeight.w500,
                //     ),
                //     // This font we ues later 'S'
                //     titleSmall: TextStyle(
                //       fontFamily: 'Cairo',
                //       fontSize: 12.sp,
                //       fontWeight: FontWeight.w700,
                //     ),
                //   ),
                // ),
               
          