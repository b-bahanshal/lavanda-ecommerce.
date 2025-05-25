import 'package:flutter/material.dart';

class AppTextStyles {
  static TextStyle headlineLarge(BuildContext context) {
    return Theme.of(context).textTheme.headlineLarge!.copyWith(
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle headlineMedium(BuildContext context) {
    return Theme.of(context).textTheme.headlineMedium!.copyWith(
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle headlineSmall(BuildContext context) {
    return Theme.of(context).textTheme.headlineSmall!.copyWith(
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle bodyLarge(
    BuildContext context,
    //  Color color
  ) {
    return Theme.of(context).textTheme.bodyLarge!.copyWith(
      // color: color
    );
  }

  static TextStyle bodyMedium(
    BuildContext context,
    //  Color color
  ) {
    return Theme.of(context).textTheme.bodyMedium!.copyWith(
      // color: color
    );
  }

  static TextStyle bodySmall(
    BuildContext context,
    //  Color color
  ) {
    return Theme.of(context).textTheme.bodySmall!.copyWith(
      // color: color
    );
  }
}
