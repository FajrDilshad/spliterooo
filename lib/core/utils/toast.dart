import 'package:get/get.dart';
import 'package:flutter/material.dart';

class Toast {
  static void showError(String message) {
    Get.snackbar('Error', message, backgroundColor: Colors.redAccent, colorText: Colors.white);
  }

  static void showSuccess(String message) {
    Get.snackbar('Success', message, backgroundColor: Colors.green, colorText: Colors.white);
  }

  static void showInfo(String message) {
    Get.snackbar('Info', message, backgroundColor: Colors.blueGrey, colorText: Colors.white);
  }
}
