import 'package:erecycle/data/model/response/userinfo_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:nb_utils/nb_utils.dart';
import '../../../controller/auth_controller.dart';
import '../../../helper/route_helper.dart';
import '../../../util/images.dart';
import '../../base/custom_snackbar.dart';
import '../../base/widgets.dart';

class RegisterScreen extends StatefulWidget {
  @override
  RegisterScreenState createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> {
  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

  FocusNode firstNameFocusNode = FocusNode();
  FocusNode lastNameFocusNode = FocusNode();
  FocusNode phoneFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passWordFocusNode = FocusNode();
  FocusNode confirmPassWordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    //
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (authController) {
      return Scaffold(
        body: Container(
          width: context.width(),
          height: context.height(),
          decoration: BoxDecoration(color: scaffoldLightColor
            // image: DecorationImage(
            //     image: AssetImage(Images.background), fit: BoxFit.cover),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                60.height,
                Text("Créer un nouveau compte",
                    style: boldTextStyle(size: 24, color: black)),
                Container(
                  margin: EdgeInsets.all(16),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: <Widget>[
                      Container(
                        width: context.width(),
                        padding: EdgeInsets.only(left: 16, right: 16, bottom: 16),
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
                                  Text("Nom",
                                      style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: coInputDecoration(
                                        hint: 'Entrez votre nom  ici',
                                        prefixIcon: Icons.person_outline_outlined,
                                        context: context),
                                    textFieldType: TextFieldType.NAME,
                                    keyboardType: TextInputType.name,
                                    controller: firstNameController,
                                    focus: firstNameFocusNode,
                                    nextFocus: emailFocusNode,
                                  ),
                                  Text("Prénoms",
                                      style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: coInputDecoration(
                                        hint: 'Entrez vos prénoms ici',
                                        prefixIcon: Icons.person_outline_outlined,
                                        context: context),
                                    textFieldType: TextFieldType.NAME,
                                    keyboardType: TextInputType.name,
                                    controller: lastNameController,
                                    focus: lastNameFocusNode,
                                    nextFocus: emailFocusNode,
                                  ),
                                  16.height,
                                  Text("Numéro de téléphone",
                                      style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: coInputDecoration(
                                        hint: 'Entrez votre numéro de téléphone ici',
                                        prefixIcon: Icons.person_outline_outlined,
                                        context: context),
                                    textFieldType: TextFieldType.NAME,
                                    keyboardType: TextInputType.name,
                                    controller: phoneController,
                                    focus: phoneFocusNode,
                                    nextFocus: emailFocusNode,
                                  ),
                                  16.height,
                                  Text("Ville", style: boldTextStyle(size: 14)),
                                  8.height,
                                  DropdownButtonFormField(
                                    isExpanded: true,
                                    decoration: coInputDecoration(
                                        hint: "Choisir votre ville",
                                        prefixIcon: Icons.location_on_outlined,
                                        context: context),
                                    items: <String>['Cotonou', 'Parakou']
                                        .map((String value) {
                                      return new DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value,
                                            style: secondaryTextStyle()),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      //
                                    },
                                  ),
                                  16.height,
                                  Text("Email", style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: coInputDecoration(
                                        hint: 'Entrer votre email',
                                        prefixIcon: Icons.email_outlined,
                                        context: context),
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
                                    nextFocus: confirmPassWordFocusNode,
                                  ),
                                  16.height,
                                  Text("Confirmer votre mots de passe",
                                      style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: coInputDecoration(
                                        context: context,
                                        hint: 'Re-typer le mots de passe',
                                        prefixIcon: Icons.lock_outline),
                                    suffixIconColor:
                                    Theme.of(context).primaryColor,
                                    textFieldType: TextFieldType.PASSWORD,
                                    isPassword: true,
                                    keyboardType: TextInputType.visiblePassword,
                                    controller: passwordController,
                                    focus: confirmPassWordFocusNode,
                                  ),
                                  30.height,
                                  AppButton(
                                      text: "Valider",
                                      color: Theme.of(context).primaryColor,
                                      textColor: Colors.white,
                                      shapeBorder: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(30)),
                                      width: context.width(),
                                      onTap: () {
                                        _register(authController);
                                      })
                                      .paddingOnly(
                                      left: context.width() * 0.1,
                                      right: context.width() * 0.1),
                                  30.height,
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text('Vous avez déjà un compte ?',
                                          style: primaryTextStyle(
                                              color: Colors.grey)),
                                      4.width,
                                      Flexible(
                                        child: Text('Connectez-vous ici',
                                            textAlign: TextAlign.center,
                                            style: boldTextStyle(color: black)),
                                      ),
                                    ],
                                  ).onTap(() {
                                    finish(context);
                                  }).center(),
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
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      );
    });
  }

  void _register(AuthController authController) async {
    UserInfoModel signUpBody = UserInfoModel(typeUser: "customer",
      name: "${lastNameController.text.trim()}_${firstNameController.text.trim()}",
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: passwordController.text.trim(),
      url: "url",
      emailVerifiedAt: "${DateTime.now().millisecondsSinceEpoch}"
    );

      authController.registration(signUpBody).then((status) async {
        if (status.isSuccess) {
          Get.toNamed(RouteHelper.getInitialRoute());
        } else {
          showCustomSnackBar(status.message);
        }
      });
  }
}
