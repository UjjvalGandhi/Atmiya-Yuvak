import 'dart:io';

import 'package:atmiyayuvak/Splash/splash_screen.dart';
import 'package:atmiyayuvak/firebase_options.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';


import 'package:flutter_local_notifications/flutter_local_notifications.dart';


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await setupFlutterNotifications();
  showFlutterNotification(message);

  print('Handling a background message ${message.messageId}');
}

FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin;
AndroidNotificationChannel? channel;

bool isFlutterLocalNotificationsInitialized = false;

Future<void> setupFlutterNotifications() async {
  if (isFlutterLocalNotificationsInitialized) {
    return;
  }
  await FirebaseMessaging.instance
      .requestPermission(sound: true, badge: true, alert: true);
  await FirebaseMessaging.instance.setAutoInitEnabled(true);
  await Preferences.getLoginData();

  if(Preferences.token.toString() != "null" && Preferences.token.toString() != "0"){
    await FirebaseMessaging.instance.subscribeToTopic('all');
    await FirebaseMessaging.instance.subscribeToTopic('t${Preferences.tid}');
    print("KKID "+Preferences.token.toString());
    await FirebaseMessaging.instance.subscribeToTopic(Preferences.yid.toString());
  }else{

    await FirebaseMessaging.instance.unsubscribeFromTopic(Preferences.yid.toString());
    await FirebaseMessaging.instance.unsubscribeFromTopic("all");
    await FirebaseMessaging.instance.unsubscribeFromTopic('t${Preferences.tid}');
  }
  print("yes");


  if (Platform.isAndroid) {
    await FirebaseMessaging.instance
        .getToken()
        .then((value) => print("token " + value.toString()));
  } else if (Platform.isIOS) {

    await FirebaseMessaging.instance
        .getAPNSToken()
        .then((value) => print("getAPNSToken " + value.toString()));
  }

  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  channel = const AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description:
    'This channel is used for important notifications.', // description
    importance: Importance.high,
  );
  await flutterLocalNotificationsPlugin!
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel!);
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, sound: true, badge: true);
  isFlutterLocalNotificationsInitialized = true;
}

void showFlutterNotification(RemoteMessage message) {
  RemoteNotification? notification = message.notification;
  AndroidNotification? android = message.notification?.android;
  if (notification != null && android != null && !kIsWeb) {
    flutterLocalNotificationsPlugin!.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channel!.id,
          channel!.name,
          channelDescription: channel!.description,
          // TODO add a proper drawable resource to android, for now using
          //      one that already exists in example app.
          icon: 'launch_background',
        ),
      ),
      // payload:
      // notification.title.toString() + "555" + notification.body.toString(),
    );
  }
}

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  await Preferences.init();
  if (Platform.isAndroid) {
    await Firebase.initializeApp(
      name: "Atmiya Yuvak",
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } else {
    await Firebase.initializeApp(
      name: "ios",
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await setupFlutterNotifications();
  configLoading();
  runApp( MyApp());
}
void configLoading() {
  EasyLoading.instance
    ..userInteractions = false
    ..dismissOnTap = false;
}
class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  final navigatorKey = GlobalKey<NavigatorState>();
  @override
  void initState() {
    super.initState();
    var android = AndroidInitializationSettings('mipmap/ic_launcher');
    var ios = DarwinInitializationSettings();
    var platform = InitializationSettings(android: android, iOS: ios);
    flutterLocalNotificationsPlugin!.initialize(platform,
        onDidReceiveNotificationResponse: (details) {
          // navigatorKey.currentState!.push(
          //   CupertinoPageRoute(
          //     builder: ((context) => QuotesScreen(
          //       title: details.payload.toString().split("555").first.toString(),
          //       msg: details.payload.toString().split("555").last.toString(),
          //     )),
          //   ),
          // );
        });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;

      if (notification != null && android != null && !kIsWeb) {
        flutterLocalNotificationsPlugin!.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            iOS: DarwinNotificationDetails(),
            android: AndroidNotificationDetails(
              channel!.id,
              channel!.name,
              channelDescription: channel!.description,
              icon: 'mipmap/ic_launcher',
            ),
          ),
          payload: notification.title.toString() +
              "555" +
              notification.body.toString(),
        );
      }
    });


  }


  @override
  Widget build(BuildContext context) {
    return  LayoutBuilder(builder: (context, constraints) {
      SizeConfig().init(constraints, Orientation.portrait);

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.blue,
            useMaterial3: false
          ),
          builder: EasyLoading.init(),
          home:  SplashScreen(),
        );
      }
    );
  }
}


