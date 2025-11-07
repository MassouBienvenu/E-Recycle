import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../util/dimensions.dart';
import '../../util/styles.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String buttonText;
  final bool transparent;
  final EdgeInsets margin;
  final double? height;
  final double? width;
  final double? fontSize;
  final double radius;
  final IconData? icon;
  CustomButton(
      {required this.onPressed,
      required this.buttonText,
      this.transparent = false,
      this.margin = const EdgeInsets.all(0),
      this.width,
      this.height,
      this.fontSize,
      this.radius = 5,
      this.icon});

  @override
  Widget build(BuildContext context) {
    final ButtonStyle _flatButtonStyle = TextButton.styleFrom(
        backgroundColor: onPressed == null
            ? Theme.of(context).disabledColor
            : transparent
                ? Colors.transparent
                : Theme.of(context).primaryColor,
        minimumSize: Size(width != null ? width! : Dimensions.WEB_MAX_WIDTH,
            height != null ? height! : 50),
        padding: EdgeInsets.zero,
        shape: transparent
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
              )
            : RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
                side: BorderSide(
                  color: Theme.of(context).primaryColorDark, // bordure en 3D
                  width: 2, // épaisseur de la bordure
                ),
              ),
        elevation: transparent ? 0 : 4);

    return Center(
        child: SizedBox(
            width: width != null ? width : Dimensions.WEB_MAX_WIDTH,
            child: Padding(
              padding: margin,
              child: AppButton(
                onTap: onPressed,
                shapeBorder: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25)),
                color: onPressed == null
                    ? Theme.of(context).disabledColor
                    : transparent
                        ? Colors.transparent
                        : Theme.of(context).primaryColor,
                elevation: transparent ? 0 : 4,
                child:
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  icon != null
                      ? Padding(
                          padding: EdgeInsets.only(
                              right: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                          child: Icon(icon,
                              color: transparent
                                  ? Theme.of(context).primaryColor
                                  : Theme.of(context).cardColor),
                        )
                      : SizedBox(),
                  Text(buttonText ?? '',
                      textAlign: TextAlign.center,
                      style: robotoBold.copyWith(
                        color: transparent
                            ? Theme.of(context).primaryColor
                            : Theme.of(context).cardColor,
                        fontSize: fontSize,
                      )),
                ]),
              ),
            )));
  }
}
