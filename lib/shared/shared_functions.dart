import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_colors.dart';

class SharedFunctions {
  static void showSnackBar(
      {required String title,
      required String description,
      Color backgroundColor = AppColors.greenColor}) {
    Get.snackbar(title, description,
        backgroundColor: backgroundColor, margin: const EdgeInsets.all(6));
  }
}
