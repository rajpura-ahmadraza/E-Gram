import 'package:e_gram/app/home/fill_up_form_input.dart';
import 'package:e_gram/utility/colors.dart';
import 'package:e_gram/utility/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: primary,
        body: SafeArea(
          child: Column(
            children: [
              Column(
                children: [
                  // Text
                  Center(
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: Get.height / 37.8,
                        bottom: Get.height / 37.8,
                      ),
                      child: Text(
                        'Fill-up Form',
                        style: TextStyle(
                          fontFamily: 'krub',
                          fontSize: Get.height / 27,
                          fontWeight: FontWeight.w700,
                          color: light,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Expanded(
                child: FillUpFormInput(),
              ),

              Column(
                children: [
                  Container(
                    width: Get.width,
                    decoration: BoxDecoration(
                      color: primary,
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: Get.height / 37.8,
                        bottom: Get.height / 37.8,
                        left: Get.height / 25.2,
                        right: Get.height / 25.2,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            // Home Box
                            child: Container(
                              decoration: BoxDecoration(
                                color: light,
                                borderRadius: BorderRadius.circular(
                                  Get.height / 34.36,
                                ),
                              ),
                              // Home Icon
                              child: Padding(
                                padding: EdgeInsets.all(
                                  Get.height / 63,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Center(
                                      child: Image.asset(
                                        'assets/images/home_icon.png',
                                        width: Get.height / 30,
                                      ),
                                    ),

                                    SizedBox(
                                      width: Get.height / 75.6,
                                    ),

                                    Text(
                                      'Home',
                                      style: TextStyle(
                                        fontFamily: 'krub',
                                        fontSize: Get.height / 42,
                                        fontWeight: FontWeight.w700,
                                        color: primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          SizedBox(
                            width: Get.height / 37.8,
                          ),

                          // History Box
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Get.toNamed(AppRouter.history);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: light),
                                  borderRadius: BorderRadius.circular(
                                    Get.height / 34.36,
                                  ),
                                ),
                                // History Icon
                                child: Padding(
                                  padding: EdgeInsets.all(
                                    Get.height / 63,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/images/history_icon.png',
                                        width: Get.height / 30,
                                      ),

                                      SizedBox(
                                        width: Get.height / 75.6,
                                      ),

                                      Text(
                                        'History',
                                        style: TextStyle(
                                          fontFamily: 'krub',
                                          fontSize: Get.height / 42,
                                          fontWeight: FontWeight.w700,
                                          color: light,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
