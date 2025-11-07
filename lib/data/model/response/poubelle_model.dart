import 'package:google_maps_flutter/google_maps_flutter.dart';

class PoubelleModel {
  double? geoLong;
  double? geoLng;
  LatLng? latLng;
  String? code;
  String? status;
  int? quartierId;
  String? name = "Poubelle";

  PoubelleModel(this.latLng, this.status, this.quartierId, this.code);
}
