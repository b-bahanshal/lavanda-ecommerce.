import 'package:flutter/material.dart';
import 'package:lavanda/core/theme/app_colors.dart';

class CustomFlashSale extends StatelessWidget {
  const CustomFlashSale({
    required this.text,
    required this.color,
    required this.onTap,
    required this.textcolor,
    super.key,
  });
  final String text;
  final Color color;
  final Color textcolor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(width: 0.5, color: AppColors.title),
        ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: textcolor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
