import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../util/dimensions.dart';
import '../../util/styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool backButton;
  final Function? onBackPressed;
  final bool showCart;
  final String? leadingIcon;
  final dynamic backgroundColor;
  CustomAppBar(
      {required this.title,
      this.backButton = true,
      this.onBackPressed,
      this.backgroundColor,
      this.showCart = false,
      this.leadingIcon});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title,
          style: robotoRegular.copyWith(
              fontSize: Dimensions.fontSizeLarge,
              color: backgroundColor != null
                  ? Colors.white
                  : Theme.of(context).primaryColor)),
      centerTitle: true,
      leading: backButton
          ? IconButton(
              icon: leadingIcon != null
                  ? Image.asset(leadingIcon!, height: 22, width: 22)
                  : Icon(Icons.arrow_back),
              color: backgroundColor != null
                  ? Colors.white
                  : Theme.of(context).primaryColor,
              onPressed: () => onBackPressed != null
                  ? onBackPressed!()
                  : Navigator.pop(context),
            )
          : SizedBox(),
      backgroundColor: backgroundColor != null
          ? backgroundColor
          : Theme.of(context).cardColor,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => Size(Get.width, 50);
}
