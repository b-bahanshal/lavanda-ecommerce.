import 'dart:async';
import 'dart:convert';
import 'dart:io' show HttpException, SocketException;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:lavanda/core/comment_widget/app_bar_widget.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/core/theme/app_font_style.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';
import 'package:lavanda/feature/model/product_model.dart';
import 'package:lavanda/feature/model/product_provider.dart';
import 'package:lavanda/feature/model/wish_list_provider.dart';
import 'package:lavanda/feature/screen/cateogry_screen.dart';
import 'package:lavanda/feature/screen/product_details_screen.dart';
import 'package:lavanda/feature/screen/product_screen.dart';
import 'package:lavanda/feature/widget/custom_category.dart';
import 'package:lavanda/feature/widget/custom_slider.dart';
import 'package:lavanda/feature/widget/custom_slider_images.dart';
import 'package:lavanda/feature/widget/custom_title.dart';
import 'package:lavanda/feature/widget/custom_product_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  late Future<List<Product>> _productsFuture; // <-- هنا نخزن المستقبل

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http
          .get(Uri.parse('https://dummyjson.com/products?limit=600'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final List<dynamic> productsJson = data['products'];

        final products =
            productsJson.map((json) {
              return Product.fromJson(json);
            }).toList();

        print('Fetched ${products.length} products');
        return products;
      } else {
        print('Error: Request failed with status: ${response.statusCode}');
        throw HttpException(
          'Request failed with status: ${response.statusCode}',
        );
      }
    } on SocketException catch (e) {
      print('No internet connection: $e');
      throw 'No internet connection';
    } on TimeoutException catch (e) {
      print('Request timed out: $e');
      throw 'Request timed out';
    } on FormatException catch (e) {
      print('Invalid data format: $e');
      throw 'Invalid data format';
    } catch (e) {
      print('Unknown error: $e');
      throw 'Unknown error: ${e.toString()}';
    }
  }

  final List<ImageProvider> sliderImages = [
    AssetImage('assets/Img/slider_banner_2.png'),
    AssetImage('assets/Img/slider_banner_1.png'),
  ];

  @override
  void initState() {
    _productsFuture = fetchProducts(); // <-- نستدعي الدالة مرة واحدة فقط
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context);
    final isDark = Provider.of<UiProvider>(context).isDark;

    return Scaffold(
      appBar: AppBarWidget(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // Slider Title + See All
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTitle(title: "Special Offers"),
                  // CustomTimeClose(),
                ],
              ),
              SizedBox(height: 20.h),

              // Slider
              CustomSlider(
                itemCount: sliderImages.length,
                itemBuilder: (context, index, realIndex) {
                  return CustomSliderImages(image: sliderImages[index]);
                },
                height: 120.h,
                viewportFraction: 1,
              ),
              SizedBox(height: 20.h),

              // Categories (from products)
              FutureBuilder<List<Product>>(
                future: _productsFuture,
                builder: (context, snapshot) {
                  final productProvider = Provider.of<ProductProvider>(
                    context,
                    listen: false,
                  );

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: CircularProgressIndicator(
                        color: isDark ? AppColors.text : AppColors.title,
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

                    // تحديث ProductProvider بالمنتجات الجديدة
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      productProvider.setProducts(products);
                    });

                    // استخراج الفئات الفريدة
                    final uniqueCategories =
                        products
                            .map((product) => product.category)
                            .toSet()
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
                          final productWithImage = products.firstWhere(
                            (p) => p.category == category,
                          );

                          return Container(
                            margin: EdgeInsets.only(right: 10.h),
                            child: CustomCategory(
                              text: category,
                              imageUrl:
                                  productWithImage.thumbnail.isNotEmpty
                                      ? productWithImage.thumbnail
                                      : '',
                              color: AppColors.secondry,
                              onTap: () {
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

              SizedBox(height: 20.h),

              // Most Popular Title and Timer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTitle(title: "Most Popular"),

                  InkWell(
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductScreen(),
                        ),
                      );
                    },

                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 1,
                          color: isDark ? AppColors.text : AppColors.title,
                        ),
                      ),
                      child: Text(
                        "See All",
                        style: AppTextStyles.bodyMedium(context),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              // Products Grid
              FutureBuilder<List<Product>>(
                future: _productsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: CircularProgressIndicator(
                        color: isDark ? AppColors.text : AppColors.title,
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
                        mainAxisSpacing: 0,
                        crossAxisSpacing: 15,
                        childAspectRatio: 0.48.h,
                      ),
                      itemCount: 14,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return CustomProductContainer(
                          productName: product.title,
                          price: product.price,
                          stock: product.availabilityStatus,
                          imageUrl:
                              product.thumbnail.isNotEmpty
                                  ? product.thumbnail
                                  : '',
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
                            if (wishlist.wishlistItems.any(
                              (item) => item.id == product.id,
                            )) {
                              wishlist.removeFromWishlist(
                                product.id.toString(),
                              );
                            } else {
                              wishlist.addToWishlist(product);
                            }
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
