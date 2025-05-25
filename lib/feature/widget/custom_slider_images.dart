import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSliderImages extends StatelessWidget {
  const CustomSliderImages({
    super.key,
    required this.image,
    this.borderRadius = 15.0,
    this.margin = const EdgeInsets.symmetric(horizontal: 5),
  });

  final ImageProvider image;
  final double borderRadius;
  final EdgeInsets margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius.r),
        image: DecorationImage(image: image, fit: BoxFit.fill),
      ),
    );
  }
}
