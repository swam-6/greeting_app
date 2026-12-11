import 'package:flutter/material.dart';

import 'package:get/get.dart';

class GreetingController extends GetxController {
  final nameController = TextEditingController();

  final greetingMessage = ''.obs;
  final greetCount = 0.obs;

  void greetUser() {
    final name = nameController.text.trim();

    greetCount.value++;

    if (name.isEmpty) {
      greetingMessage.value = 'Please enter your name!';
    } else {
      greetingMessage.value = 'Hello, $name! Welcome to Datafusing.';
    }
  }

  void clearInput() {
    nameController.clear();
    greetingMessage.value = '';
    greetCount.value = 0;
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}