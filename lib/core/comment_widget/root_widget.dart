import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/core/theme/app_font_style.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';
import 'package:lavanda/feature/screen/cart_screen.dart';
import 'package:lavanda/feature/screen/favorites_screen.dart';
import 'package:lavanda/feature/screen/home_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _currentIndex = 0;

  // List of taps, defined here so we can access widget properties
  final List<Widget> taps = [
    const HomeScreen(),
    const FavoritesScreen(),
    const CartScreen(),
    // const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: IndexedStack(index: _currentIndex, children: taps),
      bottomNavigationBar: _buildNavigationBar(),
      // Container(
      //   padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
      //   child: ClipRRect(
      //     borderRadius: BorderRadius.circular(100),
      //     child: _buildNavigationBar(),
      //   ),
      // ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  NavigationBar _buildNavigationBar() {
    return NavigationBar(
      shadowColor:
          Provider.of<UiProvider>(context).isDark
              ? AppColors.backgroundColor
              : AppColors.backgroundColorDark,

      indicatorColor:
          Provider.of<UiProvider>(context).isDark
              ? AppColors.backgroundColorDark
              : AppColors.backgroundColor,
      onDestinationSelected: (int index) {
        setState(() {
          _currentIndex = index;
        });
      },

      selectedIndex: _currentIndex,
      elevation: 10,
      backgroundColor:
          Provider.of<UiProvider>(context).isDark
              ? AppColors.backgroundColorDark
              : AppColors.backgroundColor,

      labelTextStyle: WidgetStateProperty.all(
        AppTextStyles.bodyMedium(context),
      ),
      destinations: [
        NavigationDestination(
          icon:
              _currentIndex == 0
                  ? Icon(
                    IconlyBold.home,
                    color:
                        Provider.of<UiProvider>(context).isDark
                            ? AppColors.backgroundColor
                            : AppColors.title,
                  )
                  : const Icon(IconlyBroken.home, color: AppColors.subTitle),
          label: "Home",
        ),

        NavigationDestination(
          icon:
              _currentIndex == 1
                  ? Icon(
                    IconlyBold.heart,
                    color:
                        Provider.of<UiProvider>(context).isDark
                            ? AppColors.backgroundColor
                            : AppColors.title,
                  )
                  : const Icon(IconlyLight.heart, color: AppColors.subTitle),
          label: "Favorites",
        ),
        NavigationDestination(
          icon:
              _currentIndex == 2
                  ? Icon(
                    IconlyBold.bag,
                    color:
                        Provider.of<UiProvider>(context).isDark
                            ? AppColors.backgroundColor
                            : AppColors.title,
                  )
                  : const Icon(IconlyLight.bag, color: AppColors.subTitle),
          label: "Cart",
        ),
        // NavigationDestination(
        //   icon:
        //       _currentIndex == 3
        //           ? const Icon(IconlyBold.profile, color: AppColors.title)
        //           : const Icon(IconlyLight.profile, color: AppColors.subTitle),
        //   label: "Profile",
        // ),
      ],
    );
  }
}
