import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';
import 'package:lavanda/feature/model/product_provider.dart';
import 'package:lavanda/feature/model/wish_list_provider.dart';
import 'package:lavanda/feature/screen/product_details_screen.dart';
import 'package:lavanda/feature/widget/custom_product_container.dart';
import 'package:lavanda/feature/widget/custom_search_text_field.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late ScrollController _scrollController;
  final int _limit = 10;
  int _skip = 0;
  bool _isLoadingMore = false;
  late Future<void> _initialFetch;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    final productProvider = Provider.of<ProductProvider>(
      context,
      listen: false,
    );
    productProvider.clearProducts();
    _initialFetch = productProvider.fetchProducts(limit: _limit, skip: _skip);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      _loadMoreProducts();
    }
  }

  void _loadMoreProducts() {
    if (_isLoadingMore) return;

    setState(() => _isLoadingMore = true);
    _skip += _limit;

    Provider.of<ProductProvider>(context, listen: false)
        .fetchProducts(limit: _limit, skip: _skip)
        .then((_) => setState(() => _isLoadingMore = false))
        .catchError((e) => setState(() => _isLoadingMore = false));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<UiProvider>(context).isDark;
    final wishlist = Provider.of<WishlistProvider>(context);

    // تحديد لون مؤشر التحميل حسب الوضع
    final loadingColor = isDark ? Colors.white : AppColors.backgroundColorDark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            isDark ? AppColors.backgroundColorDark : AppColors.backgroundColor,
        surfaceTintColor:
            isDark ? AppColors.backgroundColorDark : AppColors.backgroundColor,
        elevation: 0.05,
        shadowColor:
            isDark ? AppColors.backgroundColor : AppColors.backgroundColorDark,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 25.w,
            height: 25.h,
            margin: const EdgeInsets.only(left: 20),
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
        title: const Text("PRODUCT"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 20.0,
              top: 30,
              right: 20.0,
              bottom: 10.0,
            ),
            child: CustomSearchTextField(
              hint: 'Search',
              prefixIcon: IconlyBroken.search,
              suffixIcon: IconlyLight.filter,
              filled: true,
              enabled: true,
              onChanged: (query) {
                Provider.of<ProductProvider>(
                  context,
                  listen: false,
                ).searchProductsByName(query);
              },
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: _initialFetch,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(color: loadingColor),
                  );
                } else if (snapshot.hasError) {
                  return const Center(child: Text("Failed to load products."));
                } else {
                  return Consumer<ProductProvider>(
                    builder: (context, productProvider, child) {
                      final products = productProvider.allProducts;

                      if (products.isEmpty) {
                        return const Center(child: Text("No products found."));
                      }

                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 16.h,
                        ),
                        child: GridView.builder(
                          controller: _scrollController,
                          itemCount: products.length + (_isLoadingMore ? 1 : 0),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 15,
                                childAspectRatio: 0.6,
                              ),
                          itemBuilder: (context, index) {
                            if (index < products.length) {
                              final product = products[index];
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
                                          (context) => ProductDetailsScreen(
                                            product: product,
                                          ),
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
                            } else {
                              // Loading indicator for pagination at the bottom
                              return Center(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16.h),
                                  child: CircularProgressIndicator(
                                    color: loadingColor,
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
