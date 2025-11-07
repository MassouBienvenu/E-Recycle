import 'package:erecycle/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../controller/reward_controller.dart';
import '../../../controller/user_controller.dart';
import '../../../helper/route_helper.dart';
import '../../../util/images.dart';
import '../../base/widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  ProfileScreenState createState() => ProfileScreenState();
}

class ProfileScreenState extends State<ProfileScreen> {
  int counter = 2;
  PageController controller = PageController(
    viewportFraction: 0.8,
    initialPage: 0,
  );
  List<String> slides = [
    Images.placeholder,
    Images.placeholder,
    Images.placeholder,
  ];

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    if (Get.find<UserController>().userInfoModel == null) {
      Get.find<UserController>().getUserData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Theme.of(context).primaryColor,
          body: GetBuilder<UserController>(builder: (userController) {
            return SingleChildScrollView(
              child: Container(
                decoration: boxDecorationWithRoundedCorners(
                  backgroundColor: white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                          left: 0.08 * Get.width,
                          right: 0.02 * Get.width,
                          top: 0.08 * Get.height),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Icon(
                                Icons.calendar_month_outlined,
                                color: Theme.of(context).primaryColor,
                              ),
                              Text(
                                "Bilan de mes quiz",
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                ),
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Icon(
                                Icons.calendar_month_outlined,
                                color: Theme.of(context).primaryColor,
                              ),
                              Text(
                                "Bilan de mes récompenses",
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: Get.height * 0.05,
                    ),
                    Column(
                      children: [
                        Center(
                          child: commonCachedNetworkImage("",
                                  fit: BoxFit.cover,
                                  height: 100,
                                  width: 100,
                                  radius: 30)
                              .cornerRadiusWithClipRRect(12.0),
                        ),
                        SizedBox(
                          height: Get.height * 0.03,
                        ),
                        Text(
                          '${userController.userInfoModel?.firstName} ${userController.userInfoModel?.lastName}',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: Get.height * 0.01,
                        ),
                        Center(
                          child: Text('${userController.userInfoModel?.email}'),
                        ),
                        OutlinedButton(
                            onPressed: () {
                              showConfirmDialogCustom(context,
                                  title:
                                      "Voulez-vous vous déconnecter de l'application ?",
                                  dialogType: DialogType.CONFIRMATION,
                                  primaryColor: Theme.of(context).primaryColor,
                                  positiveText: "Oui",
                                  negativeText: "Annuler", onAccept: (context) {
                                Get.find<AuthController>().logout();
                              });
                            },
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                  width: 0.9,
                                  color: Theme.of(context).primaryColor),
                            ),
                            child: Text(
                              "Se déconnecter",
                              style: secondaryTextStyle(
                                  color: Theme.of(context).primaryColorDark),
                            ))
                      ],
                    ),
                    SizedBox(
                      height: Get.height * 0.05,
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: 0.08 * Get.width, right: 0.02 * Get.width),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Icon(
                                Icons.photo,
                                color: Theme.of(context).primaryColor,
                              ),
                              Text("Editer votre photo de profil",
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
                                  ))
                            ],
                          ),
                          Column(
                            children: [
                              Icon(
                                Icons.edit_rounded,
                                color: Theme.of(context).primaryColor,
                              ),
                              Text("Editer votre pseudo",
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
                                  ))
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: Get.height * 0.05,
                    ),
                    Container(
                      height: Get.height * 0.4,
                      decoration: boxDecorationWithRoundedCorners(
                          backgroundColor: Theme.of(context).primaryColor,
                          borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(20))),
                      child: Column(
                        children: [
                          SizedBox(
                            height: Get.height * 0.02,
                          ),
                          const Center(
                              child: Text(
                            "Balance de votre compte",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20.0,
                                color: Colors.white),
                          )),
                          SizedBox(
                            height: Get.height * 0.02,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                Images.coin,
                                width: 24,
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                '${userController.userInfoModel?.soldeEcoCoin} ',
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                          SizedBox(
                            height: Get.height * 0.02,
                          ),
                          Container(
                            child: ElevatedButton(
                              onPressed: () {
                                Get.toNamed(RouteHelper.getRewardListRoute());
                              },
                              style: ElevatedButton.styleFrom(
                                primary: Colors.white,
                                onPrimary: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(12))),
                              ),
                              child: SizedBox(
                                  width: Get.width * 0.8,
                                  height: Get.height * 0.06,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Voir toutes les récompenses disponibles",
                                        style: TextStyle(
                                          fontSize: 14.0,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                      Text(
                                        "10",
                                        style: TextStyle(
                                          fontSize: 14.0,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ],
                                  )),
                            ),
                          ),
                          SizedBox(
                            height: Get.height * 0.015,
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              primary: Colors.white,
                              onPrimary: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12))),
                            ),
                            child: SizedBox(
                                width: Get.width * 0.8,
                                height: Get.height * 0.06,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "EcoCoins que je peux obtenir avec mes déchets",
                                      style: TextStyle(
                                        fontSize: 14.0,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    Text(
                                      " ",
                                      style: TextStyle(
                                        fontSize: 14.0,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                          SizedBox(
                            height: Get.height * 0.015,
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              primary: Colors.white,
                              onPrimary: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12))),
                            ),
                            child: SizedBox(
                                width: Get.width * 0.8,
                                height: Get.height * 0.06,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Voir le classement des scores de quiz",
                                      style: TextStyle(
                                        fontSize: 14.0,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    Text(
                                      "10",
                                      style: TextStyle(
                                        fontSize: 14.0,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          })),
    );
  }
}
