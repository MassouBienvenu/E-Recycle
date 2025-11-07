import 'package:erecycle/util/styles.dart';
import 'package:erecycle/view/screens/qrscan/qrscanner_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../controller/scan_controller.dart';
import '../../../util/images.dart';
import '../../base/custom_button.dart';
import '../../base/custom_snackbar.dart';
import '../annonce/annonce_screen.dart';
import '../maps/disclaimer_screen.dart';
import 'Confirmationwastequestion_screen.dart';
import 'friststepvalidate_screen.dart';

class QrCodeSendScreen extends StatefulWidget {
  String qrcode;
  QrCodeSendScreen(this.qrcode);
  @override
  State<StatefulWidget> createState() {
    return QrCodeSendScreenState();
  }
}

class QrCodeSendScreenState extends State<QrCodeSendScreen> {
  @override
  void initState() {
    super.initState();

    sendQrcode(widget.qrcode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: scaffoldLightColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            'Dépôt de mes déchets',
            style: boldTextStyle(color: Colors.black, size: 20),
          ),
          leading: Container(
            margin: EdgeInsets.all(8),
            decoration: boxDecorationWithRoundedCorners(
              backgroundColor: context.cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            child: Icon(Icons.arrow_back, color: black),
          ).onTap(() {
            finish(context);
          }),
          centerTitle: true,
          elevation: 0.0,
        ),
        body: GetBuilder<ScanQrcodeController>(builder: (scanQrcodeController) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Validation en cours ! Veuillez patienter...",
                textAlign: TextAlign.center,
                style: primaryTextStyle(size: 25),
              ),
              30.height,
              SizedBox(
                  height: 200, width: 200, child: CircularProgressIndicator()),
            ],
          ).paddingAll(5);
        }));
  }

  sendQrcode(String qrcode) {
    Get.find<ScanQrcodeController>().sendQrcode(qrcode).then((status) async {
      if (status.isSuccess) {
        ConfirmationWasteQuestionScreen().launch(context);
      } else {
        finish(context);
        showCustomSnackBar("Emballage non reconnue,Veuillez re-scanner svp!");
      }
    });
  }
}
