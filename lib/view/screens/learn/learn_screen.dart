import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../data/model/response/cours_model.dart';
import '../../base/widgets.dart';

class LearnScreen extends StatefulWidget {
  @override
  MLCommonDiseaseScreenState createState() => MLCommonDiseaseScreenState();
}

class MLCommonDiseaseScreenState extends State<LearnScreen> {
  int i = 0;
  List<CoursModel> listCours = [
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
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).primaryColor,
        body: Container(
          padding: EdgeInsets.all(16.0),
          decoration: boxDecorationWithRoundedCorners(
            borderRadius: radiusOnly(topRight: 32),
            backgroundColor: white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              8.height,
              Row(
                children: [
                  8.width,
                  Text('Apprendre', style: boldTextStyle(size: 24)).expand(),
                ],
              ),
              16.height,
              StaggeredGridView.countBuilder(
                scrollDirection: Axis.vertical,
                physics: ScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 2,
                itemCount: listCours.length,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(16),
                    decoration: boxDecorationWithRoundedCorners(
                      borderRadius: radius(12),
                      border: Border.all(color: Colors.grey.shade100),
                      backgroundColor: context.cardColor,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        commonCachedNetworkImage(
                                listCours[index].imageUrl.validate(),
                                fit: BoxFit.cover,
                                height: 100)
                            .cornerRadiusWithClipRRect(12.0),
                        8.height,
                        Text(listCours[index].intituleCours.validate(),
                            style: boldTextStyle()),
                        4.height,
                        Text(listCours[index].duree.validate(),
                            style: secondaryTextStyle(size: 16)),
                      ],
                    ),
                  ).onTap(
                    () {},
                  );
                },
                staggeredTileBuilder: (index) => StaggeredTile.fit(1),
                mainAxisSpacing: 16.0,
                crossAxisSpacing: 16.0,
              ).expand()
            ],
          ),
        ),
      ),
    );
  }
}
