import 'dart:convert';
import 'package:e_gram/utility/colors.dart';
import 'package:e_gram/utility/common_rest_api.dart';
import 'package:e_gram/utility/environment.dart';
import 'package:e_gram/utility/routes.dart';
import 'package:e_gram/utility/tooster_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HomeController extends GetxController {
  RxBool cashCheckbox = true.obs;
  RxBool chequeCheckbox = false.obs;

  // Date Picker
  var selectedDate = DateTime.now().obs;
  RxString formattedDate = ''.obs;
  RxString dateToSendToApi = ''.obs;

  // Product Details Save Data map
  RxMap<String, dynamic> historyEditData = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
  }

  var historyId = RxnString();

  @override
  void onReady() {
    super.onReady();
    var arguments = Get.arguments;

    if (arguments != null && arguments['historyId'] != null) {
      historyId.value = arguments['historyId'].toString();
      getEditHistoryData();
    } else {
      historyId.value = null;
    }
  }

  // Select Date Function

  void selectDate(BuildContext context) async {
    try {
      DateTime today = DateTime.now();
      DateTime lastDate = DateTime(
        today.year,
        today.month,
        today.day,
      );

      // Ensure initialDate is not after lastDate
      DateTime initialDate = selectedDate.value.isAfter(lastDate) ? lastDate : selectedDate.value;

      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initialDate,
        firstDate: DateTime(1990),
        lastDate: lastDate,
      );

      if (picked != null && picked != selectedDate.value) {
        selectedDate.value = picked;
        formattedDate.value = DateFormat('dd-MM-yyyy').format(picked);
        formattedDate.value = DateFormat('dd-MM-yyyy').format(picked);
        dateToSendToApi.value = DateFormat('yyyy-MM-dd').format(picked);
      }
    } catch (e) {
      print(e);
    }
  }

  // Input Controllers

  TextEditingController village = TextEditingController();
  TextEditingController taluka = TextEditingController();
  TextEditingController district = TextEditingController();
  TextEditingController decOne = TextEditingController();
  TextEditingController decTwo = TextEditingController();
  TextEditingController decThree = TextEditingController();
  TextEditingController decFour = TextEditingController();
  TextEditingController chequeNo = TextEditingController();
  TextEditingController bankName = TextEditingController();

  // Error Variable

  RxString villageError = ''.obs;
  RxString talukaError = ''.obs;
  RxString districtError = ''.obs;
  RxString decOneError = ''.obs;
  RxString decTwoError = ''.obs;
  RxString decThreeError = ''.obs;
  RxString decFourError = ''.obs;

  // Village Validation

  void validateVillage(String value) {
    if (value.isEmpty) {
      villageError.value = 'Village name is required';
    } else {
      villageError.value = '';
    }
  }

  // Taluka Validation

  void validateTaluka(String value) {
    if (value.isEmpty) {
      talukaError.value = 'Taluka name is required';
    } else {
      talukaError.value = '';
    }
  }

  // District Validation

  void validateDistrict(String value) {
    if (value.isEmpty) {
      districtError.value = 'District name is required';
    } else {
      districtError.value = '';
    }
  }

  // DecOne Validation

  void validateDecOne(String value) {
    if (value.isEmpty) {
      decOneError.value = 'Description price is required';
    } else {
      decOneError.value = '';
    }
  }

  // DecTwo Validation

  void validateDecTwo(String value) {
    if (value.isEmpty) {
      decTwoError.value = 'Description price is required';
    } else {
      decTwoError.value = '';
    }
  }

  // DecThree Validation

  void validateDecThree(String value) {
    if (value.isEmpty) {
      decThreeError.value = 'Description price is required';
    } else {
      decThreeError.value = '';
    }
  }

  // DecFour Validation

  void validateDecFour(String value) {
    if (value.isEmpty) {
      decFourError.value = 'Description price is required';
    } else {
      decFourError.value = '';
    }
  }

  void saveUserData() {
    // Perform validations

    if (village.text == '') {
      villageError.value = 'Village name is required';
    }
    if (taluka.text == '') {
      talukaError.value = 'Taluka name is required';
    }
    if (district.text == '') {
      districtError.value = 'District name is required';
    }
    if (decOne.text == '') {
      decOneError.value = 'Description price is required';
    }
    if (decTwo.text == '') {
      decTwoError.value = 'Description price is required';
    }
    if (decThree.text == '') {
      decThreeError.value = 'Description price is required';
    }
    if (decFour.text == '') {
      decFourError.value = 'Description price is required';
    }

    // Check if there are no validation errors

    if (villageError.value == '' &&
        village.text.isNotEmpty &&
        talukaError.value == '' &&
        taluka.text.isNotEmpty &&
        districtError.value == '' &&
        district.text.isNotEmpty &&
        decOneError.value == '' &&
        decOne.text.isNotEmpty &&
        decTwoError.value == '' &&
        decTwo.text.isNotEmpty &&
        decThreeError.value == '' &&
        decThree.text.isNotEmpty &&
        decFourError.value == '' &&
        decFour.text.isNotEmpty) {
      // All validations passed, call the SaveData function

      saveData();
    }
  }

  // Data Save
  Future<void> saveData() async {
    if (Get.isSnackbarOpen) return;

    try {
      // Loader Show
      appProgressBarIndicator();

      String getPaymentMethod() {
        if (chequeCheckbox.value) return 'cash';
        if (chequeCheckbox.value) return 'cheque';

        return '';
      }

      // Set Params
      var params = {
        'panchayat_name': village.text,
        'taluko': taluka.text,
        'district': district.text,
        'description_price_1': decOne.text,
        'description_price_2': decTwo.text,
        'description_price_3': decThree.text,
        'description_price_4': decFour.text,
        'payment_method': getPaymentMethod(),
        'cheque_no': chequeNo.text,
        'bank_name': bankName.text,
        'cheque_date': formattedDate.value,
      };

      if (historyId.value != null && historyId.value!.isNotEmpty) {
        params['id'] = historyId.value!;
      }

      final response = await ApiServices.postPublicSingle(
        Environment.dataSaveInvoice,
        params,
      );

      var responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        _clearInputs();

        Get.back();

        toasterMessage(responseData['message'], success);

        Get.offAllNamed(AppRouter.history);
      } else {
        Get.back();

        toasterMessage(responseData['message'], error);
      }
    } catch (e) {
      Get.back();

      print(e);
    }
  }

  // Clear Inputs
  void _clearInputs() {
    village.clear();
    taluka.clear();
    district.clear();
    decOne.clear();
    decTwo.clear();
    decThree.clear();
    decFour.clear();
    chequeNo.clear();
    bankName.clear();
    formattedDate.value = '';
  }

  // Edit
  Future<void> getEditHistoryData() async {
    if (Get.isSnackbarOpen) return;

    try {
      appProgressBarIndicator();

      final response = await ApiServices.postPublicSingle(
        '${Environment.editInvoiceData}/$historyId',
        {},
      );

      var responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        historyEditData.value = responseData['data'] ?? {};

        village.text = historyEditData['panchayat_name'].toString();
        taluka.text = historyEditData['taluko'].toString();
        district.text = historyEditData['district'].toString();
        decOne.text = historyEditData['description_price_1'].toString();
        decTwo.text = historyEditData['description_price_2'].toString();
        decThree.text = historyEditData['description_price_3'].toString();
        decFour.text = historyEditData['description_price_4'].toString();
        chequeNo.text = historyEditData['cheque_no']?.toString() ?? '';
        bankName.text = historyEditData['bank_name']?.toString() ?? '';
        formattedDate.value = historyEditData['cheque_date']?.toString() ?? '';
        String paymentMethods = historyEditData['payment_method']?.toString() ?? '';

        if (paymentMethods == 'cash') {
          cashCheckbox.value = true;
          chequeCheckbox.value = false;
        } else if (paymentMethods == 'cheque') {
          cashCheckbox.value = false;
          chequeCheckbox.value = true;
        } else {
          cashCheckbox.value = false;
          chequeCheckbox.value = false;
        }

        Get.back();
      } else {
        Get.back();

        toasterMessage(
          responseData['message'],
          error,
        );
      }
    } catch (e) {
      Get.back();
      print(e);
    }
  }
}
