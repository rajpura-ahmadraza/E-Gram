import 'package:e_gram/app/history/history_controller.dart';
import 'package:e_gram/app/history/history_invoice_list.dart';
import 'package:e_gram/app/history/search_bottomsheet.dart';
import 'package:e_gram/utility/colors.dart';
import 'package:e_gram/utility/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:shimmer/shimmer.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller Import
    final controller = Get.put(HistoryController());

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: primary,
        body: SafeArea(
          child: Column(
            children: [
              // Header Design
              headerDesign(),

              Expanded(
                child: Container(
                  padding: EdgeInsets.only(
                    left: Get.width / 18,
                    right: Get.width / 18,
                    top: Get.height / 75.6,
                  ),
                  width: Get.width,
                  decoration: BoxDecoration(
                    color: light,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(
                        Get.height / 18.57,
                      ),
                      topRight: Radius.circular(
                        Get.height / 18.57,
                      ),
                    ),
                  ),
                  child: Obx(
                    () => controller.isLoading.value
                        ? invoiceListShimmerWidget()
                        : controller.historyList.isEmpty && !controller.isLoading.value
                        ? noDataFoundWidget()
                        : HistoryInvoiceList(),
                  ),
                ),
              ),

              // Footer Design
              footerDesign(),
            ],
          ),
        ),
      ),
    );
  }
}

// Header Design
Widget headerDesign() {
  return Column(
    children: [
      Center(
        child: Padding(
          padding: EdgeInsets.only(
            top: Get.height / 37.8,
            bottom: Get.height / 31.5,
            left: Get.height / 37.8,
            right: Get.height / 37.8,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: Get.height / 37.8,
                height: Get.height / 37.8,
              ),

              // Text
              Text(
                'History',
                style: TextStyle(
                  fontFamily: 'krub',
                  fontSize: Get.height / 27,
                  fontWeight: FontWeight.w700,
                  color: light,
                ),
              ),

              // Filter
              GestureDetector(
                onTap: () {
                  Get.bottomSheet(
                    SearchBottomsheet(),

                    barrierColor: dark.withValues(
                      alpha: 0.8,
                    ),
                  );
                },
                child: Container(
                  width: Get.height / 23.6,
                  decoration: BoxDecoration(
                    color: light.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(
                      Get.height / 7.56,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(
                      Get.height / 75.6,
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/filter.png',
                        width: Get.height / 38.7,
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
  );
}

// Footer Design
Widget footerDesign() {
  return Column(
    children: [
      Container(
        width: Get.width,
        decoration: BoxDecoration(color: primary),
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
                child: GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRouter.home);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: light),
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
                              'assets/images/home_icon_active.png',
                              width: Get.height / 30,
                            ),
                          ),

                          SizedBox(
                            width: 10,
                          ),

                          Text(
                            'Home',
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

              SizedBox(
                width: Get.height / 37.8,
              ),

              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRouter.history);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: light,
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
                          Center(
                            child: Image.asset(
                              'assets/images/history_icon_active.png',
                              width: Get.height / 30,
                            ),
                          ),

                          SizedBox(
                            width: 10,
                          ),

                          Text(
                            'History',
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
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget noDataFoundWidget() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      // Image Icon
      Image.asset(
        width: Get.height / 3.78,
        'assets/images/empty_icon.png',
      ),

      SizedBox(
        height: Get.height / 50.4,
      ),

      // Title Text
      Text(
        'Currently Empty',
        style: TextStyle(
          color: dark,
          fontSize: Get.height / 34.32,
          fontFamily: 'krub',
          fontWeight: FontWeight.w700,
        ),
        textAlign: TextAlign.center,
      ),

      SizedBox(
        height: Get.height / 50.4,
      ),

      Text(
        'No history data available for E-Gram Panchayat. Stay tuned for updates on its evolution, governance, digital transformation, and rural development initiatives.',
        style: TextStyle(
          color: dark.withOpacity(0.5),
          fontSize: Get.height / 54,
          fontFamily: 'krub',
          fontWeight: FontWeight.w400,
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );
}

Widget invoiceListShimmerWidget() {
  return SingleChildScrollView(
    child: Column(
      children: List.generate(
        7,
        (index) {
          return Column(
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: double.infinity,
                  height: Get.height / 5.04,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      Get.height / 47.25,
                    ),
                    color: Colors.grey[300],
                  ),
                ),
              ),
              SizedBox(
                height: Get.height / 50.4,
              ),
            ],
          );
        },
      ),
    ),
  );
}
