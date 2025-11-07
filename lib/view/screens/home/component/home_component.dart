import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../../data/model/response/cours_model.dart';
import '../../../base/widgets.dart';

class HomeComponent extends StatefulWidget {
  @override
  HomeComponentState createState() => HomeComponentState();
}

class HomeComponentState extends State<HomeComponent> {
  List<CoursModel> listDisease = [
    CoursModel("", "Habitudes de recyclage", "8 minutes", "Lorem ipso"),
    CoursModel("", "Habitudes de recyclage", "8 minutes", "Lorem ipso"),
    CoursModel("", "Habitudes de recyclage", "8 minutes", "Lorem ipso"),
    CoursModel("", "Habitudes de recyclage", "8 minutes", "Lorem ipso"),
    CoursModel("", "Habitudes de recyclage", "8 minutes", "Lorem ipso"),
  ];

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
    return Container(
      decoration: boxDecorationWithRoundedCorners(
        borderRadius: radiusOnly(topRight: 32),
        backgroundColor: white,
      ),
      child: Column(
        children: [
          20.height,
          HorizontalList(
            wrapAlignment: WrapAlignment.spaceEvenly,
            itemCount: 5,
            padding: EdgeInsets.only(right: 8, left: 8),
            itemBuilder: (BuildContext context, int index) {
              return Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.all(8),
                child: Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.all(8.0),
                      decoration: boxDecorationWithRoundedCorners(
                        backgroundColor: Colors.grey.shade200,
                        borderRadius: radius(12),
                      ),
                      child: Column(
                        children: [
                          20.height,
                          Row(
                            children: [
                              Container(
                                height: 75,
                                width: 75,
                                decoration: boxDecorationWithRoundedCorners(
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                  borderRadius: radius(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(("10").validate(),
                                        style: boldTextStyle(
                                            size: 32, color: white)),
                                    Text(("Mars").validate(),
                                        style:
                                            secondaryTextStyle(color: white)),
                                  ],
                                ),
                              ),
                              8.width,
                              Text('Nous ferons une campagne de ramassage ce jour donc veuillez vous rendre disponible ',
                                      textAlign: TextAlign.justify,
                                      style: secondaryTextStyle())
                                  .expand(),
                            ],
                          ).paddingOnly(right: 16.0, left: 16.0),
                          8.height,
                          Divider(thickness: 0.5),
                          8.height,
                          Row(
                            children: [
                              Text("Heure : 10:00",
                                  style: boldTextStyle(
                                      color: Theme.of(context).primaryColor)),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text("Plus d'infos",
                                      style: secondaryTextStyle(
                                          color:
                                              Theme.of(context).primaryColor)),
                                  4.width,
                                  Icon(Icons.arrow_forward,
                                      color: Theme.of(context).primaryColor,
                                      size: 16),
                                ],
                              )
                                  .onTap(
                                    () {},
                                  )
                                  .expand()
                            ],
                          ).paddingOnly(right: 16.0, left: 16.0),
                          16.height,
                        ],
                      ),
                    ).paddingBottom(16.0),
                    Positioned(
                      left: 16.0,
                      child: Container(
                        padding: EdgeInsets.all(2.0),
                        decoration: boxDecorationWithRoundedCorners(
                            backgroundColor: Theme.of(context).primaryColor,
                            borderRadius: radius(20)),
                        child: Text(
                          ("Ramassage à domicile".validate()),
                          style: secondaryTextStyle(color: white),
                        ).paddingOnly(right: 10.0, left: 10.0),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          10.height,
          Row(
            children: [
              Text('Apprendre', style: boldTextStyle(size: 18)).expand(),
              Text("Voir tout",
                  style: secondaryTextStyle(
                      color: Theme.of(context).primaryColorDark, size: 16)),
              4.width,
              Icon(Icons.arrow_forward_ios,
                  color: Theme.of(context).primaryColorDark, size: 12),
            ],
          ).paddingAll(16.0).onTap(
                () {},
              ),
          HorizontalList(
            wrapAlignment: WrapAlignment.spaceEvenly,
            itemCount: listDisease.length,
            padding: EdgeInsets.only(right: 16, left: 8),
            itemBuilder: (BuildContext context, int index) {
              return Container(
                width: 150,
                padding: EdgeInsets.all(16),
                decoration: boxDecorationWithRoundedCorners(
                  borderRadius: radius(12),
                  border: Border.all(color: Colors.grey.shade100),
                  backgroundColor: context.cardColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    commonCachedNetworkImage(
                      listDisease[index].imageUrl.validate(),
                      fit: BoxFit.cover,
                      height: 100,
                    ).cornerRadiusWithClipRRect(12.0),
                    8.height,
                    Text(listDisease[index].intituleCours.validate(),
                        style: boldTextStyle(
                            size: 14,
                            color: Theme.of(context).primaryColorDark)),
                    4.height,
                    Text(listDisease[index].duree.validate(),
                        style: secondaryTextStyle(size: 16)),
                    4.height,
                  ],
                ),
              ).paddingOnly(left: 8);
            },
          ),
          40.height,
        ],
      ),
    );
  }
}
