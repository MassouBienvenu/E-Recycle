import 'dart:typed_data';

import 'package:erecycle/data/repository/scan_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../data/model/response/response_model.dart';
import '../data/model/response/userinfo_model.dart';
import '../data/repository/user_repo.dart';

class ScanQrcodeController extends GetxController implements GetxService {
  final ScanRepo scanRepo;
  ScanQrcodeController({required this.scanRepo});

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<ResponseModel> sendQrcode(String qrcode) async {
    _isLoading = true;
    update();
    Response response = await scanRepo.sendQrcode(qrcode);
    ResponseModel responseModel;
    if (response.statusCode == 201) {
      responseModel = ResponseModel(true, 'successful');
      print(responseModel.toString());
    } else {
      responseModel = ResponseModel(false, response.statusText!);
    }
    _isLoading = false;
    update();
    return responseModel;
  }
}
