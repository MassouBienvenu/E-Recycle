import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../controller/user_controller.dart';
import '../../../util/images.dart';
import '../../base/widgets.dart';
import 'component/home_component.dart';

class HomeScreen extends StatefulWidget {
  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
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
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).primaryColor,
        body: CustomScrollView(
          slivers: <Widget>[
            SliverAppBar(
              automaticallyImplyLeading: false,
              expandedHeight: 300,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  color: Theme.of(context).primaryColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      16.height,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                  child: Image.asset(Images.loyal)
                                      .cornerRadiusWithClipRRect(20),
                                  radius: 22,
                                  backgroundColor: Colors.white),
                              8.width,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      '${Get.find<UserController>().userInfoModel?.firstName ?? ""} ${Get.find<UserController>().userInfoModel?.lastName ?? ""}',
                                      style: boldTextStyle(color: whiteColor)),
                                  4.height,
                                  Text("Welcome back",
                                      style: secondaryTextStyle(
                                          color: white.withOpacity(0.7))),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Stack(
                                children: [
                                  Icon(BootstrapIcons.bell,
                                      color: white, size: 24),
                                  Positioned(
                                    top: 0.0,
                                    right: 0.0,
                                    child: Container(
                                      padding: EdgeInsets.all(2),
                                      decoration:
                                          boxDecorationWithRoundedCorners(
                                              backgroundColor: Colors.red),
                                      constraints: BoxConstraints(
                                          minWidth: 12, minHeight: 12),
                                      child: Text(
                                        counter.toString(),
                                        style: boldTextStyle(
                                            size: 8, color: white),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ],
                              ).onTap(() {}),
                            ],
                          )
                        ],
                      ).paddingOnly(right: 16.0, left: 16.0),
                      16.height,
                      Container(
                        height: 170,
                        child: PageView(
                          controller: controller,
                          children: slides.map<Widget>(
                            (e) {
                              return commonCacheImageWidget(
                                e.validate(),
                                180,
                                fit: BoxFit.fill,
                              )
                                  .cornerRadiusWithClipRRect(12.0)
                                  .paddingOnly(right: 16);
                            },
                          ).toList(),
                        ),
                      ),
                      16.height,
                      DotIndicator(
                        pageController: controller,
                        pages: slides,
                        unselectedIndicatorColor: white.withOpacity(0.5),
                      ),
                      16.height,
                    ],
                  ),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (index == 0) {
                    return HomeComponent();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
