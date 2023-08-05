import 'package:atmiyayuvak/Model/Yuvak.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';


class UpdateLocationScreen extends StatefulWidget {
  Data? yuvak;

  UpdateLocationScreen({this.yuvak});

  @override
  _UpdateLocationScreenState createState() => _UpdateLocationScreenState();
}

class _UpdateLocationScreenState extends State<UpdateLocationScreen> {
  GoogleMapController? _googleMapController;
  // GoogleMapPolyline googleMapPolyline =
  //     GoogleMapPolyline(apiKey: "AIzaSyA4WM4A9WEEwL3dQLydmm3Yz_K-LhqeTFY");
  Position? position;
  LatLng? latLng;
  bool isInit = true;

  @override
  void initState() {
    getCurrentLocation();

    super.initState();
  }

  @override
  void dispose() {
    _googleMapController!.dispose();
    super.dispose();
  }

  getCurrentLocation() async {
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((value) {
      setState(() {
        position = value;
      });
    });

    setState(() {
      latLng = LatLng(position!.latitude, position!.longitude);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          context: context,
          title: widget.yuvak!.name.toString() +
              " " +
              widget.yuvak!.surname.toString(),
          isDrawer: false,
          onPressed: () {
            Navigator.pop(context!);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          getCurrentLocation();
        },
        tooltip: "Marker show on current location",
        child: Icon(Icons.location_history_outlined),
      ),
      bottomNavigationBar: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              shape: Global.cardBorder,
              alignment: Alignment.center,
              actionsAlignment: MainAxisAlignment.spaceEvenly,
              title: Text(
                "Do you want to mark ${widget.yuvak!.name.toString()} ${widget.yuvak!.surname.toString()}'s location?",
                style: TextStyle(fontSize: 20),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () async {
                      Navigator.pop(context);

                      await Services.updateLocation(
                          widget.yuvak!.yid.toString(),
                          latLng!.longitude.toString(),
                          latLng!.latitude.toString());
                    },
                    child: Text(
                      "     Yes    ",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.green,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "     No    ",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.red,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ).whenComplete(() => Navigator.pop(context));
        },
        child: Container(
          color: Colors.green,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Set Location",
                  style: TextStyle(
                      color: Colors.white, letterSpacing: 1, fontSize: 18),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          if (position == null)
            Center(
              child: CupertinoActivityIndicator(
                radius: 18,
              ),
            ),
          if (position != null)
            GoogleMap(
              mapType: MapType.terrain,
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
              initialCameraPosition: CameraPosition(
                target: latLng!,
                zoom: 15.5,
              ),
              onMapCreated: (controller) => _googleMapController = controller,
              onTap: (argument) {
                setState(() {
                  latLng = argument;
                });
              },
              markers: <Marker>{
                Marker(
                  markerId: MarkerId(widget.yuvak!.yid.toString()),
                  position: latLng!,
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueOrange),
                ),
              },
            ),
        ],
      ),
    );
  }
}
