import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Splash/splash_screen.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/bottombar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/button_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  _ChangePasswordScreenState createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  String? password;
  String? confirmPassword;
  bool? isVisible = true;
  bool? iscVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          context: context,
          title: "Password",
          isDrawer: false,
          onPressed: (){Navigator.pop(context);},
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
                            obscureText: isVisible! ? false : true,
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
                              labelText: "Password",
                              prefixIcon: Icon(
                                Icons.lock_outline,
                                size: 18,
                                color: Global.themeColor,
                              ),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isVisible = !isVisible!;
                                  });
                                },
                                child: Icon(
                                  !isVisible!
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  size: 18,
                                  color: Global.themeColor,
                                ),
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
                            obscureText: iscVisible ! ? false : true,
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
                              labelText: "Confirm Password",
                              prefixIcon: Icon(
                                Icons.lock_outline,
                                size: 18,
                                color: Global.themeColor,
                              ),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    iscVisible = !iscVisible!;
                                  });
                                },
                                child: Icon(
                                  !iscVisible!
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  size: 18,
                                  color: Global.themeColor,
                                ),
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
                        title: 'Change Password',
                        hasBorder: false,
                        color: Global.themeColor,
                        press: () async {
                          _formKey.currentState!.save();

                          if (_formKey.currentState!.validate()) {

                            if(password.toString() == confirmPassword.toString()){
                              print(password);
                              print(confirmPassword);
                              await Services.changePassword(context: context,yid: Preferences.yid,password: password.toString()).then((value)async {
                                if(value == true){

                                  await Preferences.setLogout();
                                  Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context) => SplashScreen(),));
                                }
                                else{
                                  EasyLoading.showError("Password not Change.");
                                }
                              });
                            }
                            else{
                              EasyLoading.showError("Password & Confirm Password not match.");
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
