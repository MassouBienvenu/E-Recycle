import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../data/model/response/response_model.dart';
import '../data/model/response/userinfo_model.dart';
import '../data/repository/user_repo.dart';

class UserController extends GetxController implements GetxService {
  final UserRepo userRepo;
  UserController({required this.userRepo});

  UserInfoModel? _userInfoModel;
  bool _isLoading = false;

  UserInfoModel? get userInfoModel => _userInfoModel;
  bool get isLoading => _isLoading;

  Future<ResponseModel> getUserInfo() async {
    ResponseModel _responseModel;
    Response? response = await userRepo.getUserInfo();
    if (response.statusCode == 200) {
      _userInfoModel = UserInfoModel.fromJson(response.body);
      _responseModel = ResponseModel(true, 'successful');
    } else {
      _responseModel = ResponseModel(false, response.statusText!);
    }
    update();
    return _responseModel;
  }

  Future<void> getUserData() async {
    _userInfoModel = await userRepo.getUserDataFromSharedPreferences();
    update();
  }

  void saveUserData(userString) {
    userRepo.saveUserData(userString);
  }
}
