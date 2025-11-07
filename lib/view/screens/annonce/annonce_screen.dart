import 'package:erecycle/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:geocoding/geocoding.dart';
import '../../base/custom_app_bar.dart';
import '../../base/custom_button.dart';
import '../../base/custom_snackbar.dart';
import '../../base/widgets.dart';

class AnnonceScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return AnnonceScreenState();
  }
}

class AnnonceScreenState extends State<AnnonceScreen> {
  Position? _currentPosition;
  String? _currentAddress;
  bool loading = false;

  var fullNameController = TextEditingController();
  var addressController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

  FocusNode fullNameFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passWordFocusNode = FocusNode();
  FocusNode confirmPassWordFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'my_annonce'.tr,
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      "Veuillez renseigner l'adresse de ramassage pour que nos agents puissent vous y retrouver",
                      textAlign: TextAlign.center,
                      style:
                          robotoRegular.copyWith(fontSize: 18, color: black)),
                  50.height,
                  Text("Nom de la personne à contacter",
                      style: boldTextStyle(size: 14)),
                  8.height,
                  AppTextField(
                    decoration: coInputDecoration(
                        hint: 'Enter your full name here',
                        prefixIcon: Icons.person_outline_outlined,
                        context: context),
                    textFieldType: TextFieldType.NAME,
                    keyboardType: TextInputType.name,
                    controller: fullNameController,
                    focus: fullNameFocusNode,
                    nextFocus: emailFocusNode,
                  ),
                  16.height,
                  Text("Numéro de la personne à contacter",
                      style: boldTextStyle(size: 14)),
                  8.height,
                  AppTextField(
                    decoration: coInputDecoration(
                        hint: 'Enter your full name here',
                        prefixIcon: Icons.phone,
                        context: context),
                    textFieldType: TextFieldType.NAME,
                    keyboardType: TextInputType.name,
                    controller: fullNameController,
                    focus: fullNameFocusNode,
                    nextFocus: emailFocusNode,
                  ),
                  16.height,
                  Text("Adresse", style: boldTextStyle(size: 14)),
                  8.height,
                  AppTextField(
                    suffix: loading
                        ? Container(
                            child: CircularProgressIndicator().paddingAll(20))
                        : ActionChip(
                            onPressed: () {
                              _getCurrentLocation();
                            },
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(0),
                                    bottomRight: Radius.circular(0),
                                    topLeft: Radius.circular(4),
                                    bottomLeft: Radius.circular(4))),
                            labelPadding: EdgeInsets.all(3.0),
                            avatar: Icon(
                              Icons.location_searching,
                              color: Theme.of(context).primaryColorDark,
                            ),
                            label: Text(
                              "Localiser moi",
                              style: TextStyle(
                                color: Theme.of(context).primaryColorDark,
                              ),
                            ),
                            backgroundColor: Theme.of(context)
                                .primaryColorDark
                                .withOpacity(0.3),
                            shadowColor: Colors.grey[60],
                            padding: EdgeInsets.all(8.0),
                          ),
                    decoration: coInputDecoration(
                        hint: 'Enter your email here',
                        prefixIcon: Icons.location_on_outlined,
                        context: context),
                    textFieldType: TextFieldType.MULTILINE,
                    keyboardType: TextInputType.emailAddress,
                    controller: addressController,
                    focus: emailFocusNode,
                    nextFocus: passWordFocusNode,
                  ),
                  30.height,
                  CustomButton(
                    buttonText: 'send'.tr,
                    onPressed: () {},
                  ),
                ],
              ),
            )
          ],
        ).paddingAll(20),
      ),
    );
  }

  _getCurrentLocation() async {
    setState(() {
      loading = true;
    });
    LocationPermission permission;
    permission = await Geolocator.requestPermission();

    Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.best,
            forceAndroidLocationManager: true)
        .then((Position position) {
      setState(() {
        _currentPosition = position;
        _getAddressFromLatLng();
        loading = false;
      });
    }).catchError((e) {
      setState(() {
        loading = false;
      });
      showCustomSnackBar(
          "Veuillez autoriser et activer votre localisation(GPS)");
    });
  }

  _getAddressFromLatLng() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
          _currentPosition!.latitude, _currentPosition!.longitude);

      Placemark place = placemarks[0];

      setState(() {
        _currentAddress =
            "${place.locality}, ${place.postalCode}, ${place.country}";

        if (_currentAddress != null) addressController.text = _currentAddress!;
      });
    } catch (e) {
      print(e);
    }
  }
}
