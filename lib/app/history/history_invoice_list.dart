import 'package:e_gram/app/history/history_controller.dart';
import 'package:e_gram/app/home/home_controller.dart';
import 'package:e_gram/utility/colors.dart';
import 'package:e_gram/utility/model/delete_model.dart';
import 'package:e_gram/utility/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HistoryInvoiceList extends StatelessWidget {
  const HistoryInvoiceList({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller Import
    final controller = Get.put(HistoryController());

    return Obx(
      () => ListView.builder(
        controller: controller.scrollController,
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: controller.historyList.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              Container(
                margin: EdgeInsets.only(
                  top: Get.height / 75.6,
                  bottom: Get.height / 75.6,
                ),
                decoration: BoxDecoration(
                  color: controller.colorList[index % controller.colorList.length],
                  borderRadius: BorderRadius.circular(
                    Get.height / 25.02,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Invoice Box
                              Container(
                                width: Get.width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    Get.height / 25.2,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(
                                    Get.height / 37.8,
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          // Text
                                          Text(
                                            'Invoice No : ${controller.historyList[index]['invoice_number'].toString()}',
                                            style: TextStyle(
                                              fontFamily: 'krub',
                                              fontSize: Get.height / 42,
                                              fontWeight: FontWeight.w700,
                                              color: dark,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              // Edit Icon
                                              GestureDetector(
                                                onTap: () {
                                                  if (Get.isSnackbarOpen) {
                                                    return;
                                                  } else {
                                                    Get.delete<HomeController>();

                                                    Get.toNamed(
                                                      AppRouter.home,
                                                      arguments: {
                                                        'historyId': controller.historyList[index]['id'].toString(),
                                                      },
                                                    );
                                                  }
                                                },
                                                child: Image.asset(
                                                  'assets/images/edit_icon.png',
                                                  width: Get.height / 58.15,
                                                ),
                                              ),

                                              SizedBox(
                                                width: Get.height / 100,
                                              ),

                                              // Line Icon
                                              Container(
                                                height: 20,
                                                decoration: BoxDecoration(
                                                  border: Border(
                                                    right: BorderSide(
                                                      color: light,
                                                      width: 2,
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              SizedBox(
                                                width: Get.height / 100,
                                              ),

                                              // Delete Icon
                                              GestureDetector(
                                                onTap: () {
                                                  String saveId = controller.historyList[index]['id'].toString();

                                                  deleteModel(
                                                    onOkTap: () async {
                                                      await controller.deleteInvoiceData(saveId);

                                                      controller.currentPage = 0;

                                                      await controller.deleteInvoiceListData();
                                                      controller.update();
                                                    },
                                                  );
                                                },
                                                child: Image.asset(
                                                  'assets/images/delete.png',
                                                  width: Get.height / 63,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          // Clock Icon
                                          Image.asset(
                                            'assets/images/acute.png',
                                            width: Get.height / 50.4,
                                            color: grey,
                                          ),

                                          SizedBox(
                                            width: Get.height / 151.2,
                                          ),

                                          // Text
                                          Text(
                                            controller.historyList[index]['created_at'].toString(),
                                            style: TextStyle(
                                              fontFamily: 'krub',
                                              fontSize: Get.height / 50.4,
                                              fontWeight: FontWeight.w400,
                                              color: grey,
                                            ),
                                          ),
                                        ],
                                      ),

                                      SizedBox(
                                        height: Get.height / 37.8,
                                      ),

                                      Row(
                                        children: [
                                          Expanded(
                                            // Invoice Box
                                            child: GestureDetector(
                                              onTap: () {
                                                String saveId = controller.historyList[index]['id'].toString();

                                                controller.downloadInvoice(saveId);
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: light,
                                                  borderRadius: BorderRadius.circular(
                                                    Get.height / 47.25,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                    top: Get.height / 58.15,
                                                    bottom: Get.height / 58.15,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      // Upload Icon
                                                      Image.asset(
                                                        'assets/images/upload.png',
                                                        width: Get.height / 47.25,
                                                      ),

                                                      SizedBox(
                                                        width: Get.height / 94.5,
                                                      ),

                                                      // Text
                                                      Text(
                                                        'Invoice',
                                                        style: TextStyle(
                                                          fontFamily: 'krub',
                                                          fontSize: Get.height / 47.25,
                                                          fontWeight: FontWeight.w500,
                                                          color: grey,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                          SizedBox(
                                            width: Get.height / 58.15,
                                          ),

                                          Expanded(
                                            // Receipt Box
                                            child: GestureDetector(
                                              onTap: () {
                                                String saveId = controller.historyList[index]['id'].toString();

                                                controller.downloadReceipt(saveId);
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: light,
                                                  borderRadius: BorderRadius.circular(
                                                    Get.height / 47.25,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                    top: Get.height / 58.15,
                                                    bottom: Get.height / 58.15,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      // Upload Icon
                                                      Image.asset(
                                                        'assets/images/upload.png',
                                                        width: Get.height / 47.25,
                                                      ),

                                                      SizedBox(
                                                        width: Get.height / 94.5,
                                                      ),

                                                      // Text
                                                      Text(
                                                        'Receipt',
                                                        style: TextStyle(
                                                          fontFamily: 'krub',
                                                          fontSize: Get.height / 47.25,
                                                          fontWeight: FontWeight.w500,
                                                          color: grey,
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
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Obx(
                () => controller.historyList.length < controller.getTotalCountInvoiceList.value
                    ? controller.isLoading.value && index == controller.historyList.length - 1
                          ? Padding(
                              padding: EdgeInsets.only(
                                bottom: Get.height / 37.8,
                                top: Get.height / 75.6,
                              ),
                              child: CircularProgressIndicator(
                                color: primary,
                              ),
                            )
                          : SizedBox()
                    : SizedBox(),
              ),
            ],
          );
        },
      ),
    );
  }
}
