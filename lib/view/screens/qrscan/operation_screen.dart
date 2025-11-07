import 'package:erecycle/util/styles.dart';
import 'package:erecycle/view/screens/qrscan/qrscanner_screen.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../util/images.dart';
import '../../base/custom_button.dart';
import '../../base/custom_snackbar.dart';
import '../annonce/annonce_screen.dart';
import '../maps/disclaimer_screen.dart';

class OperationScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return OperationScreenState();
  }
}

class OperationScreenState extends State<OperationScreen> {
  int _selectedIndex = -1;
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
            "Qu'aimeriez-vous faire ?",
            style: primaryTextStyle(size: 25),
          ),
          30.height,
          Row(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIndex = 0;
                    });
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                      side: _selectedIndex == 0
                          ? BorderSide(
                              color: Theme.of(context).primaryColorDark,
                              width: 2)
                          : BorderSide.none,
                    ),
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Stack(
                          children: <Widget>[
                            Image.asset(
                              Images.drop_1,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ],
                        ).paddingAll(5),
                        10.height,
                        Text("Je veux déposer mes déchets",
                            textAlign: TextAlign.center, style: robotoRegular)
                      ],
                    ).paddingAll(5),
                  ),
                ),
              ),
              Container(width: 2),
              Expanded(
                flex: 1,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIndex = 1;
                    });
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                      side: _selectedIndex == 1
                          ? BorderSide(
                              color: Theme.of(context).primaryColorDark,
                              width: 2)
                          : BorderSide.none,
                    ),
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Stack(
                          children: <Widget>[
                            Image.asset(
                              Images.drop_2,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ],
                        ).paddingAll(5),
                        10.height,
                        Text("Je veux faire ramaser mes déchets",
                            textAlign: TextAlign.center, style: robotoRegular),
                      ],
                    ).paddingAll(5),
                  ),
                ),
              ),
            ],
          ),
          30.height,
          CustomButton(
            width: context.width(),
            buttonText: 'Continuer',
            onPressed: () {
              switch (_selectedIndex) {
                case 0:
                  if (!getBoolAsync("show_disclamer")) {
                    DisclaimerScreen().launch(context);
                  } else {}
                  break;
                case 1:
                  AnnonceScreen().launch(context);
                  break;
                default:
                  showCustomSnackBar("Veuillez choisir une opération");
              }
            },
          ).paddingOnly(
              left: context.width() * 0.1, right: context.width() * 0.1),
        ],
      ).paddingAll(5),
    );
  }
}
