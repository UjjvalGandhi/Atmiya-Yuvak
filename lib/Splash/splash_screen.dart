import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:atmiyayuvak/Auth/login_screen.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/bottombar_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  var _visible = true;

  AnimationController? animationController;
  Animation<double>? animation;

  startTime() async {
    var _duration = Duration(seconds: 0);
    return Timer(_duration, navigationPage);
  }


  void navigationPage() async {
    // Must load the saved session before deciding where to go: initState()
    // starts this timer and getData() concurrently, so the stored token is
    // not guaranteed to be in memory yet.
    await Preferences.getLoginData();

    final token = Preferences.token?.toString() ?? "null";
    final isLoggedIn = token != "null" && token != "0" && token.isNotEmpty;

    if (isLoggedIn) {
      // Populates Global.mTeam etc., which the drawer's team-change grid needs.
      // Guarded: Services.getYuvakDept() has no try/catch of its own, so an
      // offline start or an error payload must not strand us on the splash.
      try {
        await getAfterLoginData();
      } catch (e) {
        log("getAfterLoginData failed: $e");
      }
      if (!mounted) return;
      Navigator.pushReplacement(context,
          CupertinoPageRoute(builder: (BuildContext context) => MyNevBar()));
    } else {
      if (!mounted) return;
      Navigator.pushReplacement(context,
          CupertinoPageRoute(builder: (BuildContext context) => LoginScreen()));
    }

    if(false) {
      await Services.getConditons().then((value) async {
        final info = await PackageInfo.fromPlatform();


        if (Preferences.token.toString() != "null" &&
            Preferences.token != "0") {
          getAfterLoginData();

          print("sssssss" + value.data.toString());
          if (Platform.isAndroid &&
              (int.parse(info.buildNumber.toString()) !=
                  int.parse(value.data!.androidVersion.toString()))) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) =>
                  AlertDialog(

                    shape: Global.cardBorder,
                    alignment: Alignment.center,
                    actionsAlignment: MainAxisAlignment.spaceEvenly,
                    title: Text(
                      "New App Version is available.\n\nPlease App Update first.",
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    actions: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () async {
                            await launchInBrowser(
                                value.data!.androidUrl.toString());
                          },
                          child: Text(
                            "Update Now",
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
                            exit(0);
                          },
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.red,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
            );
          } else if (Platform.isIOS &&
              (int.parse(info.buildNumber.toString()) !=
                  int.parse(value.data!.iosVersion.toString()))) {
            print("sssssssssss " + info.buildNumber.toString());
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) =>
                  AlertDialog(

                    shape: Global.cardBorder,
                    alignment: Alignment.center,
                    actionsAlignment: MainAxisAlignment.spaceEvenly,
                    title: Text(
                      "New App Version is available.\n\nPlease App Update first.",
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    actions: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () async {
                            await launchInBrowser(
                                value.data!.iosUrl.toString());
                          },
                          child: Text(
                            "Update Now",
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
                            exit(0);
                          },
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.red,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
            );
          } else {
            Navigator.pushReplacement(context,
                CupertinoPageRoute(
                    builder: (BuildContext context) => MyNevBar()));
          }
        } else {
          Navigator.pushReplacement(context,
              CupertinoPageRoute(
                  builder: (BuildContext context) => LoginScreen()));
        }
      });
    }
  }

  getData() async {
    await Preferences.getLoginData();
  }

  getAfterLoginData() async {
    await Preferences.getLoginData();
    await Services.getEduOptions();
    await Services.getYuvakDept();
    await Services.getTeamsOption();
    await Services.getMentorTeams();


    print(Preferences.kkLevel);
    print(Preferences.yid);
    print(Preferences.tid);
    print(Preferences.kkId);
  }

  @override
  void initState() {
    startTime();
    getData();
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    animationController =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300))
          ..forward();

    animation =
        CurvedAnimation(parent: animationController!, curve: Curves.easeOut);

    animation!.addListener(() => this.setState(() {}));

    setState(() {
      _visible = !_visible;
    });

    getPermission();
    super.initState();
  }

  void getPermission() async {
    var token = await FirebaseMessaging.instance.getToken();
    print(token);
    Map<Permission, PermissionStatus> statuses = await [
      Permission.location,
      Permission.notification,
      //Permission.contacts,
      //Permission.phone,
      //Permission.camera,
      //Permission.storage,
      //Permission.manageExternalStorage,
    ].request();

    if (statuses[Permission.location]!.isDenied ||
            statuses[Permission.notification]!.isDenied
        // || statuses[Permission.contacts]!.isDenied ||
        // statuses[Permission.phone]!.isDenied ||
        // statuses[Permission.manageExternalStorage]!.isDenied ||
        // statuses[Permission.storage]!.isDenied ||
        // statuses[Permission.camera]!.isDenied
        ) {
      EasyLoading.showToast("Any Permission Is Denied.",
          duration: Duration(seconds: 1));

      exit(0);
    }
  }

  void dispose() {
    animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
                fit: FlexFit.tight,
                flex: 1,
                child: Container(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0),
                    child: Text(
                      Global.appName,
                      style: TextStyle(
                          fontSize: 22,
                          letterSpacing: 3,
                          color: Colors.deepOrange),
                    ),
                  ),
                )),
            Flexible(
              fit: FlexFit.tight,
              flex: 5,
              child: Center(
                child: Image.asset(Global.avd,
                    width:
                        animation!.value * 25 * SizeConfig.heightMultiplier!),
              ),
            ),
            Flexible(
                fit: FlexFit.tight,
                flex: 1,
                child: Container(
                  child: CupertinoActivityIndicator(
                    radius: 20,
                    color: Colors.blueGrey,
                  ),
                ),)
          ],
        ),
      ),
    );
  }
}
