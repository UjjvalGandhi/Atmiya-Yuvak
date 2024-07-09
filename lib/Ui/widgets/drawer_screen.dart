import 'package:atmiyayuvak/Auth/change_password.dart';
import 'package:atmiyayuvak/Messages/default_message.dart';
import 'package:atmiyayuvak/Report/report_screen.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Splash/splash_screen.dart';
import 'package:atmiyayuvak/Yuvak/update_yuvak.dart';
import 'package:atmiyayuvak/broadcast/broadcast_message.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/search/search_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geolocator/geolocator.dart';

class DrawerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            if (Preferences.img.toString() == "")
              Card(
                shape: Global.cardBorder,
                shadowColor: Global.shadowColor,
                elevation: Global.elevation,
                child: Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: const DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(
                        Global.noImage,
                      ),
                    ),
                  ),
                ),
              ),
            if (Preferences.img.toString() != "")
              Card(
                shape: Global.cardBorder,
                shadowColor: Global.shadowColor,
                elevation: Global.elevation,
                child: Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: CachedNetworkImageProvider(
                        Global.imgUrl + Preferences.img.toString(),
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(
              height: 10,
            ),
            Flexible(
              flex: 1,
              fit: FlexFit.loose,
              child: Container(
                child: Text(
                  "${Preferences.name.toString()} ${Preferences.surname.toString()}",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Flexible(
              flex: 1,
              fit: FlexFit.loose,
              child: Container(
                child: Text(
                  "${Preferences.mobile.toString()}",
                  style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                ),
              ),
            ),
            const Divider(),
            Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    if (Preferences.kkLevel.toString() == "2" || Preferences.isOptionShow == "1")
                      Row(
                        children: [
                          Expanded(
                              child: GestureDetector(
                            onTap: () async {
                              EasyLoading.show();

                              await Preferences.setChangeTeam(
                                  kkId: Global.mTeam!.data![0].subKkId, kkLevel: "3", tid: Global.mTeam!.data![0].tid,mid: Global.mTeam!.data![0].mainKkId);

                              EasyLoading.dismiss();
                              Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context) => SplashScreen(),));
                            },
                            child: Card(
                              elevation: 0,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(child: Text(Global.mTeam!.data![0].tname!)),
                              ),
                            ),
                          )),
                          Expanded(
                              child: GestureDetector(
                            onTap: () async{
                              EasyLoading.show();

                              await Preferences.setChangeTeam(
                                  kkId: Global.mTeam!.data![1].subKkId, kkLevel: "3", tid: Global.mTeam!.data![1].tid,mid: Global.mTeam!.data![1].mainKkId);
                              EasyLoading.dismiss();
                              Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context) => SplashScreen(),));

                            },
                            child: Card(
                              elevation: 3,
                              shadowColor: Colors.red.withOpacity(0.3),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(child: Text(Global.mTeam!.data![1].tname!)),
                              ),
                            ),
                          ))
                        ],
                      ),
                    ListTile(
                      shape: Global.cardBorder,
                      onTap: () {
                        Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => SearchYuvakScreen(),
                            ));
                      },
                      minLeadingWidth: 0,
                      leading: Icon(
                        Icons.search_outlined,
                        color: Colors.blueGrey,
                      ),
                      title: Text(
                        "Search Other Yuvak",
                        style: TextStyle(letterSpacing: 1),
                      ),
                    ),
                    ListTile(
                      shape: Global.cardBorder,
                      onTap: () {
                        Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => ReportHomeScreen(),
                            ));
                      },
                      minLeadingWidth: 0,
                      leading: Icon(
                        Icons.history_edu,
                        color: Colors.green,
                      ),
                      title: Text(
                        "Download Report",
                        style: TextStyle(letterSpacing: 1),
                      ),
                    ),
                    // ListTile(
                    //   shape: Global.cardBorder,
                    //   onTap: () {
                    //     Navigator.push(
                    //         context,
                    //         CupertinoPageRoute(
                    //           builder: (context) => BroadCastScreen(),
                    //         ));
                    //   },
                    //   minLeadingWidth: 0,
                    //   leading: Icon(
                    //     Icons.message_outlined,
                    //     color: Colors.blue,
                    //   ),
                    //   title: Text(
                    //     "Broadcast Message",
                    //     style: TextStyle(letterSpacing: 1),
                    //   ),
                    // ),
                    ListTile(
                      shape: Global.cardBorder,
                      onTap: () {
                        Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => DefaultMessageScreen(),
                            ));
                      },
                      minLeadingWidth: 0,
                      leading: Icon(
                        Icons.message_outlined,
                        color: Colors.blue,
                      ),
                      title: Text(
                        "Birthday Message",
                        style: TextStyle(letterSpacing: 1),
                      ),
                    ),
                    ListTile(
                      onTap: () async {
                        EasyLoading.show();
                        LocationPermission permission;
                        permission = await Geolocator.requestPermission();
                        if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
                          Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

                          await Services.updateLocation(
                              Preferences.yid.toString(), position.longitude.toString(), position.latitude.toString());
                        } else {
                          EasyLoading.showInfo("Please Accept Location Permission.");
                        }
                        EasyLoading.dismiss();
                      },
                      shape: Global.cardBorder,
                      minLeadingWidth: 0,
                      leading: Icon(
                        Icons.location_on_outlined,
                        color: Colors.deepOrange.withOpacity(0.8),
                      ),
                      title: Text(
                        "Set My Location",
                        style: TextStyle(letterSpacing: 1),
                      ),
                    ),
                    ListTile(
                      onTap: () {
                        Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => ChangePasswordScreen(),
                            ));
                      },
                      shape: Global.cardBorder,
                      minLeadingWidth: 0,
                      leading: Icon(
                        Icons.security,
                        color: Colors.red.withOpacity(0.8),
                      ),
                      title: Text(
                        "Chanage Password",
                        style: TextStyle(letterSpacing: 1),
                      ),
                    ),

                    ListTile(
                      onTap: () async {
                        EasyLoading.show();
                        await FirebaseMessaging.instance.unsubscribeFromTopic(Preferences.yid.toString());
                        await FirebaseMessaging.instance.unsubscribeFromTopic("all");
                        await Preferences.setLogout();
                        EasyLoading.dismiss();
                        Navigator.pushReplacement(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => SplashScreen(),
                            ));
                      },
                      shape: Global.cardBorder,
                      minLeadingWidth: 0,
                      leading: Icon(
                        Icons.logout,
                        color: Colors.brown,
                      ),
                      title: Text(
                        "Logout",
                        style: TextStyle(letterSpacing: 1),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
