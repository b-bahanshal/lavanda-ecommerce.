import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';

class CustomSlider extends StatefulWidget {
  const CustomSlider({
    super.key,
    required this.itemBuilder,
    required this.itemCount,
    this.height = 130,
    this.autoPlay = true,
    this.viewportFraction = 1.0,
    this.showDots = true,
  });

  final Widget Function(BuildContext, int, int) itemBuilder;
  final int itemCount;
  final double height;
  final bool autoPlay;
  final double viewportFraction;
  final bool showDots;

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: widget.itemCount,
          itemBuilder: widget.itemBuilder,
          options: CarouselOptions(
            autoPlay: widget.autoPlay,
            height: widget.height.h,
            viewportFraction: widget.viewportFraction,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
            autoPlayInterval: const Duration(seconds: 3),
            enlargeCenterPage: true,
          ),
        ),
        if (widget.showDots && widget.itemCount > 1)
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.itemCount,
                (index) => Container(
                  width: 8.w,
                  height: 8.h,
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentIndex == index
                            ? Provider.of<UiProvider>(context).isDark
                                ? AppColors.backgroundColor
                                : AppColors.title
                            // النقطة النشطة
                            : Colors.grey.withOpacity(0.5), // النقاط غير النشطة
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
