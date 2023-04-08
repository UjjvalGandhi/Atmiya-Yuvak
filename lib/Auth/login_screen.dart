import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/bottombar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/button_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String? email;
  String? password;
  bool? isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: SizeConfig.heightMultiplier! * 5,
              ),
              Container(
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
              ),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 5,
              ),
              Center(
                child: Image.asset(Global.avd,
                    width: 25 * SizeConfig.heightMultiplier!),
              ),
              Container(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0.0),
                  child: Text(
                    "Login",
                    style: TextStyle(
                        fontSize: 18, letterSpacing: 3, color: Colors.blueGrey),
                  ),
                ),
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
                      TextFormField(
                        textInputAction: TextInputAction.done,
                        obscureText: isVisible! ? false : true,
                        cursorColor: Global.themeColor,
                        style: TextStyle(
                          fontSize: 14.0,
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[0-9]'),
                          ),
                        ],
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
                            borderSide: BorderSide(color: Global.themeColor),
                          ),
                          labelText: "Mobile Number",
                          prefixIcon: Icon(
                            Icons.call,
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
                          email = value;
                        },
                      ),
                      const SizedBox(
                        height: 10.0,
                      ),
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
                        height: 20.0,
                      ),
                      ButtonWidget(
                        title: 'Login',
                        hasBorder: false,
                        color: Global.themeColor,
                        press: () async {
                          _formKey.currentState!.save();

                          if (_formKey.currentState!.validate()) {
                            bool login =await Services.login(context: context,email: email,password: password);
                            print(email);
                            print(password);

                            if(login == true){
                              Navigator.pushReplacement(context,
                                       CupertinoPageRoute(builder: (BuildContext context) => MyNevBar()));
                            }
                          }
                          //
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
