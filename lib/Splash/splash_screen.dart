import 'dart:async';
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
    var _duration = Duration(seconds: 2);
    return Timer(_duration, navigationPage);
  }

  void navigationPage() async {
    //await Preferences.getLoginData();
    print(Preferences.token);
    if(Preferences.token.toString() != "null" && Preferences.token != "0"){

      getAfterLoginData();
      Navigator.pushReplacement(context,
          CupertinoPageRoute(builder: (BuildContext context) => MyNevBar()));
    }
    else{
      Navigator.pushReplacement(context,
          CupertinoPageRoute(builder: (BuildContext context) => LoginScreen()));
    }
  }

  getData()async{
    await Preferences.getLoginData();
  }
  getAfterLoginData()async{
    await Preferences.getLoginData();

    await Services.getConditons().then((value) async {

      final info = await PackageInfo.fromPlatform();

      if(Platform.isAndroid && (int.parse(info.buildNumber.toString()) != int.parse(value.data!.androidVersion.toString()))){
        EasyLoading.showInfo("Please App Update !!",
            duration: Duration(seconds: 99999));

        Future.delayed(const Duration(seconds: 5), () {
          exit(0);
        });
      }
      else if(Platform.isIOS && (int.parse(info.buildNumber.toString()) != int.parse(value.data!.iosVersion.toString()))){
        EasyLoading.showInfo("Please App Update !!",
            duration: Duration(seconds: 99999));

        Future.delayed(const Duration(seconds: 5), () {
          exit(0);
        });
      }



    });

    await Services.getEduOptions();
    await Services.getTeamsOption();
  }

  @override
  void initState() {
     startTime();
     getData();
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    animationController =
    AnimationController(vsync: this, duration: Duration(seconds: 1))
      ..forward();

    animation =  CurvedAnimation(
        parent: animationController!, curve: Curves.easeOut);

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
    ){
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
      body:  SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
                fit: FlexFit.tight,
                flex: 1,child: Container(child:  Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Text(Global.appName,style: TextStyle(fontSize: 22,letterSpacing: 3,color: Colors.deepOrange),),
                ),)),
             Flexible(
               fit: FlexFit.tight,
               flex: 5,
               child: Center(
                child: Image.asset(Global.avd,
                    width: animation!.value * 25 * SizeConfig.heightMultiplier!),
            ),
             ),

            Flexible(
                fit: FlexFit.tight,
                flex: 1,child: Container(child: CupertinoActivityIndicator(radius: 20,color: Colors.blueGrey,),))

          ],
        ),
      ),
    );
  }
}
