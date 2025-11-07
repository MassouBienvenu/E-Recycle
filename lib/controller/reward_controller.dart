import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/repository/auth_repo.dart';

class RewardController extends GetxController implements GetxService {
  // final AuthRepo authRepo;
  RewardController() {}

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // bool isLoggedIn() {
  //   return authRepo.isLoggedIn();
  // }

  // bool showIntro() {
  //   return authRepo.showIntro();
  // }

  // void disableIntro() {
  //   authRepo.disableIntro();
  // }

  // bool clearSharedData() {
  //   return authRepo.clearSharedData();
  // }
}
