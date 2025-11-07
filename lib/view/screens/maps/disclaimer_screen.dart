import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:erecycle/util/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../util/styles.dart';
import '../../base/audio_player.dart';
import '../../base/custom_button.dart';
import '../../base/widgets.dart';
import 'maps_screen.dart';

class DisclaimerScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return DisclaimerScreenState();
  }
}

class DisclaimerScreenState extends State<DisclaimerScreen> {
  bool value = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: scaffoldLightColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Informations',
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
            "Pour effectuer un dépôt de vos déchets et être recompensé, veuillez suivre les étapes suivantes :",
            textAlign: TextAlign.center,
            style: primaryTextStyle(size: 20),
          ).paddingAll(10),
          30.height,
          AudioPlayerWidget(audioUrl: 'audio/disclamer.mp3'),
          30.height,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColorDark,
                  radius: 25,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(BootstrapIcons.geo_alt),
                    color: Colors.white,
                    onPressed: () {},
                  ),
                ),
                title: Text(
                  'Retrouvez nos points de collecte',
                  style: primaryTextStyle(color: Colors.black),
                ),
                subtitle: Text(
                  'Faites un tour sur la carte pour trouver les points les plus proches de vous',
                  textAlign: TextAlign.start,
                  style: secondaryTextStyle(color: Colors.grey),
                ),
              ),
              5.height,
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColorDark,
                  radius: 25,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(BootstrapIcons.handbag),
                    color: Colors.white,
                    onPressed: () {},
                  ),
                ),
                title: Text(
                  'Récupérez votre emballage sur place',
                  style: primaryTextStyle(color: Colors.black),
                ),
                subtitle: Text(
                  'Arrivé devant notre poubelle intelligente,récupérez un emballage pour vos déchets',
                  textAlign: TextAlign.start,
                  style: secondaryTextStyle(color: Colors.grey),
                ),
              ),
              5.height,
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColorDark,
                  radius: 25,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(BootstrapIcons.qr_code_scan),
                    color: Colors.white,
                    onPressed: () {},
                  ),
                ),
                title: Text(
                  'Scannez votre code QR',
                  style: primaryTextStyle(color: Colors.black),
                ),
                subtitle: Text(
                  'Placez votre caméra de manière à scanner le code QR présent sur lèmballage',
                  textAlign: TextAlign.start,
                  style: secondaryTextStyle(color: Colors.grey),
                ),
              ),
              5.height,
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColorDark,
                  radius: 25,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(BootstrapIcons.trash3),
                    color: Colors.white,
                    onPressed: () {},
                  ),
                ),
                title: Text(
                  "Déposez vos déchets et c'est terminé!",
                  style: primaryTextStyle(color: Colors.black),
                ),
                subtitle: Text(
                  'Après confirmation,déposez votre emballage dans la poubelle.Vous recevrez vos points échangeables en cadeaux en quelques jours',
                  textAlign: TextAlign.start,
                  style: secondaryTextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
          // 10.height,
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: <Widget>[
          //     Checkbox(
          //       value: getBoolAsync(AppConstants.hide_disc),
          //       onChanged: (value) {
          //         setState(() async {
          //           this.value = value!;
          //           await setValue(AppConstants.hide_disc, false);
          //         });
          //       },
          //     ),
          //     //SizedBox
          //     Text(
          //       'Ne plus afficher cette page',
          //       style: TextStyle(),
          //     ),
          //   ],
          // ),
          40.height,
          CustomButton(
            width: context.width(),
            buttonText: "Aller à la carte",
            onPressed: () {
              MapsScreen().launch(context);
            },
          ).paddingOnly(
              left: context.width() * 0.1, right: context.width() * 0.1),
        ],
      ).paddingAll(5),
    );
  }
}
