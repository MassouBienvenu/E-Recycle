import 'package:erecycle/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../../data/model/response/poubelle_model.dart';
import '../../../../util/images.dart';
import '../frontwastequestion_screen.dart';

class PoubelleListComponent extends StatefulWidget {
  const PoubelleListComponent({Key? key, this.modelObj}) : super(key: key);

  final PoubelleModel? modelObj;

  @override
  State<PoubelleListComponent> createState() => _PoubelleListComponentState();
}

class _PoubelleListComponentState extends State<PoubelleListComponent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: scaffoldLightColor, borderRadius: BorderRadius.circular(10)),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.20,
                decoration: const BoxDecoration(
                    color: scaffoldLightColor,
                    image: DecorationImage(
                        image: AssetImage(Images.waste_bg), fit: BoxFit.cover)),
                child: Container(),
              ).cornerRadiusWithClipRRectOnly(topLeft: 10, topRight: 10),
              Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.modelObj!.name != null)
                      Text(
                          "${widget.modelObj!.name!} ${widget.modelObj!.code! ?? ""}",
                          style: boldTextStyle(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Flexible(
                          child: Container(
                            height: 40,
                            margin: EdgeInsets.only(top: 8),
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(6)),
                            child: Text(
                              "Voir l'itinéraire",
                              overflow: TextOverflow.ellipsis,
                              style: robotoMedium.copyWith(color: Colors.white),
                            ),
                          ).onTap(() async {
                            final availableMaps =
                                await MapLauncher.installedMaps;
                            print(
                                availableMaps); // [AvailableMap { mapName: Google Maps, mapType: google }, ...]

                            await availableMaps.first.showMarker(
                              coords: Coords(widget.modelObj!.latLng!.latitude,
                                  widget.modelObj!.latLng!.longitude),
                              title: "Choisissez une carte",
                            );
                          }),
                        ),
                        Container(
                          height: 40,
                          margin: EdgeInsets.only(top: 8, left: 8),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor,
                              borderRadius: BorderRadius.circular(6)),
                          child: Text(
                            "Je suis arrivé à destination",
                            overflow: TextOverflow.ellipsis,
                            style: robotoMedium.copyWith(color: Colors.white),
                          ),
                        ).onTap(() {
                          FrontWasteQuestionScreen().launch(context);
                        }),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
          Positioned(
            child: Opacity(
              opacity: 0.8,
              child: Container(
                width: 100,
                height: 30,
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(10),
                      topLeft: Radius.circular(10)),
                ),
                child: Center(
                    child: Text(
                        widget.modelObj!.status == "1"
                            ? "Disponible"
                            : "Indisponible",
                        style: secondaryTextStyle(color: Colors.white))),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
