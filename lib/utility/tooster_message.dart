import 'package:e_gram/utility/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

toasterMessage(String message, Color color) {
  Get.snackbar(
    '',
    '',
    snackPosition: SnackPosition.TOP,
    backgroundColor: color,
    titleText: const SizedBox.shrink(),
    messageText: Center(
      child: Text(
        message,
        style: TextStyle(
          color: light,
          fontSize: 14,
        ),
      ),
    ),
    margin: const EdgeInsets.all(10),
    padding: const EdgeInsets.symmetric(
      horizontal: 15,
      vertical: 10,
    ),
    borderRadius: 8,
    duration: const Duration(seconds: 3),
  );
}

appProgressBarIndicator() {
  Get.dialog(
    Stack(
      children: [
        Container(
          color: Colors.transparent,
        ),
        Center(
          child: LoadingAnimationWidget.threeArchedCircle(
            color: light,
            size: Get.height / 10.23,
          ),
        ),
      ],
    ),
    barrierDismissible: false,
  );
}
