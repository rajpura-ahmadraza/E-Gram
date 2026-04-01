import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:e_gram/utility/colors.dart';
import 'package:e_gram/utility/common_rest_api.dart';
import 'package:e_gram/utility/environment.dart';
import 'package:e_gram/utility/tooster_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class HistoryController extends GetxController {
  // Date Formatter
  var selectedDate = DateTime.now().obs;
  RxString formattedDate = ''.obs;
  RxString dateToSendToApi = ''.obs;

  // Input Controllers
  TextEditingController invoiceNo = TextEditingController();

  // History List Variable
  RxList<dynamic> historyList = [].obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingPagination = false.obs;

  // Save Input Data Variable
  var invoiceNoSaveData = '';
  var invoiceDateSaveData = '';

  TextEditingController invoiceController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  // Select Date
  Future<void> selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      formattedDate.value = DateFormat('dd-MM-yyyy').format(pickedDate);
      dateController.text = formattedDate.value;
    }
  }

  void reset() {
    invoiceController.clear();
    dateController.clear();
    formattedDate.value = '';
  }

  int currentPage = 1;

  // Count
  RxInt getTotalCountInvoiceList = 0.obs;

  // Scroll Controller
  ScrollController scrollController = ScrollController();

  // Color Variable
  List<Color> colorList = [
    Color(0xffF2E3F3),
    Color(0xffEAEBDB),
    Color(0xffDFF3E3),
    Color(0xffE3F2FD),
    Color(0xffFDE2E4),
    Color(0xffFFF3CD),
    Color(0xffDFF6FF),
    Color(0xffE9D8FD),
  ];

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_scrollListener);
    getOrderListDataLatest();
  }

  // List API
  Future<void> getOrderListDataLatest() async {
    isLoading.value = true;

    try {
      var param = Map<String, dynamic>();

      param['sort_coloumn'] = 'created_at';
      param['sort_order'] = 'DESC';
      param['page'] = '1';
      param['limit_per_page'] = '5';
      param['search_filed'] = dateToSendToApi.value;
      param['invoice_number'] = invoiceNo.text;

      final response = await ApiServices.postPublicSingle(
        Environment.invoiceList,
        param,
      );

      final responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        getTotalCountInvoiceList.value = responseData['data']['total'];

        List<dynamic> getInvoiceDataList = responseData['data']['data'] ?? [];

        if (getInvoiceDataList.isNotEmpty) {
          historyList.value = getInvoiceDataList;
        }

        invoiceNoSaveData = invoiceNo.text;
        invoiceDateSaveData = dateToSendToApi.value;

        invoiceNo.clear();
        formattedDate.value = '';

        // Loader
        isLoading.value = false;
      } else {
        // Loader
        isLoading.value = false;

        historyList.value = [];

        invoiceNo.clear();
        formattedDate.value = '';

        toasterMessage(
          responseData['message'],
          error,
        );
      }
    } catch (e) {
      // Loader
      isLoading.value = false;

      invoiceNo.clear();
      formattedDate.value = '';

      historyList.value = [];
    }
  }

  // Pagination Add
  Future<void> getInvoiceDataListPagination() async {
    if (Get.isSnackbarOpen || isLoadingPagination.value) return;

    isLoadingPagination.value = true;

    currentPage++;

    if (historyList.length < getTotalCountInvoiceList.value) {
      try {
        var param = Map<String, dynamic>();

        param['limit_per_page'] = '5';
        param['sort_coloumn'] = 'created_at';
        param['sort_order'] = 'DESC';
        param['page'] = currentPage.toString();
        param['search_filed'] = invoiceDateSaveData;
        param['invoice_number'] = invoiceNoSaveData;

        final response = await ApiServices.postPublicSingle(
          Environment.invoiceList,
          param,
        );

        final responseData = jsonDecode(response.body) as Map<String, dynamic>;

        if (response.statusCode == 200 && responseData['status'] == 'success') {
          List<dynamic> getInvoiceDataList = responseData['data']['data'] ?? [];

          if (getInvoiceDataList.isNotEmpty) {
            historyList.addAll(getInvoiceDataList);
          }

          // Loader
          isLoadingPagination.value = false;
        } else {
          // Loader
          isLoadingPagination.value = false;

          toasterMessage(
            responseData['message'],
            error,
          );
        }
      } catch (e) {
        // Loader
        isLoadingPagination.value = false;
      }
    } else {
      // Loader
      isLoadingPagination.value = false;
    }
  }

  void _scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      getInvoiceDataListPagination();
    }
  }

  // Data Delete
  Future<void> deleteInvoiceListData() async {
    try {
      var param = {
        'sort_coloumn': 'created_at',
        'page': '1',
        'limit_per_page': '5',
        'sort_order': 'DESC',
        'search_filed': invoiceDateSaveData,
        'invoice_number': invoiceNoSaveData,
      };

      final response = await ApiServices.postPublicSingle(
        Environment.invoiceList,
        param,
      );

      final responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        List<dynamic> getInvoiceDataList = responseData['data'] is List
            ? responseData['data']
            : responseData['data']['data'] ?? [];

        if (getInvoiceDataList.isEmpty) {
          historyList.clear();
        } else {
          historyList.value = getInvoiceDataList;
        }

        isLoading.value = false;
      } else {
        isLoading.value = false;
      }
    } catch (e) {
      isLoading.value = false;
    }
  }

  // Delete
  Future<void> deleteInvoiceData(String saveId) async {
    if (Get.isSnackbarOpen) {
      return;
    } else {
      appProgressBarIndicator();
    }

    try {
      var param = <String, dynamic>{};
      param['status_update'] = 'DELETE';
      param['checkbox_val'] = saveId;

      final response = await ApiServices.postPublicSingle(
        Environment.invoiceList,
        param,
      );

      var responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        Get.back();

        toasterMessage(
          responseData['message'],
          success,
        );
      } else {
        Get.back();

        toasterMessage(
          responseData['message'],
          error,
        );
      }
    } catch (e) {
      Get.back();
    }
  }

  // Download Invoice Function
  void downloadInvoice(String invoiceId) async {
    if (Get.isSnackbarOpen) {
      return;
    } else {
      // Loader
      appProgressBarIndicator();

      final url = Environment.invoiceDownload;

      try {
        final headers = {
          'Content-Type': 'application/json',
        };

        final response = await http.post(
          Uri.parse(url),
          headers: headers,
          body: jsonEncode({'invoice_id': invoiceId}),
        );

        if (response.statusCode == 200) {
          Uint8List bytes = response.bodyBytes;

          final directory = await getApplicationCacheDirectory();

          final filePath = '${directory.path}/invoice_${invoiceId}_${DateTime.now().millisecondsSinceEpoch}.pdf';

          File file = File(filePath);
          await file.writeAsBytes(bytes);

          Get.back();

          await OpenFile.open(filePath);
        } else {
          Get.back();
          toasterMessage(
            'Failed to download invoice',
            error,
          );
        }
      } catch (e) {
        Get.back();

        print(
          e.toString(),
        );
      }
    }
  }

  // Download Receipt Function

  void downloadReceipt(String receiptId) async {
    if (Get.isSnackbarOpen) {
      return;
    } else {
      // Loader

      appProgressBarIndicator();

      final url = Environment.receiptDownload;

      try {
        final headers = {
          'Content-Type': 'application/json',
        };

        final response = await http.post(
          Uri.parse(url),
          headers: headers,
          body: jsonEncode({'receipt_id': receiptId}),
        );

        if (response.statusCode == 200) {
          Uint8List bytes = response.bodyBytes;
          final directory = await getApplicationDocumentsDirectory();

          final filePath = '${directory.path}/receipt_${receiptId}_${DateTime.now().millisecondsSinceEpoch}.pdf';

          File file = File(filePath);
          await file.writeAsBytes(bytes);

          Get.back();

          await OpenFile.open(filePath);
        } else {
          Get.back();
          toasterMessage(
            'Failed to download receipt',
            error,
          );
        }
      } catch (e) {
        Get.back();
        print(e.toString());
      }
    }
  }

  // Permission Save File Function

  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      if (await Permission.manageExternalStorage.isGranted) {
        return true;
      }

      var status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    } else {
      return true;
    }
  }

  // Reset Value for BottomSheet

  void resetSearchValue() {
    invoiceNo.clear();
    formattedDate.value = '';
  }

  @override
  void onClose() {
    super.onClose();
    scrollController.dispose();
  }
}
