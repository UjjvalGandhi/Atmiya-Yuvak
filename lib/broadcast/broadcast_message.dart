import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Splash/splash_screen.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/bottombar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/button_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class BroadCastScreen extends StatefulWidget {
  const BroadCastScreen({Key? key}) : super(key: key);

  @override
  _BroadCastScreenState createState() => _BroadCastScreenState();
}

class _BroadCastScreenState extends State<BroadCastScreen> {
  final _formKey = GlobalKey<FormState>();
  String? password;
  String? confirmPassword;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          context: context,
          title: "Broadcast Message",
          isDrawer: false,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: SizeConfig.heightMultiplier! * 5,
              ),
              Center(
                child: Image.asset(Global.avd,
                    width: 25 * SizeConfig.heightMultiplier!),
              ),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 3,
              ),
              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          TextFormField(
                            textInputAction: TextInputAction.done,
                            maxLength: 50,
                            cursorColor: Global.themeColor,
                            style: TextStyle(
                              fontSize: 14.0,
                            ),
                            decoration: InputDecoration(
                              labelStyle: TextStyle(color: Global.themeColor),
                              focusColor: Global.themeColor,
                              filled: true,
                              enabledBorder: UnderlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide:
                                    BorderSide(color: Global.themeColor),
                              ),
                              labelText: "Title...",
                              prefixIcon: Icon(
                                Icons.message,
                                size: 18,
                                color: Global.themeColor,
                              ),
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return Global.req;
                              }
                              return null;
                            },
                            onSaved: (value) {
                              password = value;
                            },
                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10.0,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          TextFormField(
                            textInputAction: TextInputAction.done,
                            maxLength: 300,
                            cursorColor: Global.themeColor,
                            style: TextStyle(
                              fontSize: 14.0,
                            ),
                            decoration: InputDecoration(
                              labelStyle: TextStyle(color: Global.themeColor),
                              focusColor: Global.themeColor,
                              filled: true,
                              enabledBorder: UnderlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide:
                                    BorderSide(color: Global.themeColor),
                              ),
                              labelText: "Message....",
                              prefixIcon: Icon(
                                Icons.message,
                                size: 18,
                                color: Global.themeColor,
                              ),
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return Global.req;
                              }
                              return null;
                            },
                            onSaved: (value) {
                              confirmPassword = value;
                            },
                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      ButtonWidget(
                        title: 'Send Message',
                        hasBorder: false,
                        color: Global.themeColor,
                        press: () async {
                          _formKey.currentState!.save();

                          if (_formKey.currentState!.validate()) {
                            print(password);
                            print(confirmPassword);



                            if (Global.mTeam != null &&
                                Preferences.isMentor == "1") {
                              for (var item in Global.mTeam?.data ?? []) {
                                await Services.sendAllNotification(
                                    context: context,
                                    title: password,
                                    body: confirmPassword,
                                    topic: "t${item.tid}");
                                    // .whenComplete(() => Navigator.pop(context));
                              }
                            }else if (Preferences.kkLevel == "1") {
                              await Services.sendAllNotification(
                                  context: context,
                                  title: password,
                                  body: confirmPassword,
                                  topic: "all");
                            }else{
                              await Services.sendAllNotification(
                                  context: context,
                                  title: password,
                                  body: confirmPassword,
                                  topic: "t${Preferences.tid}");
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
