import 'package:atmiyayuvak/Model/DefaultMsg.dart';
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

class DefaultMessageScreen extends StatefulWidget {
  const DefaultMessageScreen({Key? key}) : super(key: key);

  @override
  _DefaultMessageScreenState createState() => _DefaultMessageScreenState();
}

class _DefaultMessageScreenState extends State<DefaultMessageScreen> {
  final _formKey = GlobalKey<FormState>();

  String? msg;

  @override
  void initState() {
    getData();
    super.initState();
  }

  void getData() async {
    await Services.getDefaultMsg().then((value) {
      print(value.data!.first.message);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          context: context,
          title: "Birthday Message",
          isDrawer: false,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: FutureBuilder<DefaultMsg>(
          future: Services.getDefaultMsg(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(child: CupertinoActivityIndicator());
            }
            if (snapshot.data!.error == false) {
              msg = snapshot.data!.data!.first.message.toString();
            }
            return SafeArea(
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
                                  initialValue: msg,
                                  textInputAction: TextInputAction.done,
                                  maxLength: 700,
                                  cursorColor: Global.themeColor,
                                  style: TextStyle(
                                    fontSize: 14.0,
                                  ),
                                  maxLines: 8,
                                  minLines: 1,
                                  decoration: InputDecoration(
                                    labelStyle:
                                        TextStyle(color: Global.themeColor),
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
                                    msg = value;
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
                            Container(
                              width: SizeConfig.widthMultiplier! * 50,
                              height: SizeConfig.heightMultiplier! * 5,
                              child: ButtonWidget(
                                title: 'Save Message',
                                hasBorder: false,
                                color: Global.themeColor,
                                press: () async {
                                  _formKey.currentState!.save();

                                  if (_formKey.currentState!.validate()) {
                                    await Services.insertDefaultMsg(
                                            context: context,
                                            msg: msg,
                                            type: "1")
                                        .whenComplete(
                                            () => Navigator.pop(context));
                                  }
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 20.0,
                            ),
                            Row(
                              children: [
                                Container(
                                    width: SizeConfig.widthMultiplier! * 80,
                                    child: Text(
                                      "Note: This message use for today birthday whatsapp message. Message must be include { name } keyword. Name keyword automatically replace to original yuvak name.",
                                      maxLines: null,
                                      textAlign: TextAlign.justify,
                                      style: TextStyle(color: Colors.grey.withOpacity(0.5)),
                                    ))
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
    );
  }
}
