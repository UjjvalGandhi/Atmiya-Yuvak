import 'package:atmiyayuvak/Auth/change_password.dart';
import 'package:atmiyayuvak/Home/MandalScreen.dart';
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
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geolocator/geolocator.dart';

class DrawerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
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
               Container(
                 child: Text(
                   "${Preferences.name.toString()} ${Preferences.surname.toString()}",
                   style: TextStyle(fontSize: 18),
                 ),
               ),
              const SizedBox(
                height: 5,
              ),
              Container(
                child: Text(
                  "${Preferences.mobile.toString()}",
                  style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                ),
              ),
              const Divider(),
              if (Global.mTeam != null && Preferences.isMentor == "1")
                GridView.builder(
          
                  itemCount: Global.mTeam?.data?.length ?? 0,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 3/1),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () async {
                        EasyLoading.show();
          
                        await Preferences.setChangeTeam(
                            kkId: Global.mTeam!.data![index].subKkId,
                            kkLevel: "2",
                            tid: Global.mTeam!.data![index].tid,
                            mid: Global.mTeam!.data![index].mainKkId);
          
                        EasyLoading.dismiss();
                        Navigator.pushReplacement(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => SplashScreen(),
                            ));
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),side: BorderSide(color: Colors.black12)),
                        color: Preferences.yid.toString() == Global.mTeam!.data![index].subKkId.toString()?Colors.blue:Colors.white,
                        elevation: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(child: Text("${Global.mTeam!.data![index].tname}",style: TextStyle(color: Preferences.yid.toString() == Global.mTeam!.data![index].subKkId.toString()?Colors.white:Colors.black),)),
                        ),
                      ),
                    );
                  },
                ),

              if (Global.yuvakType != null && Preferences.type != "Yuvak Mandal")
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if(0!= (Global.yuvakType?.data?.where((element) => (element.toString() != "Yuvak Mandal") && ((element.toString().contains("Mandal") && (Preferences.kkLevel.toString() == "1")) || (Preferences.type.toString() == element.toString())),).length ?? 0))
                    Text(" Yuvak Category",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,letterSpacing: 1),),
                    GridView.builder(
                      itemCount: Global.yuvakType?.data?.where((element) => (element.toString() != "Yuvak Mandal") && ((element.toString().contains("Mandal") && (Preferences.kkLevel.toString() == "1")) || (Preferences.type.toString() == element.toString())),).length ?? 0,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 3/1),
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () async {
                            Navigator.push(context, CupertinoPageRoute(builder: (context) => MandalHome(type: "${Global.yuvakType!.data!.where((element) => (element.toString() != "Yuvak Mandal") && ((element.toString().contains("Mandal") && (Preferences.kkLevel.toString() == "1")) || (Preferences.type.toString() == element.toString())),).toList()[index]}",title: "${Global.yuvakType!.data!.where((element) => (element.toString() != "Yuvak Mandal") && ((element.toString().contains("Mandal") && (Preferences.kkLevel.toString() == "1")) || (Preferences.type.toString() == element.toString())),).toList()[index]}", kk_level: Preferences.kkLevel.toString(),kkId: Preferences.yid.toString(),),));
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),side: BorderSide(color: Colors.black12)),
                            color: Preferences.yid.toString() == Global.yuvakType!.data!.where((element) => (element.toString() != "Yuvak Mandal") && ((element.toString().contains("Mandal") && (Preferences.kkLevel.toString() == "1")) || (Preferences.type.toString() == element.toString())),).toList()[index].toString()?Colors.blue:Colors.white,
                            elevation: 0,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(child: Text("${Global.yuvakType!.data!.where((element) => (element.toString() != "Yuvak Mandal") && ((element.toString().contains("Mandal") && (Preferences.kkLevel.toString() == "1")) || (Preferences.type.toString() == element.toString())),).toList()[index]}",style: TextStyle(color: Preferences.type.toString() == Global.yuvakType!.data!.where((element) => (element.toString() != "Yuvak Mandal") && ((element.toString().contains("Mandal") && (Preferences.kkLevel.toString() == "1")) || (Preferences.type.toString() == element.toString())),).toList()[index].toString()?Colors.black:Colors.white),)),
                            ),
                          ),
                        );
                      },
                    ),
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

              if(Preferences.kkLevel.toString() == "1" ||Preferences.kkLevel.toString() == "2" || Preferences.isMentor == "1")
              ListTile(
                shape: Global.cardBorder,
                onTap: () {
                  Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => BroadCastScreen(),
                      ));
                },
                minLeadingWidth: 0,
                leading: Icon(
                  Icons.send_outlined,
                  color: Colors.cyan,
                ),
                title: Text(
                  "Broadcast Message",
                  style: TextStyle(letterSpacing: 1),
                ),
              ),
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
        ),
      ),
    );
  }
}
