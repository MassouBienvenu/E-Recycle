import 'package:erecycle/util/styles.dart';
import 'package:erecycle/view/screens/qrscan/qrscanner_screen.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../util/images.dart';
import '../../base/custom_button.dart';
import '../../base/custom_snackbar.dart';
import '../annonce/annonce_screen.dart';
import '../maps/disclaimer_screen.dart';
import 'friststepvalidate_screen.dart';

class FrontWasteQuestionScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return FrontWasteQuestionScreenState();
  }
}

class FrontWasteQuestionScreenState extends State<FrontWasteQuestionScreen> {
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
            "Avez-vous récupéré un emballage ?",
            textAlign: TextAlign.center,
            style: primaryTextStyle(size: 25),
          ),
          30.height,
          Column(
            children: <Widget>[
              Row(children: <Widget>[
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    height: 50,
                    child: OutlinedButton(
                        onPressed: () {
                          FirstStepValidateScreen().launch(context);
                        },
                        style: OutlinedButton.styleFrom(
                          side:
                              BorderSide(color: Theme.of(context).primaryColor),
                        ),
                        child: Text(
                          "OUI",
                          style: robotoRegular.copyWith(fontSize: 20),
                        )),
                  ),
                ),
              ]),
              10.height,
              Row(children: <Widget>[
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    height: 50,
                    child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side:
                              BorderSide(color: Theme.of(context).primaryColor),
                        ),
                        child: Text(
                          "NON,PAS ENCORE",
                          style: robotoRegular.copyWith(fontSize: 20),
                        )),
                  ),
                ),
              ]),
            ],
          ),
          30.height,
        ],
      ).paddingAll(10),
    );
  }
}
