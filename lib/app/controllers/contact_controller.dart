import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ContactController extends GetxController {
  void submitForm(Map<String, dynamic> formData) {
    // In a real app, you would send this data to a server/API
    print("Form Data: $formData");

    // Show a success message
    Get.snackbar(
      'Success!',
      'Your message has been sent successfully.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      margin: const EdgeInsets.all(20),
    );
  }
}