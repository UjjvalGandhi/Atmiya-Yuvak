import 'package:atmiyayuvak/Model/Remark.dart';
import 'package:atmiyayuvak/Model/Yuvak.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/textfield_widget.dart';
import 'package:atmiyayuvak/Yuvak/change_team.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class RemarksScreen extends StatefulWidget {
  RemarksScreen({this.title, this.yuvak});

  String? title;
  Data? yuvak;

  @override
  _RemarksScreenState createState() => _RemarksScreenState();
}

class _RemarksScreenState extends State<RemarksScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? remark;

  List<Ddata> remarkData = [];
  List<Ddata> remarkMainData = [];

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    await Services.getRemarkByYuvak(
        yid: widget.yuvak!.yid.toString()).then((value) {
      setState(() {
        if(value.ddata != null){
          remarkMainData = value.ddata!;
        }

      });
    });
  }

  void onSearch(String text) {
    setState(() {
      remarkData = [];
    });
    print(text);
    if (text == "") {
      return;
    }

    remarkMainData.forEach((e) {
        if (e.remark
          .toString()
          .toLowerCase()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          remarkData.add(e);
        });
      }
      if (getType(e.rel.toString()).toLowerCase().toString()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          remarkData.add(e);
        });
      }
      if (e.cdt
          .toString()
          .toLowerCase()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          remarkData.add(e);
        });
      }
    });

    setState(() {
      remarkData.toList().toSet();
    });

    print("sssss" + remarkData.toString());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBar(
          centerTitle: true,
          title: Text(
            widget.title!,
            style: const TextStyle(
              overflow: TextOverflow.ellipsis,
              fontSize: 20,
              letterSpacing: 1,
            ),
          ),
          actions: [
            if (int.parse(Preferences.kkLevel.toString()) <=
                int.parse(Global.conditions!.data!.changeTeam.toString()))
              IconButton(
                onPressed: () async {
                  Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => ChnageTeamScreen(
                            title: "Change Team",
                            yid: widget.yuvak!.yid.toString()),
                      ));
                },
                splashRadius: 20,
                padding: EdgeInsets.zero,
                icon: const Icon(
                  Icons.airline_stops_outlined,
                  color: Colors.white70,
                ),
              ),
            IconButton(
              onPressed: () async {
                LocationPermission permission;
                permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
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
                  EasyLoading.show();
                  Position position =
                  await Geolocator.getCurrentPosition(
                      desiredAccuracy: LocationAccuracy.high);
                  EasyLoading.dismiss();
                  await Services.updateLocation(
                      widget.yuvak!.yid.toString(),
                      position.longitude.toString(),
                      position.latitude.toString())
                      .whenComplete(() => Navigator.pop(context));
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
      );
    }else{
      EasyLoading.showInfo("Please Accept Location Permission.");
    }

              },
              splashRadius: 20,
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.location_on_outlined,
                color: Colors.white70,
              ),
            ),
          ],
          leading: IconButton(
            splashRadius: 20,
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.keyboard_arrow_left,
              color: Colors.white,
              size: 28,
            ),
          ),
        ),
      ),
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
          mini: true,
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                shape: Global.cardBorder,
                alignment: Alignment.center,
                actionsAlignment: MainAxisAlignment.spaceEvenly,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "New Remark",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
                content: Form(
                  key: formKey,
                  child: TextFormField(
                    onSaved: (newValue) {
                      setState(() {
                        remark = newValue;
                      });
                    },
                    validator: (value) {
                      if (value!.isEmpty) {
                        return Global.req;
                      }
                      return null;
                    },
                    minLines: 3,
                    maxLines: null,
                    cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                    decoration: inputDecoration(labelText: "Remark....."),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: InkWell(
                      onTap: () async {
                        formKey.currentState!.save();

                        if (formKey.currentState!.validate()) {
                          await Services.addNewRemark(
                                  context: context,
                                  remark: remark.toString(),
                                  remarkType: "4",
                                  yid: widget.yuvak!.yid.toString())
                              .whenComplete(() => Navigator.pop(context));
                          print(remark);
                        }
                      },
                      child: Text(
                        "Edu",
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.green,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 0, vertical: 8.0),
                    child: Text(
                      "|",
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.blueGrey,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: InkWell(
                      onTap: () async {
                        formKey.currentState!.save();

                        if (formKey.currentState!.validate()) {
                          await Services.addNewRemark(
                                  context: context,
                                  remark: remark.toString(),
                                  remarkType: "1",
                                  yid: widget.yuvak!.yid.toString())
                              .whenComplete(() => Navigator.pop(context));
                          print(remark);
                        }
                      },
                      child: Text(
                        "Personal",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.red,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 0, vertical: 8.0),
                    child: Text(
                      "|",
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.blueGrey,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: InkWell(
                      onTap: () async {
                        formKey.currentState!.save();

                        if (formKey.currentState!.validate()) {
                          await Services.addNewRemark(
                                  context: context,
                                  remark: remark.toString(),
                                  remarkType: "5",
                                  yid: widget.yuvak!.yid.toString())
                              .whenComplete(() => Navigator.pop(context));
                          print(remark);
                        }
                      },
                      child: Text(
                        "Job",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          child: Icon(Icons.add)),
      body: Scaffold(
        body: RefreshIndicator(
          onRefresh: () async {},
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8.0, vertical: 15),
                  child: Card(
                    elevation: Global.elevation,
                    shape: Global.cardBorder,
                    shadowColor: Global.shadowColor,
                    child: TextFieldWidget(
                      isEmail: false,
                      isPassword: false,
                      inputAction: TextInputAction.next,
                      hintText: 'Search by task remark....',
                      prefixIconData: Icons.search,
                      obscureText: false,
                      onChange: (value) {
                        onSearch(value);
                      },
                    ),
                  ),
                ),
                FutureBuilder<Remark>(
                  future: Services.getRemarkByYuvak(
                      yid: widget.yuvak!.yid.toString()),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return CupertinoActivityIndicator(
                        radius: 18,
                      );
                    }
                    Remark remark = snapshot.data!;

                    if (remark.error == null) {
                      return Center(
                        child: Lottie.asset(Global.nodata,
                            height: SizeConfig.heightMultiplier! * 50,
                            width: SizeConfig.heightMultiplier! * 50),
                      );
                    }

                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: remarkData.length != 0?remarkData.length:remark.ddata!.length,
                      itemBuilder: (context, index) {
                        if(remarkData.length != 0){
                          return showData(remarkData[index]);
                        }
                        return showData(remark.ddata![index]);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget showData(Ddata ddata) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        if(ddata.rel.toString() !="2" && ddata.rel.toString() !="3"){
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              shape: Global.cardBorder,
              alignment: Alignment.center,
              actionsAlignment: MainAxisAlignment.spaceEvenly,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Edit Remark",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              content: Form(
                key: formKey,
                child: TextFormField(
                  initialValue: ddata.remark,
                  onSaved: (newValue) {
                    setState(() {
                      remark = newValue;
                    });
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return Global.req;
                    }
                    return null;
                  },
                  minLines: 3,
                  maxLines: null,
                  cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                  decoration: inputDecoration(labelText: "Remark....."),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3.0),
                  child: InkWell(
                    onTap: () async {
                      formKey.currentState!.save();

                      if (formKey.currentState!.validate()) {
                        await Services.updateRemark(
                            context: context,
                            remark: remark.toString(),
                            remarkType: "4",
                            rid: ddata.rid.toString())
                            .whenComplete(() => Navigator.pop(context))
                            .whenComplete(() => setState(() {}));
                        print(remark);
                      }
                    },
                    child: Text(
                      "Edu",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.green,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 0, vertical: 8.0),
                  child: Text(
                    "|",
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.blueGrey,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3.0),
                  child: InkWell(
                    onTap: () async {
                      formKey.currentState!.save();

                      if (formKey.currentState!.validate()) {
                        await Services.updateRemark(
                            context: context,
                            remark: remark.toString(),
                            remarkType: "1",
                            rid: ddata.rid.toString())
                            .whenComplete(() => Navigator.pop(context))
                            .whenComplete(() => setState(() {}));
                        print(remark);
                      }
                    },
                    child: Text(
                      "Personal",
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.red,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 0, vertical: 8.0),
                  child: Text(
                    "|",
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.blueGrey,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3.0),
                  child: InkWell(
                    onTap: () async {
                      formKey.currentState!.save();

                      if (formKey.currentState!.validate()) {
                        await Services.updateRemark(
                            context: context,
                            remark: remark.toString(),
                            remarkType: "5",
                            rid: ddata.rid.toString())
                            .whenComplete(() => Navigator.pop(context))
                            .whenComplete(() => setState(() {}));
                        print(remark);
                      }
                    },
                    child: Text(
                      "Job",
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          );
        }else{
          EasyLoading.showInfo("Attendance and task remarks are not editable.",duration: Duration(milliseconds: 300));
        }


      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0),
        child: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      DateFormat(Global.dateFormat)
                          .format(DateTime.parse(ddata.cdt.toString()))
                          .toString(),
                      style: TextStyle(fontSize: 14, color: Colors.blueGrey),
                    ),
                  ),
                ],
              ),
            ),
            Card(
              elevation: Global.elevation,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                ),
              ),
              shadowColor: Global.shadowColor,
              child: Container(
                decoration: BoxDecoration(
                    border: Border(
                  top: BorderSide(
                      width: 3.0,
                      strokeAlign: StrokeAlign.inside,
                      color: getColor(ddata.rel.toString()),
                      style: BorderStyle.solid),
                )),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(ddata.remark.toString(),
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black)),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            getType(ddata.rel.toString()),
                            style:
                                TextStyle(fontSize: 14, color: Colors.blueGrey),
                          ),
                        ),
                      ],
                    )
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getType(String level) {
    if (level == "1") {
      return "Personal";
    } else if (level == "2") {
      return "Attendance";
    } else if (level == "3") {
      return "Task";
    } else if (level == "4") {
      return "Education";
    } else if (level == "5") {
      return "Job";
    } else {
      return "";
    }
  }

  Color getColor(String level) {
    if (level == "1") {
      return Colors.red;
    } else if (level == "2") {
      return Colors.blueGrey;
    } else if (level == "3") {
      return Colors.orangeAccent;
    } else if (level == "4") {
      return Colors.green;
    } else if (level == "5") {
      return Colors.blueAccent;
    } else {
      return Colors.transparent;
    }
  }
}
