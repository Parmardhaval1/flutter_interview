import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ServiceController extends GetxController {
  final TextEditingController noteController = TextEditingController();

  Future<void> loadNote(int ServiceId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    noteController.text = prefs.getString("note_$ServiceId") ?? "";
  }

  Future<void> saveNote(int serviceId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString("note_$serviceId", noteController.text);
    Get.snackbar("Success", "Note Saved Successfully");
  }

  @override
  void onClose() {
    noteController.dispose();
    super.onClose();
  }
}
