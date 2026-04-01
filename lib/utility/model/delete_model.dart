import 'package:e_gram/utility/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void deleteModel({required Function onOkTap}) {
  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          Get.height / 25.2,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Trash Icon
          Image.asset(
            'assets/images/Trash.png',
            width: Get.height / 12.81,
          ),

          Padding(
            padding: EdgeInsets.only(
              top: Get.height / 58.15,
              bottom: Get.height / 58.15,
            ),
            // Text
            child: Text(
              'Confirm Delete?',
              style: TextStyle(
                fontSize: Get.height / 47.25,
                fontWeight: FontWeight.w600,
                fontFamily: 'krub',
                color: error,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(
              bottom: Get.height / 44.47,
            ),
            // Text
            child: Text(
              'Are you sure you want to delete this record? This action cannot be undone.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Get.height / 54,
                fontWeight: FontWeight.w400,
                fontFamily: 'krub',
                color: grey,
              ),
            ),
          ),

          Row(
            children: [
              Expanded(
                // Cancel Button
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    height: Get.height / 15.12,
                    decoration: BoxDecoration(
                      color: light,
                      borderRadius: BorderRadius.circular(
                        Get.height / 7.56,
                      ),
                    ),
                    child: Center(
                      // Text
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontFamily: 'krub',
                          fontSize: Get.height / 54,
                          fontWeight: FontWeight.w500,
                          color: dark,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(
                width: Get.height / 44.47,
              ),

              Expanded(
                // Delete Button
                child: GestureDetector(
                  onTap: () async {
                    Get.back();
                    await onOkTap();
                  },
                  child: Container(
                    height: Get.height / 15.12,
                    decoration: BoxDecoration(
                      color: primary,
                      borderRadius: BorderRadius.circular(
                        Get.height / 7.56,
                      ),
                    ),
                    child: Center(
                      // Text
                      child: Text(
                        'Delete',
                        style: TextStyle(
                          fontFamily: 'krub',
                          fontSize: Get.height / 54,
                          fontWeight: FontWeight.w500,
                          color: light,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
    barrierDismissible: false,
    barrierColor: dark.withValues(
      alpha: 0.8,
    ),
  );
}
