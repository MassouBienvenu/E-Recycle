import 'package:erecycle/controller/user_controller.dart';
import 'package:erecycle/data/model/response/userinfo_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../data/model/response/response_model.dart';
import '../data/repository/auth_repo.dart';
import '../helper/route_helper.dart';

class AuthController extends GetxController implements GetxService {
  final AuthRepo authRepo;
  AuthController({required this.authRepo}) {}

  XFile? _pickedImage;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  XFile? get pickedImage => _pickedImage;

  Future<ResponseModel> registration(UserInfoModel signUpBody) async {
    _isLoading = true;
    update();
    Response response = await authRepo.registration(signUpBody);
    ResponseModel responseModel;
    if (response.statusCode == 200) {
      authRepo.saveUserToken(response.body['access_token']);
      Get.find<UserController>().saveUserData(response.body['data']);
      responseModel = ResponseModel(true, 'successful');
      print(responseModel.toString());
    } else {
      responseModel = ResponseModel(false, response.statusText!);
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  Future<ResponseModel> login(String email, String password) async {
    _isLoading = true;
    update();
    Response response = await authRepo.login(email, password);
    ResponseModel responseModel;
    if (response.statusCode == 200) {
      authRepo.saveUserToken(response.body['access_token']);
      Get.find<UserController>().saveUserData(response.body['data']);
      responseModel = ResponseModel(true, 'successful');
      print(responseModel.toString());
    } else {
      responseModel = ResponseModel(false, response.statusText!);
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  bool isLoggedIn() {
    return authRepo.isLoggedIn();
  }

  String getUserToken() {
    return authRepo.getUserToken();
  }

  bool showIntro() {
    return authRepo.showIntro();
  }

  void disableIntro() {
    authRepo.disableIntro();
  }

  bool clearSharedData() {
    return authRepo.clearSharedData();
  }

  Future logout() async {
    clearSharedData();
    Get.offAllNamed(RouteHelper.getSignInRoute(RouteHelper.splash));
  }
}
