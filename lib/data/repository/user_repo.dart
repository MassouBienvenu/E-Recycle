import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../util/app_constants.dart';
import '../api/api_client.dart';
import '../model/response/userinfo_model.dart';

class UserRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  UserRepo({required this.apiClient, required this.sharedPreferences});

  Future<Response> getUserInfo() async {
    return await apiClient.getData(AppConstants.CUSTOMER_INFO_URI);
  }

  Future<Response> updateProfile(
      UserInfoModel userInfoModel, XFile data, String token) async {
    Map<String, String> _body = Map();
    _body.addAll(userInfoModel.toJson() as Map<String, String>);
    return await apiClient.postMultipartData(
        AppConstants.UPDATE_PROFILE_URI, _body, [MultipartBody('image', data)]);
  }

  Future<bool> saveUserData(Map<String, dynamic> userString) async {
    String user = jsonEncode(UserInfoModel.fromJson(userString));
    return await sharedPreferences.setString(AppConstants.USER_DATA, user);
  }

  Future<UserInfoModel> getUserDataFromSharedPreferences() async {
    String jsonData = sharedPreferences.getString(AppConstants.USER_DATA) ?? "";
    if (jsonData == null) {
      return UserInfoModel();
    }
    Map<String, dynamic> json = jsonDecode(jsonData);
    return UserInfoModel.fromJson(json);
  }
}
