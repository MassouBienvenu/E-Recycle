import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../util/app_constants.dart';
import '../api/api_client.dart';
import '../model/response/userinfo_model.dart';

class ScanRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  ScanRepo({required this.apiClient, required this.sharedPreferences});

  Future<Response> sendQrcode(String qrcode) async {
    return await apiClient
        .postData(AppConstants.SEND_QRCODE_URI, {"qrcode": qrcode});
  }
}
