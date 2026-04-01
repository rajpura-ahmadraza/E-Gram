import 'package:e_gram/app/history/history_controller.dart';
import 'package:e_gram/utility/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SearchBottomsheet extends StatelessWidget {
  const SearchBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller Import
    final controller = Get.put(HistoryController());

    return SafeArea(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(
              Get.height / 25.02,
            ),
            topRight: Radius.circular(
              Get.height / 25.02,
            ),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(
                  left: Get.width / 15,
                  right: Get.width / 15,
                  bottom: Get.height / 44.47,
                  top: Get.height / 44.47,
                ),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(
                      Get.height / 25.02,
                    ),
                    topRight: Radius.circular(
                      Get.height / 25.02,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title
                    Text(
                      'Search',
                      style: TextStyle(
                        color: primary,
                        fontSize: Get.height / 50.4,
                        fontFamily: "krub",
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    // Close Button
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(
                        Icons.close,
                        size: Get.height / 37.8,
                        color: primary,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: Get.height / 37.8,
              ),

              // Invoice Number TextField Title
              Padding(
                padding: EdgeInsets.only(
                  left: Get.width / 18,
                  right: Get.width / 18,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invoice Number',
                      style: TextStyle(
                        fontFamily: 'krub',
                        fontSize: Get.height / 54,
                        fontWeight: FontWeight.w500,
                        color: dark,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: lightGrey.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                      ),
                      margin: EdgeInsets.only(
                        top: Get.height / 75.6,
                      ),
                      width: double.infinity,
                      child: TextField(
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\+?[0-9]*-?[0-9]*$'),
                          ),
                        ],
                        controller: controller.invoiceNo,
                        style: TextStyle(
                          textBaseline: TextBaseline.ideographic,
                          fontSize: Get.height / 50.4,
                          fontFamily: 'krub',
                          color: dark,
                          fontWeight: FontWeight.w500,
                        ),
                        cursorColor: primary,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(
                            right: Get.width / 24,
                            left: Get.width / 24,
                          ),
                          border: InputBorder.none,
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                            borderSide: BorderSide(color: primary),
                          ),
                          hintText: 'Enter Invoice Number',
                          hintStyle: TextStyle(
                            color: dark,
                            fontFamily: 'krub',
                            fontSize: Get.height / 57.85,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: Get.height / 37.8),

              // Select Date Input Field
              Padding(
                padding: EdgeInsets.only(
                  left: Get.width / 18,
                  right: Get.width / 18,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Date',
                      style: TextStyle(
                        fontFamily: 'krub',
                        fontSize: Get.height / 54,
                        fontWeight: FontWeight.w500,
                        color: dark,
                      ),
                    ),
                    Obx(
                      () => Container(
                        decoration: BoxDecoration(
                          color: lightGrey.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(
                            Get.height / 54,
                          ),
                        ),
                        margin: EdgeInsets.only(
                          top: Get.height / 75.6,
                        ),
                        width: double.infinity,
                        child: TextField(
                          readOnly: true,
                          onTap: () => controller.selectDate(context),
                          style: TextStyle(
                            textBaseline: TextBaseline.ideographic,
                            fontSize: Get.height / 50.4,
                            fontFamily: 'krub',
                            color: dark,
                            fontWeight: FontWeight.w500,
                          ),
                          cursorColor: primary,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.only(
                              top: Get.height / 75.6,
                              right: Get.width / 24,
                              left: Get.width / 24,
                            ),
                            border: InputBorder.none,
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                Get.height / 54,
                              ),
                              borderSide: BorderSide(
                                color: primary,
                              ),
                            ),
                            suffixIcon: Icon(
                              Icons.calendar_month_outlined,
                              size: Get.height / 42,
                              color: dark,
                            ),
                            hintText: 'Select date',
                            hintStyle: TextStyle(
                              color: dark,
                              fontFamily: 'krub',
                              fontSize: Get.height / 57.85,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          controller: TextEditingController(
                            text: controller.formattedDate.value,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: Get.height / 37.8,
              ),

              // Submit & Reset Button
              Padding(
                padding: EdgeInsets.only(
                  left: Get.width / 45,
                  right: Get.width / 45,
                  bottom: Get.height / 50.4,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Reset Button
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          controller.resetSearchValue();
                        },
                        child: Container(
                          height: Get.height / 15.19,
                          decoration: BoxDecoration(
                            color: lightGrey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(
                              Get.height / 47.25,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Reset',
                              style: TextStyle(
                                color: dark,
                                fontSize: Get.height / 54,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(
                      width: Get.height / 63,
                    ),

                    // Search Button
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                          controller.getOrderListDataLatest();
                        },
                        child: Container(
                          height: Get.height / 15.19,
                          decoration: BoxDecoration(
                            color: primary,
                            borderRadius: BorderRadius.circular(
                              Get.height / 47.25,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Search',
                              style: TextStyle(
                                color: lightGrey,
                                fontSize: Get.height / 54,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
