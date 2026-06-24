import 'package:flutter/material.dart';
import 'package:flutter_interview/home/widgets/home_screen.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isLoggedin', true);
    await prefs.setString('username', nameController.text.trim());
    await prefs.setString('mobile', mobileController.text.trim());

    Get.off(() => HomeScreen());
  }

  @override
  void onClose() {
    nameController.dispose();
    mobileController.dispose();
    super.onClose();
  }
}