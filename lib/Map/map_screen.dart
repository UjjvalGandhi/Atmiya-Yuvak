import 'dart:async';

import 'package:atmiyayuvak/Model/Padharamani.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  Position currentPosition;
  Padharamani padharamani;
  MapScreen({required this.currentPosition,required this.padharamani});

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  //final Set<Polyline> polyline = {};
  // GoogleMapPolyline googleMapPolyline =   GoogleMapPolyline(apiKey:  "AIzaSyA4WM4A9WEEwL3dQLydmm3Yz_K-LhqeTFY");
  List<Marker> markers = [];
  CustomInfoWindowController customInfoWindowController =
  CustomInfoWindowController();
  Completer<GoogleMapController>? controllerCompleter = Completer();
  Completer<GoogleMapController> _controller = Completer();
  GoogleMapController? controller;
  String name = "";
  String image = "";
  String kkName = "";
  String tname = "";
  @override
  void initState() {
    setController();
    super.initState();
  }
  @override
  void dispose() {
    controller!.dispose();
    super.dispose();
  }

  setController() async {
    await _controller.future.then((value) {
      setState(() {
        controller = value;
      });
    });

    widget.padharamani.data!
        .where((ele) => ele.lat.toString() != "")
        .forEach((ele) {
      setState(() {


        markers.add(
          Marker(
            markerId: MarkerId(ele.yid.toString()),
            infoWindow: InfoWindow(
                title:
                ele.name.toString() + " " + ele.surname.toString()),
            position: LatLng(double.parse(ele.lat.toString()),
                double.parse(ele.longi.toString())),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              ele.st.toString() == "2"?
                BitmapDescriptor.hueGreen: ele.st.toString() == "3"? BitmapDescriptor.hueAzure: BitmapDescriptor.hueRose),
            onTap: () async {
              setState(() {
                name = ele.name.toString()+" " +ele.surname.toString();
                kkName =   ele.kname.toString()+" " +ele.ksname.toString();
                image =  Global.imgUrl+ele.img.toString();
                tname =  ele.tname.toString();
              });
              await controller!
                  .animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(
                    target:   LatLng(double.parse(ele.lat.toString()),
                        double.parse(ele.longi.toString())),
                    zoom: 16,
                    tilt: 50.0,
                    bearing: 45.0,
                  ),
                ),
              );
              //     .whenComplete(() {
              //   customInfoWindowController.addInfoWindow!(
              //       Card(
              //         shadowColor: Colors.black,
              //         elevation: 8,
              //         shape: RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(15)),
              //         child: Padding(
              //           padding: const EdgeInsets.all(8.0),
              //           child: Row(
              //             children: [
              //               if(ele.img.toString() != "")
              //               Flexible(
              //                   fit: FlexFit.tight,
              //                   flex: 3,
              //                   child: Padding(
              //                     padding: const EdgeInsets.symmetric(
              //                         horizontal: 8.0, vertical: 4),
              //                     child: Column(
              //                       crossAxisAlignment: CrossAxisAlignment.start,
              //                       mainAxisAlignment: MainAxisAlignment.start,
              //                       children: [
              //                         Flexible(
              //                           flex: 1,
              //                           child: Text(
              //                             ele.name.toString()+" " +ele.surname.toString(),
              //                             style: TextStyle(
              //                                 fontSize: 14,
              //                                 color: Colors.redAccent,
              //                                 letterSpacing: 1,
              //                                 fontWeight: FontWeight.bold),
              //                             maxLines: 1,
              //                             overflow: TextOverflow.ellipsis,
              //                           ),
              //                         ),
              //                         SizedBox(
              //                           height: 5,
              //                         ),
              //                         Flexible(
              //                           flex: 1,
              //                           child: Text(
              //                             ele.kname.toString()+" " +ele.ksname.toString(),
              //                             style: TextStyle(
              //                               fontSize: 14,
              //                             ),
              //                             overflow: TextOverflow.ellipsis,
              //                           ),
              //                         ),
              //                         SizedBox(
              //                           height: 5,
              //                         ),
              //                         Flexible(
              //                           flex: 1,
              //                           child: Text(
              //                             ele.tname.toString(),
              //                             style: TextStyle(
              //                                 fontSize: 14,
              //                                 color: Colors.red
              //                             ),
              //                             overflow: TextOverflow.ellipsis,
              //                           ),
              //                         ),
              //                       ],
              //                     ),
              //                   )),
              //               Flexible(
              //                 fit: FlexFit.tight,
              //                 flex: 1,
              //                 child: Container(
              //                   height: 100,
              //                   decoration: BoxDecoration(
              //                     borderRadius: BorderRadius.circular(15),
              //                     image: DecorationImage(
              //                       fit: BoxFit.cover,
              //                       image:
              //                       NetworkImage(Global.imgUrl+ele.img.toString()),
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //
              //             ],
              //           ),
              //         ),
              //       ),
              //       LatLng(double.parse(ele.lat.toString()),
              //           double.parse(ele.longi.toString())));
              // });
            },
          ),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    print(name);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          context: context,
          title: "Padhramni",
          onPressed: () {
            Navigator.pop(context);
          },
          isDrawer: false,
        ),
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [

          GoogleMap(
            mapType: MapType.terrain,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            initialCameraPosition: CameraPosition(
              target: LatLng(widget.currentPosition.latitude,
                  widget.currentPosition.longitude),
              zoom: 13.5,
            ),
            buildingsEnabled: true,
            myLocationEnabled: true,
            //onMapCreated: (controller) => widget.googleMapController = controller,
            markers: Set<Marker>.from( markers) ,
            onMapCreated: (GoogleMapController controller) {
              if (!_controller.isCompleted) {
                setState(() {
                  _controller.complete(controller);
                });
              }
              controller = controller;
              customInfoWindowController.googleMapController = controller;
              setState(() {});
            },

            onCameraMove: (p) {

            //  customInfoWindowController.hideInfoWindow!();
            //  setState(() {});
            },
            onTap: (position) {
             // customInfoWindowController.hideInfoWindow!();
            },
            onCameraMoveStarted: () {
             // customInfoWindowController.hideInfoWindow!();
            },
          ),

          if(name.toString() != "")
          SizedBox(
            height: 100,
            width: SizeConfig.widthMultiplier! * 70,
            child: Card(
              color: Colors.white.withOpacity(0.8),
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    if(image.toString() != "")
                      Flexible(
                          fit: FlexFit.tight,
                          flex: 3,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0, vertical: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Flexible(
                                  flex: 1,
                                  child: Text(
                                    name,
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.redAccent,
                                        letterSpacing: 1,
                                        fontWeight: FontWeight.bold),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Flexible(
                                  flex: 1,
                                  child: Text(
                                    kkName,
                                    style: TextStyle(
                                      fontSize: 14,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Flexible(
                                  flex: 1,
                                  child: Text(
                                    tname.toString(),
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.red
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          )),
                    Flexible(
                      fit: FlexFit.tight,
                      flex: 1,
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image:
                            NetworkImage(image),
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
