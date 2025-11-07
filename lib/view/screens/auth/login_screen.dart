import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../controller/auth_controller.dart';
import '../../../helper/route_helper.dart';
import '../../../util/images.dart';
import '../../base/custom_snackbar.dart';
import '../../base/widgets.dart';

class SignInScreen extends StatelessWidget {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passWordFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (authController) {
      return Scaffold(
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(color: scaffoldLightColor
              // image: DecorationImage(
              //     image: AssetImage(Images.background), fit: BoxFit.cover)
              ),
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                50.height,
                Text("Se connecter",
                    style: boldTextStyle(size: 24, color: black)),
                Container(
                  margin: EdgeInsets.all(16),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: <Widget>[
                      Container(
                        width: MediaQuery.of(context).size.width,
                        padding:
                            EdgeInsets.only(left: 16, right: 16, bottom: 16),
                        margin: EdgeInsets.only(top: 55.0),
                        decoration: boxDecorationWithShadow(
                            borderRadius: BorderRadius.circular(30),
                            backgroundColor: context.cardColor),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  50.height,
                                  Text("Email", style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: coInputDecoration(
                                        hint: 'Entrer votre email',
                                        context: context,
                                        prefixIcon: Icons.email_outlined),
                                    textFieldType: TextFieldType.EMAIL,
                                    keyboardType: TextInputType.emailAddress,
                                    controller: emailController,
                                    focus: emailFocusNode,
                                    nextFocus: passWordFocusNode,
                                  ),
                                  16.height,
                                  Text("Mots de passe",
                                      style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: coInputDecoration(
                                        context: context,
                                        hint: 'Entrer votre mots de passe',
                                        prefixIcon: Icons.lock_outline),
                                    suffixIconColor:
                                        Theme.of(context).primaryColor,
                                    textFieldType: TextFieldType.PASSWORD,
                                    isPassword: true,
                                    keyboardType: TextInputType.visiblePassword,
                                    controller: passwordController,
                                    focus: passWordFocusNode,
                                  ),
                                  16.height,
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Text("Mots de passe oublié?",
                                        style: primaryTextStyle()),
                                  ),
                                  30.height,
                                  !authController.isLoading
                                      ? AppButton(
                                              text: "Se connecter",
                                              color: Theme.of(context).primaryColor,
                                              textColor: Colors.white,
                                              shapeBorder:
                                                  RoundedRectangleBorder(
                                                      borderRadius: BorderRadius
                                                          .circular(30)),
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                              onTap: () {
                                                _login(authController);
                                              })
                                          .paddingOnly(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.1,
                                              right: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.1)
                                      : Center(
                                          child: CircularProgressIndicator()),
                                  30.height,
                                  Container(
                                    width: 200,
                                    child: Row(
                                      children: [
                                        Divider(thickness: 2).expand(),
                                        8.width,
                                        Text('ou',
                                            style: boldTextStyle(
                                                size: 16, color: Colors.grey)),
                                        8.width,
                                        Divider(thickness: 2).expand(),
                                      ],
                                    ),
                                  ).center(),
                                  30.height,
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text('Vous n\'avez pas de compte?',
                                          style: primaryTextStyle(
                                              color: Colors.grey)),
                                      3.width,
                                      Flexible(
                                        child: Text('Inscrivez-vous ici',
                                            textAlign: TextAlign.center,
                                            style: boldTextStyle(color: black)),
                                      ),
                                    ],
                                  ).onTap(() {
                                    Get.toNamed(RouteHelper.getSignUpRoute());
                                  }).center(),
                                  20.height,
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        height: 100,
                        width: 100,
                        decoration: boxDecorationRoundedWithShadow(30,
                            backgroundColor: context.cardColor),
                        child: Image.asset(
                          Images.logo,
                          height: 60,
                          width: 60,
                          fit: BoxFit.cover,
                        ),
                      )
                    ],
                  ),
                ),
                16.height,
              ],
            ),
          ),
        ),
      );
    });
  }

  void _login(AuthController authController) async {
    String _email = emailController.text.trim();
    String _password = passwordController.text.trim();

    if (_email.isEmpty) {
      showCustomSnackBar('enter_email'.tr);
    } else if (_password.isEmpty) {
      showCustomSnackBar('enter_password'.tr);
    } else {
      authController.login(_email, _password).then((status) async {
        if (status.isSuccess) {
          Get.toNamed(RouteHelper.getInitialRoute());
        } else {
          showCustomSnackBar(status.message);
        }
      });
    }
  }
}
