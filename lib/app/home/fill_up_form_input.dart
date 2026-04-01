import 'package:e_gram/app/home/home_controller.dart';
import 'package:e_gram/utility/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class FillUpFormInput extends StatelessWidget {
  const FillUpFormInput({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Column(
      children: [
        Expanded(
          child: Container(
            width: Get.width,
            decoration: BoxDecoration(
              color: light,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                  Get.height / 18.9,
                ),
                topRight: Radius.circular(
                  Get.height / 18.9,
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(
                Get.height / 37.8,
              ),
              child: ListView(
                children: [
                  // Text
                  Text(
                    'Village (Gram Panchayat)',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 54,
                      fontWeight: FontWeight.w500,
                      color: dark,
                    ),
                  ),

                  SizedBox(
                    height: Get.height / 75.6,
                  ),

                  // Village Name Textfield
                  TextField(
                    controller: controller.village,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: gray100,
                      hintText: 'Enter village name',
                      hintStyle: TextStyle(
                        fontSize: Get.height / 50.4,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'krub',
                        color: grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide(color: primary),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.villageError.value == ''
                        ? SizedBox(height: 0)
                        : Padding(
                            padding: EdgeInsets.only(
                              top: Get.height / 252,
                            ),
                            child: Text(
                              controller.villageError.value,
                              style: TextStyle(
                                color: error,
                                fontFamily: 'krub',
                                fontSize: Get.height / 63,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                  ),

                  SizedBox(
                    height: Get.height / 37.8,
                  ),

                  // Text
                  Text(
                    'Taluka',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 54,
                      fontWeight: FontWeight.w500,
                      color: dark,
                    ),
                  ),

                  SizedBox(
                    height: Get.height / 75.6,
                  ),

                  // Taluka Name Textfield
                  TextField(
                    controller: controller.taluka,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: gray100,
                      hintText: 'Enter taluka name',
                      hintStyle: TextStyle(
                        fontSize: Get.height / 50.4,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'krub',
                        color: grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide(color: primary),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.talukaError.value == ''
                        ? SizedBox(height: 0)
                        : Padding(
                            padding: EdgeInsets.only(
                              top: Get.height / 252,
                            ),
                            child: Text(
                              controller.talukaError.value,
                              style: TextStyle(
                                color: error,
                                fontFamily: 'krub',
                                fontSize: Get.height / 63,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                  ),

                  SizedBox(
                    height: Get.height / 37.8,
                  ),

                  // Text
                  Text(
                    'District',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 54,
                      fontWeight: FontWeight.w500,
                      color: dark,
                    ),
                  ),

                  SizedBox(
                    height: Get.height / 75.6,
                  ),

                  // District Name Textfield
                  TextField(
                    controller: controller.district,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: gray100,
                      hintText: 'Enter District name',
                      hintStyle: TextStyle(
                        fontSize: Get.height / 50.4,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'krub',
                        color: grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide(
                          color: primary,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.districtError.value == ''
                        ? SizedBox(
                            height: 0,
                          )
                        : Padding(
                            padding: EdgeInsets.only(
                              top: Get.height / 252,
                            ),
                            child: Text(
                              controller.districtError.value,
                              style: TextStyle(
                                color: error,
                                fontFamily: 'krub',
                                fontSize: Get.height / 63,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                  ),

                  SizedBox(
                    height: Get.height / 37.8,
                  ),

                  // Text
                  Text(
                    'Description One',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 54,
                      fontWeight: FontWeight.w500,
                      color: dark,
                    ),
                  ),

                  SizedBox(
                    height: Get.height / 75.6,
                  ),

                  // Description One Textfield
                  TextField(
                    controller: controller.decOne,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: gray100,
                      hintText: 'Enter description',
                      hintStyle: TextStyle(
                        fontSize: Get.height / 50.4,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'krub',
                        color: grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide(color: primary),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.decOneError.value == ''
                        ? SizedBox(height: 0)
                        : Padding(
                            padding: EdgeInsets.only(
                              top: Get.height / 252,
                            ),
                            child: Text(
                              controller.decOneError.value,
                              style: TextStyle(
                                color: error,
                                fontFamily: 'krub',
                                fontSize: Get.height / 63,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                  ),

                  SizedBox(
                    height: Get.height / 37.8,
                  ),

                  // Text
                  Text(
                    'Description Two',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 54,
                      fontWeight: FontWeight.w500,
                      color: dark,
                    ),
                  ),

                  SizedBox(
                    height: Get.height / 75.6,
                  ),

                  // Description Two Textfield
                  TextField(
                    controller: controller.decTwo,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: gray100,
                      hintText: 'Enter description',
                      hintStyle: TextStyle(
                        fontSize: Get.height / 50.4,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'krub',
                        color: grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide(
                          color: primary,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.decTwoError.value == ''
                        ? SizedBox(height: 0)
                        : Padding(
                            padding: EdgeInsets.only(
                              top: Get.height / 252,
                            ),
                            child: Text(
                              controller.decTwoError.value,
                              style: TextStyle(
                                color: error,
                                fontFamily: 'krub',
                                fontSize: Get.height / 63,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                  ),

                  SizedBox(
                    height: Get.height / 37.8,
                  ),

                  // Text
                  Text(
                    'Description Three',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 54,
                      fontWeight: FontWeight.w500,
                      color: dark,
                    ),
                  ),

                  SizedBox(
                    height: Get.height / 75.6,
                  ),

                  // Description Three Textfield
                  TextField(
                    controller: controller.decThree,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: gray100,
                      hintText: 'Enter description',
                      hintStyle: TextStyle(
                        fontSize: Get.height / 50.4,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'krub',
                        color: grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide(
                          color: primary,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.decThreeError.value == ''
                        ? SizedBox(height: 0)
                        : Padding(
                            padding: EdgeInsets.only(
                              top: Get.height / 252,
                            ),
                            child: Text(
                              controller.decThreeError.value,
                              style: TextStyle(
                                color: error,
                                fontFamily: 'krub',
                                fontSize: Get.height / 63,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                  ),

                  SizedBox(
                    height: Get.height / 37.8,
                  ),

                  // Text
                  Text(
                    'Description Four',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 54,
                      fontWeight: FontWeight.w500,
                      color: dark,
                    ),
                  ),

                  SizedBox(
                    height: Get.height / 75.6,
                  ),

                  // Description Four Textfield
                  TextField(
                    controller: controller.decFour,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: gray100,
                      hintText: 'Enter description',
                      hintStyle: TextStyle(
                        fontSize: Get.height / 50.4,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'krub',
                        color: grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide(
                          color: primary,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          Get.height / 54,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.decFourError.value == ''
                        ? SizedBox(height: 0)
                        : Padding(
                            padding: EdgeInsets.only(
                              top: Get.height / 252,
                            ),
                            child: Text(
                              controller.decFourError.value,
                              style: TextStyle(
                                color: error,
                                fontFamily: 'krub',
                                fontSize: Get.height / 63,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                  ),

                  SizedBox(
                    height: Get.height / 37.8,
                  ),

                  /// ================= PAYMENT MODE =================
                  Row(
                    children: [
                      /// CASH
                      Obx(
                        () => GestureDetector(
                          onTap: () {
                            controller.cashCheckbox.value = true;
                            controller.chequeCheckbox.value = false;
                          },
                          child: Row(
                            children: [
                              Container(
                                width: Get.height / 42,
                                height: Get.height / 42,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    Get.height / 151.2,
                                  ),
                                  border: Border.all(
                                    color: controller.cashCheckbox.value ? Colors.transparent : grey,
                                    width: controller.cashCheckbox.value ? 0 : 2,
                                  ),
                                  color: controller.cashCheckbox.value ? primary : Colors.transparent,
                                ),
                                child: controller.cashCheckbox.value
                                    ? Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: Get.height / 47.25,
                                      )
                                    : const SizedBox(),
                              ),

                              SizedBox(
                                width: Get.height / 151.2,
                              ),

                              Text(
                                'Cash',
                                style: TextStyle(
                                  fontSize: Get.height / 54,
                                  fontFamily: 'krub',
                                  fontWeight: FontWeight.w500,
                                  color: primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(
                        width: Get.height / 75.6,
                      ),

                      /// CHEQUE
                      Obx(
                        () => GestureDetector(
                          onTap: () {
                            controller.chequeCheckbox.value = true;
                            controller.cashCheckbox.value = false;
                          },
                          child: Row(
                            children: [
                              Container(
                                width: Get.height / 42,
                                height: Get.height / 42,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    Get.height / 151.2,
                                  ),
                                  border: Border.all(
                                    color: controller.chequeCheckbox.value ? Colors.transparent : grey,
                                    width: controller.chequeCheckbox.value ? 0 : 2,
                                  ),
                                  color: controller.chequeCheckbox.value ? primary : Colors.transparent,
                                ),
                                child: controller.chequeCheckbox.value
                                    ? Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: Get.height / 47.25,
                                      )
                                    : const SizedBox(),
                              ),

                              SizedBox(
                                width: Get.height / 151.2,
                              ),

                              Text(
                                'Cheque',
                                style: TextStyle(
                                  fontSize: Get.height / 54,
                                  fontFamily: 'krub',
                                  fontWeight: FontWeight.w500,
                                  color: primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: Get.height / 37.8,
                  ),

                  /// ================= CHEQUE DETAILS =================
                  Obx(() {
                    if (!controller.chequeCheckbox.value) {
                      return const SizedBox();
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Cheque / Draft Number
                        TextField(
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: gray100,
                            hintText: 'Enter cheque or draft number',
                            hintStyle: TextStyle(
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: grey,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                Get.height / 54,
                              ),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                Get.height / 54,
                              ),
                              borderSide: BorderSide(
                                color: primary,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(
                          height: Get.height / 37.8,
                        ),

                        /// Bank Name
                        Text(
                          'Bank Name',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: Get.height / 54,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),

                        SizedBox(
                          height: Get.height / 75.6,
                        ),

                        TextField(
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: gray100,
                            hintText: 'Enter bank name',
                            hintStyle: TextStyle(
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: grey,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                Get.height / 54,
                              ),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                Get.height / 54,
                              ),
                              borderSide: BorderSide(
                                color: primary,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(
                          height: Get.height / 37.8,
                        ),

                        Text(
                          'Date',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: Get.height / 54,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),

                        // Input Design
                        Obx(
                          () => Container(
                            decoration: BoxDecoration(
                              color: gray100,
                              borderRadius: BorderRadius.circular(
                                Get.height / 54,
                              ),
                            ),
                            margin: EdgeInsets.only(
                              top: Get.height / 75.6,
                            ),
                            width: double.infinity,
                            // height: Get.height / 16.32,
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
                                  // bottom: Get.height / 75.6,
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
                                  color: grey,
                                ),
                                hintText: 'Select date',
                                hintStyle: TextStyle(
                                  color: grey,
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

                        SizedBox(
                          height: Get.height / 37.8,
                        ),
                      ],
                    );
                  }),

                  // ================= SAVE BUTTON =================
                  Obx(
                    () => GestureDetector(
                      onTap: () {
                        controller.saveUserData();
                      },
                      child: Container(
                        width: Get.width,
                        decoration: BoxDecoration(
                          color: primary,
                          borderRadius: BorderRadius.circular(
                            Get.height / 37.8,
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: Get.height / 58.15,
                        ),
                        child: Center(
                          child: Text(
                            controller.historyId.value != null ? 'Update' : 'Save',
                            style: TextStyle(
                              fontFamily: 'krub',
                              fontSize: Get.height / 42,
                              fontWeight: FontWeight.w600,
                              color: gray100,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
