import 'dart:async';
import 'dart:convert';
import 'dart:io' show HttpException, SocketException;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:store/core/comment_widget/app_bar_widget.dart';
import 'package:store/core/theme/app_colors.dart';
import 'package:store/core/theme/app_font_style.dart';
import 'package:store/feature/model/dark_mode_provider.dart';
import 'package:store/feature/model/product_model.dart';
import 'package:store/feature/model/product_provider.dart';
import 'package:store/feature/model/wish_list_provider.dart';
import 'package:store/feature/screen/cart_screen.dart';
import 'package:store/feature/screen/cateogry_screen.dart';
import 'package:store/feature/screen/product_details_screen.dart';
import 'package:store/feature/widget/custom_category.dart';
import 'package:store/feature/widget/custom_search_text_field.dart';
import 'package:store/feature/widget/custom_slider.dart';
import 'package:store/feature/widget/custom_slider_images.dart';
import 'package:store/feature/widget/custom_time_close.dart';
import 'package:store/feature/widget/custom_title.dart';
import 'package:store/feature/widget/custom_product_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0; // المتغير لتخزين الزر المختار

  String? imageUrl;

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http
          .get(Uri.parse('https://dummyjson.com/products'))
          .timeout(const Duration(seconds: 10)); // إضافة timeout

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final List<dynamic> productsJson = data['products'];

        return productsJson.map((json) {
          try {
            return Product.fromJson(json);
          } catch (e) {
            throw Exception('Failed to parse product: ${e.toString()}');
          }
        }).toList();
      } else {
        throw HttpException(
          'Request failed with status: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw 'No internet connection';
    } on TimeoutException {
      throw 'Request timed out';
    } on FormatException {
      throw 'Invalid data format';
    } on HttpException {
      rethrow; // إعادة رمي الاستثناءات الخاصة بـ HTTP
    } catch (e) {
      throw 'Unknown error: ${e.toString()}';
    }
  }

  // List clothCategories = [
  //   'ALL',
  //   'Shirt',
  //   'T-Shirt',
  //   'Pants',
  //   'Dress',
  //   'Skirt',
  //   'Shoes',
  //   'Jacket',
  //   'Hat',
  //   'Accessories',
  // ];
  // List categories = ['ALL', 'Man', 'Woman', 'Boy', 'Girl', 'Baby'];

  //  final ProductRepository _repository = ProductRepository();

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() async {
    try {
      final products = await fetchProducts();
      final productProvider = Provider.of<ProductProvider>(
        context,
        listen: false,
      );
      productProvider.setProducts(products);
    } catch (e) {
      print('Error fetching products: $e');
    }
  }

  final List<ImageProvider> sliderImages = [
    AssetImage('assets/Img/slider_banner_2.png'),
    AssetImage('assets/Img/slider_banner_1.png'),
  ];

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context);

    return Scaffold(
      // ========== APP BAR ==========
      appBar: AppBarWidget(
        title: "Mukalla, Yemen",
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => CartScreen()));
        },
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // ========== SEARCH BAR ==========
              CustomSearchTextField(
                hint: 'Search',
                prefixIcon: IconlyBroken.search,
                suffixIcon: IconlyLight.filter,
                filled: true,
                enabled: true,
              ),
              SizedBox(height: 20.h),

              // ========== SLIDER ==========
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTitle(title: "Spacial Offers"),
                  Text("See All", style: AppTextStyles.bodyMedium(context)),
                ],
              ),
              SizedBox(height: 20.h),

              CustomSlider(
                itemCount: sliderImages.length,
                itemBuilder: (context, index, realIndex) {
                  return CustomSliderImages(image: sliderImages[index]);
                },
                height: 120.h, // يمكنك تغيير الارتفاع
                viewportFraction: 1, // يمكنك تغيير حجم العنصر المعروض
              ),
              SizedBox(height: 20.h),

              // ========== CATEGORY ==========
              // CustomTitle(
              //   title: "Category",
              //   color: AppColors.title,
              //   fontSize: 18.sp,
              // ),
              FutureBuilder<List<Product>>(
                future: fetchProducts(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: CircularProgressIndicator(
                        color:
                            Provider.of<UiProvider>(
                                  context,
                                  listen: false,
                                ).isDark
                                ? AppColors.text
                                : AppColors.title,
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons
                                .signal_wifi_statusbar_connected_no_internet_4_outlined,
                            color: AppColors.subTitle,
                          ),
                          SizedBox(width: 10.w),
                          Text("Check your connection"),
                        ],
                      ),
                    );
                  } else if (snapshot.hasData) {
                    final products = snapshot.data!;

                    // استخراج الفئات الفريدة لتجنب التكرار
                    final uniqueCategories =
                        products
                            .map((product) => product.category)
                            .toSet() // تحويل إلى مجموعة لتجنب التكرار
                            .toList();

                    return Container(
                      height: 85.h,
                      padding: EdgeInsets.symmetric(vertical: 10),
                      width: double.maxFinite,
                      child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: uniqueCategories.length,
                        itemBuilder: (context, index) {
                          final category = uniqueCategories[index];

                          // البحث عن أول منتج يحتوي على هذه الفئة لاستخدام صورته
                          final productWithImage = products.firstWhere(
                            (product) => product.category == category,
                          );

                          return Container(
                            margin: EdgeInsets.only(right: 35),
                            child: CustomCategory(
                              text: category, // النص هو اسم الفئة (String)
                              imageUrl:
                                  productWithImage
                                      .thumbnail, // استخدام صورة المنتج كصورة للفئة
                              color: AppColors.secondry,
                              onTap: () {
                                // // التنقل إلى صفحة الفئة عند الضغط

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) =>
                                            CateogryScreen(category: category),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    return const Center(child: Text('No categories found.'));
                  }
                },
              ),

              // ========== Most Populer ==========
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTitle(title: "Most Populer"),
                  CustomTimeClose(),
                ],
              ),

              // Container(
              //   height: 60.h,
              //   padding: EdgeInsets.symmetric(vertical: 10),
              //   width: double.maxFinite,
              //   child: ListView.builder(
              //     shrinkWrap: true,
              //     scrollDirection: Axis.horizontal,
              //     itemCount: categories.length,
              //     itemBuilder: (context, index) {
              //       bool isSelected =
              //           index == selectedIndex; // تحقق إذا كان الزر هو المختار
              //       return Container(
              //         margin: EdgeInsets.only(right: 10),
              //         child: GestureDetector(
              //           onTap: () {
              //             setState(() {
              //               selectedIndex = index; // تحديث الزر المختار
              //             });
              //           },
              //           child: CustomFlashSale(
              //             text: categories[index],
              //             onTap: () {
              //               setState(() {
              //                 selectedIndex = index; // تحديث الزر المختار
              //               });
              //             },
              //             color:
              //                 isSelected
              //                     ? AppColors.primary
              //                     : AppColors.backgroundColor,
              //             textcolor:
              //                 isSelected ? AppColors.text : AppColors.title,
              //           ),
              //         ),
              //       );
              //     },
              //   ),
              // ),
              SizedBox(height: 20.h),

              // ========== CUSTOM PRODUCT CONTAINER ==========
              FutureBuilder<List<Product>>(
                future: fetchProducts(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: CircularProgressIndicator(
                        color:
                            Provider.of<UiProvider>(
                                  context,
                                  listen: false,
                                ).isDark
                                ? AppColors.text
                                : AppColors.title,
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons
                                .signal_wifi_statusbar_connected_no_internet_4_outlined,
                            color: AppColors.subTitle,
                          ),
                          SizedBox(width: 10.w),
                          Text("Check your connection"),
                        ],
                      ),
                    );
                  } else if (snapshot.hasData) {
                    final products = snapshot.data!;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 15,
                        childAspectRatio: 0.6,
                      ),

                      itemCount:
                          products
                              .length, // استخدام عدد المنتجات الفعلي بدلاً من 10

                      itemBuilder: (context, index) {
                        final product = products[index];
                        return CustomProductContainer(
                          productName: product.title,
                          price: product.price,
                          stock: product.stock,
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
                          isFavorite: wishlist.wishlistItems.any(
                            (item) => item.id == product.id,
                          ),
                          onFavoriteTap: () {
                            // if (wishlist.wishlistItems.any(
                            //   (item) => item.id == product.id,
                            // )) {
                            //   wishlist.removeFromWishlist(
                            //     product.id.toString(),
                            //   );
                            // } else {
                            //   wishlist.addToWishlist(product);
                            // }
                          },
                          rating: product.rating,
                        );
                      },
                    );
                  } else {
                    return const Center(child: Text('No products found.'));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
