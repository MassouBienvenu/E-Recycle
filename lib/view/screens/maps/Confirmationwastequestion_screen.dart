import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:erecycle/util/styles.dart';
import 'package:erecycle/view/screens/qrscan/qrscanner_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../helper/route_helper.dart';
import '../../../util/images.dart';
import '../../base/custom_button.dart';
import '../../base/custom_snackbar.dart';
import '../annonce/annonce_screen.dart';
import '../maps/disclaimer_screen.dart';
import 'friststepvalidate_screen.dart';

class ConfirmationWasteQuestionScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return ConfirmationWasteQuestionScreenState();
  }
}

class ConfirmationWasteQuestionScreenState
    extends State<ConfirmationWasteQuestionScreen> {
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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Félications, vous avez réussi! Vous obtiendrez vos récompenses sous peu",
            textAlign: TextAlign.center,
            style: primaryTextStyle(size: 25),
          ),
          30.height,
          Icon(
            BootstrapIcons.check_circle,
            size: 80,
          ),
          40.height,
          AppButton(
              text: "Terminer",
              color: Theme.of(context).primaryColor,
              textColor: Colors.white,
              shapeBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
              width: MediaQuery.of(context).size.width / 2,
              onTap: () {
                Get.toNamed(RouteHelper.getInitialRoute());
              }),
          30.height,
        ],
      ).paddingAll(10),
    );
  }
}
