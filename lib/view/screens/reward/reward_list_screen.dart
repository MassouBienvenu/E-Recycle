import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../util/images.dart';
import '../../base/widgets.dart';

class RewardListScreen extends StatefulWidget {
  const RewardListScreen({super.key});

  @override
  RewardListScreenState createState() => RewardListScreenState();
}

class RewardListScreenState extends State<RewardListScreen> {
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    //
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Images.coin,
                    width: 24,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    "200",
                    style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ],
          ),
          bottom: PreferredSize(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Balance de votre compte",
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Utilisez vos points pour obtenir une récompense",
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
            preferredSize: const Size.fromHeight(40),
          ),
        ),
        // backgroundColor: Theme.of(context).primaryColor,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 12,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                // padding: Paddings.pageHorizontal,
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ...List.generate(
                          6,
                          (index) => Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: ActionChip(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 10),
                                  backgroundColor:
                                      Theme.of(context).primaryColorDark,
                                  // surfaceTintColor: tag.tintColor,
                                  // side: const BorderSide(color: Theme.of(context).dividerColor),
                                  label: Text(
                                    "tag.title",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                  onPressed: () {
                                    // controller.onTagPressed(tag);
                                  },
                                ),
                              )),
                    ]),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16),
                child: GridView.count(
                    shrinkWrap: true,
                    primary: false,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    crossAxisCount: 2,
                    childAspectRatio: Get.width / (Get.height * 0.635),
                    children: [
                      ...List.generate(
                        6,
                        (index) => Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(16),
                              decoration: boxDecorationWithRoundedCorners(
                                borderRadius: radius(12),
                                border: Border.all(color: Colors.grey.shade100),
                                backgroundColor: context.cardColor,
                              ),
                              child: Center(
                                child: commonCachedNetworkImage(
                                        Images.placeholder,
                                        fit: BoxFit.cover,
                                        height: 100)
                                    .cornerRadiusWithClipRRect(12.0),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),
                              decoration: boxDecorationWithRoundedCorners(
                                borderRadius: radius(12),
                                border: Border.all(color: Colors.grey.shade100),
                                backgroundColor: context.cardColor,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Sachet de Maccaroni",
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).primaryColor),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        Images.coin,
                                        width: 24,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        "200",
                                        style: TextStyle(
                                            fontSize: 20,
                                            color:
                                                Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.bold),
                                      )
                                    ],
                                  ),
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(24))),
                                    ),
                                    child: SizedBox(
                                      width: 72,
                                      // height: 14,
                                      child: Center(
                                        child: Text(
                                          "Obtenir",
                                          style: TextStyle(
                                            fontSize: 14.0,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ).onTap(
                          () {},
                        ),
                      )
                    ]),
              ),

              // ...List.generate(
              //     6,
              //         (index) =>  Container(
              //           padding: EdgeInsets.all(16),
              //           decoration: boxDecorationWithRoundedCorners(
              //             borderRadius: radius(12),
              //             border: Border.all(color: Colors.grey.shade100),
              //             backgroundColor: context.cardColor,
              //           ),
              //           child: Column(
              //             mainAxisSize: MainAxisSize.max,
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             children: [
              //               commonCachedNetworkImage(
              //                   "listCours[index].imageUrl.validate()",
              //                   fit: BoxFit.cover,
              //                   height: 100)
              //                   .cornerRadiusWithClipRRect(12.0),
              //               8.height,
              //               Text("Sachet de Maccaroni",
              //                   style: boldTextStyle()),
              //               4.height,
              //               Text("listCours[index].duree.validate()",
              //                   style: secondaryTextStyle(size: 16)),
              //             ],
              //           ),
              //         ).onTap(
              //               () {},
              //         )
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
