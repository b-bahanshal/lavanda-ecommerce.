import 'package:flutter/material.dart';
import 'package:lavanda/core/theme/app_font_style.dart';

class CustomTitle extends StatelessWidget {
  const CustomTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        // textAlign: TextAlign.start,
        style: AppTextStyles.bodyLarge(context),
      ),
    );
  }
}
