import 'package:atmiyayuvak/Model/Sabha.dart';
import 'package:atmiyayuvak/Sabha/yuvak_list_screen.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/drawer_screen.dart';
import 'package:atmiyayuvak/Ui/widgets/textfield_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/padhramni_screen.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:lottie/lottie.dart';

class SabhaHomeScreen extends StatefulWidget {
  const SabhaHomeScreen({super.key, required this.title});

  final String title;

  @override
  State<SabhaHomeScreen> createState() => _SabhaHomeScreenState();
}

class _SabhaHomeScreenState extends State<SabhaHomeScreen> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? reason;
  DateTime? date;
  TimeOfDay? time;
  String? sabhaDate;
  String? sabhaTime;
  bool? isSabha = true;
  bool? isPadhramni = false;
  List<Data> sabhaData = [];
  List<Data> sabhaMainData = [];
  CustomInfoWindowController customInfoWindowController = CustomInfoWindowController();
  @override
  void initState() {
    super.initState();
    date = DateTime.now();
    time = TimeOfDay(hour: 20, minute: 30);

    sabhaDate = DateFormat(Global.dateFormat).format(DateTime.now()).toString();
    sabhaTime = "${time!.hour}:${time!.minute}";
    isSabha = true;
    getData();
  }

  getData() async {
    await Services.getSabhaByKK(
      kkId: Preferences.yid,
    ).then((value) {
      setState(() {
        if (value.data != null) {
          sabhaMainData = value.data!;
        }
      });
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  void onSearch(String text) {
    setState(() {
      sabhaData = [];
    });
    print(text);
    if (text == "") {
      return;
    }

    sabhaMainData.forEach((e) {
      if (e.title
          .toString()
          .toLowerCase()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          sabhaData.add(e);
        });
      }
      if (e.date
          .toString()
          .toLowerCase()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          sabhaData.add(e);
        });
      }
      if (e.time
          .toString()
          .toLowerCase()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          sabhaData.add(e);
        });
      }
    });

    setState(() {
      sabhaData.toList().toSet();
    });

    print("sssss" + sabhaData.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
            context: context,
            title: widget.title,
            scaffoldKey: scaffoldKey,
            isDrawer: true,
            onPressed: () {
              print(scaffoldKey.currentState!.isDrawerOpen);
              if (scaffoldKey.currentState!.isDrawerOpen) {
                Navigator.pop(context);
              } else {
                scaffoldKey.currentState!.openDrawer();
              }
            }),
      ),
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
          mini: true,
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            setState(() {
              date = DateTime.now();
              time = TimeOfDay(hour: 20, minute: 30);

              sabhaDate = DateFormat(Global.dateFormat)
                  .format(DateTime.now())
                  .toString();
              sabhaTime = "${time!.hour}:${time!.minute}";
              isSabha = true;
            });
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) => StatefulBuilder(
                builder: (context, ssetState) {
                  return AlertDialog(
                    shape: Global.cardBorder,
                    alignment: Alignment.center,
                    actionsAlignment: MainAxisAlignment.spaceEvenly,
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "New Sabha",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                    content: Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextFormField(
                            //initialValue: ddata.remark,
                            onSaved: (newValue) {
                              ssetState(() {
                                reason = newValue;
                              });
                            },
                            validator: (value) {
                              if (value!.isEmpty) {
                                return Global.req;
                              }
                              return null;
                            },

                            cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                            decoration:
                                inputDecoration(labelText: "Title....."),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          TextFormField(
                            onTap: () async {
                              final DateTime? picked = await showDatePicker(
                                  context: context,
                                  helpText: "Select Date ",
                                  initialDate: date!,
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime(2200));
                              if (date != null && picked != null) {
                                ssetState(
                                  () {
                                    sabhaDate = DateFormat(Global.dateFormat)
                                        .format(picked)
                                        .toString();
                                  },
                                );
                                print(sabhaDate);
                              }
                            },
                            controller: TextEditingController(text: sabhaDate),
                            onSaved: (newValue) {
                              ssetState(() {
                                sabhaDate = newValue;
                              });
                            },
                            validator: (value) {
                              if (value!.isEmpty) {
                                return Global.req;
                              }
                              return null;
                            },
                            readOnly: true,
                            cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                            decoration:
                                inputDecoration(labelText: "Select Date"),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          TextFormField(
                            onTap: () async {
                              time = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now());

                              if (time != null) {
                                ssetState(() {
                                  sabhaTime = "${time!.hour}:${time!.minute}";
                                });
                              }
                            },
                            controller: TextEditingController(text: sabhaTime),
                            onSaved: (newValue) {
                              ssetState(() {
                                sabhaTime = newValue;
                              });
                            },
                            validator: (value) {
                              if (value!.isEmpty) {
                                return Global.req;
                              }
                              return null;
                            },
                            readOnly: true,
                            cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                            decoration:
                                inputDecoration(labelText: "Select Time"),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Checkbox(
                                visualDensity: VisualDensity.standard,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5)),
                                value: isSabha,
                                onChanged: (value) {
                                  ssetState(() {
                                    isPadhramni = !isPadhramni!;
                                    isSabha = !isSabha!;
                                  });
                                },
                              ),
                              Text("Sabha"),
                              Checkbox(
                                visualDensity: VisualDensity.standard,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5)),
                                value: isPadhramni,
                                onChanged: (value) {
                                  ssetState(() {
                                    isPadhramni = !isPadhramni!;
                                    isSabha = !isSabha!;
                                  });
                                },
                              ),
                              Text("Padhramni"),
                            ],
                          )
                        ],
                      ),
                    ),
                    actions: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () async {
                            formKey.currentState!.save();

                            if (formKey.currentState!.validate()) {
                              String st = isSabha == true
                                  ? "1"
                                  : isPadhramni == true
                                      ? "2"
                                      : "0";
                              await Services.createSabha(
                                context: context,
                                kk_id: Preferences.yid,
                                title: reason.toString(),
                                date: sabhaDate,
                                time: sabhaTime,
                                isSabha: st,
                              ).whenComplete(() => Navigator.pop(context));
                              setState(() {
                                isSabha = true;
                                isPadhramni = false;
                              });
                              print(reason);
                              print(sabhaDate);
                              print(sabhaTime);
                            }
                          },
                          child: const Text(
                            "Create",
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
                          onTap: () async {
                            ssetState(() {
                              sabhaDate = "";
                              sabhaTime = "";
                              isSabha = true;
                              isPadhramni = false;
                            });
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.red,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ).whenComplete(() => setState(() {}));
          },
          child: const Icon(Icons.add)),
      body: Scaffold(
        key: scaffoldKey,
        drawer: DrawerWidget(),
        body: RefreshIndicator(
          onRefresh: () async {
            setState(() {});
          },
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics()),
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
                      hintText: 'Search by title,date....',
                      prefixIconData: Icons.search,
                      obscureText: false,
                      onChange: (value) {
                        onSearch(value);
                      },
                    ),
                  ),
                ),
                FutureBuilder<Sabha>(
                    future: Services.getSabhaByKK(
                      kkId: Preferences.yid,
                    ),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return CupertinoActivityIndicator(
                          radius: 18,
                        );
                      }
                      Sabha sabha = snapshot.data!;

                      if (sabha.error == null) {
                        return Center(
                          child: Lottie.asset(Global.nodata,
                              height: SizeConfig.heightMultiplier! * 50,
                              width: SizeConfig.heightMultiplier! * 50),
                        );
                      }
                      return ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: sabhaData.length != 0
                            ? sabhaData.length
                            : sabha.data!.length,
                        itemBuilder: (context, index) {
                          if (sabhaData.length != 0) {
                            return showData(sabhaData[index]);
                          }
                          return showData(sabha.data![index]);
                        },
                      );
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget showData(Data? data) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        Navigator.push(
            context,
            CupertinoPageRoute(
              builder: (context) => YuvakListScreen(
                  tid: Preferences.tid.toString(),
                  yid: Preferences.yid.toString(),
                  kk_level: Preferences.kkLevel.toString(),
                  sid: data.sid.toString(),
                  title: Global.att),
            ));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0),
        child: Card(
          elevation: Global.elevation,
          shape: Global.cardBorder,
          shadowColor: Global.shadowColor,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      fit: FlexFit.tight,
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              child: Text(
                                data!.title.toString(),
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.w600),
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${DateFormat(Global.viewDateFormat).format(DateTime.parse(data.date.toString()))} | ${DateFormat("h:m a").format(DateFormat("hh:mm").parse(data.time.toString()))}",
                                  style: TextStyle(
                                      color: Colors.blueGrey, fontSize: 14),
                                ),
                                Row(
                                  children: [
                                    if(data.isSabha.toString() == "2")
                                    IconButton(
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () async {
                                          Navigator.push(context, CupertinoPageRoute(builder: (context) => PadhramniPage(sid:data.sid.toString() ),));
                                      },
                                      padding: EdgeInsets.zero,
                                      splashRadius: 20,
                                      icon: const Icon(
                                        Icons.people_alt_outlined,
                                        color: Colors.blue,
                                      ),
                                    ),
                                    if (DateFormat(Global.dateFormat)
                                                .format(DateTime(
                                                    DateTime.now().year,
                                                    DateTime.now().month,
                                                    DateTime.now().day))
                                                .compareTo(DateFormat(
                                                        Global.dateFormat)
                                                    .parse(data.date.toString())
                                                    .toString()) <=
                                            0 &&
                                        Preferences.yid.toString() ==
                                            data.kkId.toString())
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () async {
                                          setState(() {
                                            sabhaDate = data.date.toString();
                                            sabhaTime = data.time.toString();
                                            isSabha =
                                                data.isSabha.toString() == "1"
                                                    ? true
                                                    :  false;
                                            isPadhramni = !isSabha!;
                                          });
                                          print("isSabha "+isSabha.toString());
                                          print("isPadhramni "+isPadhramni.toString());
                                          showDialog(
                                            barrierDismissible: false,
                                            context: context,
                                            builder: (context) =>
                                                StatefulBuilder(
                                              builder: (context, ssetState) {
                                                return AlertDialog(
                                                  shape: Global.cardBorder,
                                                  alignment: Alignment.center,
                                                  actionsAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  title: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        "Edit Sabha",
                                                        style: TextStyle(
                                                            fontSize: 20),
                                                      ),
                                                    ],
                                                  ),
                                                  content: Form(
                                                    key: formKey,
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        TextFormField(
                                                          initialValue: data
                                                              .title
                                                              .toString(),
                                                          onSaved: (newValue) {
                                                            ssetState(() {
                                                              reason = newValue;
                                                            });
                                                          },
                                                          validator: (value) {
                                                            if (value!
                                                                .isEmpty) {
                                                              return Global.req;
                                                            }
                                                            return null;
                                                          },
                                                          cursorColor:
                                                              const Color
                                                                      .fromRGBO(
                                                                  25,
                                                                  118,
                                                                  218,
                                                                  1),
                                                          decoration:
                                                              inputDecoration(
                                                                  labelText:
                                                                      "Title....."),
                                                        ),
                                                        SizedBox(
                                                          height: 10,
                                                        ),
                                                        TextFormField(
                                                          onTap: () async {
                                                            final DateTime?
                                                                picked =
                                                                await showDatePicker(
                                                                    context:
                                                                        context,
                                                                    helpText:
                                                                        "Select Date ",
                                                                    initialDate:
                                                                        date!,
                                                                    firstDate:
                                                                        DateTime(
                                                                            1900),
                                                                    lastDate:
                                                                        date!);
                                                            if (date != null &&
                                                                picked !=
                                                                    null) {
                                                              ssetState(
                                                                () {
                                                                  sabhaDate = DateFormat(
                                                                          Global
                                                                              .dateFormat)
                                                                      .format(
                                                                          picked)
                                                                      .toString();
                                                                },
                                                              );
                                                              print(sabhaDate);
                                                            }
                                                          },
                                                          controller:
                                                              TextEditingController(
                                                                  text:
                                                                      sabhaDate),
                                                          onSaved: (newValue) {
                                                            ssetState(() {
                                                              sabhaDate =
                                                                  newValue;
                                                            });
                                                          },
                                                          validator: (value) {
                                                            if (value!
                                                                .isEmpty) {
                                                              return Global.req;
                                                            }
                                                            return null;
                                                          },
                                                          readOnly: true,
                                                          cursorColor:
                                                              const Color
                                                                      .fromRGBO(
                                                                  25,
                                                                  118,
                                                                  218,
                                                                  1),
                                                          decoration:
                                                              inputDecoration(
                                                                  labelText:
                                                                      "Select Date"),
                                                        ),
                                                        SizedBox(
                                                          height: 10,
                                                        ),
                                                        TextFormField(
                                                          onTap: () async {
                                                            time = await showTimePicker(
                                                                context:
                                                                    context,
                                                                initialTime:
                                                                    TimeOfDay
                                                                        .now());

                                                            if (time != null) {
                                                              ssetState(() {
                                                                sabhaTime =
                                                                    "${time!.hour}:${time!.minute}";
                                                              });
                                                            }
                                                          },
                                                          controller:
                                                              TextEditingController(
                                                                  text:
                                                                      sabhaTime),
                                                          onSaved: (newValue) {
                                                            ssetState(() {
                                                              sabhaTime =
                                                                  newValue;
                                                            });
                                                          },
                                                          validator: (value) {
                                                            if (value!
                                                                .isEmpty) {
                                                              return Global.req;
                                                            }
                                                            return null;
                                                          },
                                                          readOnly: true,
                                                          cursorColor:
                                                              const Color
                                                                      .fromRGBO(
                                                                  25,
                                                                  118,
                                                                  218,
                                                                  1),
                                                          decoration:
                                                              inputDecoration(
                                                                  labelText:
                                                                      "Select Time"),
                                                        ),
                                                        SizedBox(
                                                          height: 10,
                                                        ),
                                                        Row(
                                                          children: [
                                                            Checkbox(
                                                              visualDensity:
                                                                  VisualDensity
                                                                      .standard,
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              5)),
                                                              value: isSabha,
                                                              onChanged:
                                                                  (value) {
                                                                ssetState(() {
                                                                  isPadhramni =
                                                                      !isPadhramni!;
                                                                  isSabha =
                                                                      !isSabha!;
                                                                });
                                                              },
                                                            ),
                                                            Text("Sabha"),
                                                            Checkbox(

                                                              visualDensity:
                                                                  VisualDensity
                                                                      .standard,
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              5)),
                                                              value:
                                                                  isPadhramni,
                                                              onChanged:
                                                                  (value) {
                                                                ssetState(() {
                                                                  isPadhramni =
                                                                      !isPadhramni!;
                                                                  isSabha =
                                                                      !isSabha!;
                                                                });
                                                              },
                                                            ),
                                                            Text("Padhramni"),
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                  actions: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8.0),
                                                      child: InkWell(
                                                        onTap: () async {
                                                          formKey.currentState!
                                                              .save();
                                                          String st = isSabha == true
                                                              ? "1"
                                                              : isPadhramni == true
                                                              ? "2"
                                                              : "0";
                                                          if (formKey
                                                              .currentState!
                                                              .validate()) {
                                                            await Services
                                                                .updateSabha(
                                                              context: context,
                                                              sid: data.sid
                                                                  .toString(),
                                                              title: reason
                                                                  .toString(),
                                                              date: sabhaDate,
                                                              time: sabhaTime,
                                                              isSabha:
                                                              st,
                                                            ).whenComplete(() =>
                                                                Navigator.pop(
                                                                    context));
                                                            setState(() {
                                                              isSabha = true;
                                                              isPadhramni = false;
                                                            });
                                                            print(reason);
                                                            print(sabhaDate);
                                                            print(sabhaTime);
                                                          }
                                                        },
                                                        child: const Text(
                                                          "Edit",
                                                          style: TextStyle(
                                                              fontSize: 18,
                                                              color:
                                                                  Colors.green,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8.0),
                                                      child: InkWell(
                                                        onTap: () async {
                                                          ssetState(() {
                                                            sabhaDate = "";
                                                            sabhaTime = "";


                                                              isSabha = true;
                                                              isPadhramni = false;


                                                          });
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                        child: const Text(
                                                          "Cancel",
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              color: Colors.red,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            ),
                                          ).whenComplete(() => setState(() {}));
                                        },
                                        padding: EdgeInsets.zero,
                                        splashRadius: 20,
                                        icon: const Icon(
                                          Icons.edit_outlined,
                                          color: Colors.purple,
                                        ),
                                      ),


                                    // GestureDetector(
                                    //   onTap: () {},
                                    //   child: Container(
                                    //     alignment: Alignment.centerLeft,
                                    //     width: 35,
                                    //     height: 25,
                                    //     child: Image.asset(Global.wp),
                                    //   ),
                                    // ),
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if(data.isSabha.toString() != "2")
                SizedBox(
                  height: 5,
                ),
                if(data.isSabha.toString() != "2")
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Flexible(
                      child: Text(
                        data.totalYuvak.toString().padLeft(2, "0"),
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Flexible(child: Text("|")),
                    Flexible(
                      child: Text(
                        data.present.toString().padLeft(2, "0"),
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.green,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Flexible(child: Text("|")),
                    Flexible(
                      child: Text(
                        data.absent.toString().padLeft(2, "0"),
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.red,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Flexible(child: Text("|")),
                    Flexible(
                      child: Text(
                        data.undefine.toString().padLeft(2, "0"),
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                // if(data.isSabha.toString() == "2")
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                //   children: [
                //     Flexible(
                //       child: Text(
                //         data.totalYuvak.toString().padLeft(2, "0"),
                //         style: TextStyle(
                //             fontSize: 18,
                //             color: Colors.blue,
                //             fontWeight: FontWeight.bold),
                //       ),
                //     ),
                //     Flexible(child: Text("|")),
                //     Flexible(
                //       child: Text(
                //         (int.parse(data.absent.toString())+int.parse(data.present.toString())).toString().padLeft(2, "0"),
                //         style: TextStyle(
                //             fontSize: 18,
                //             color: Colors.green,
                //             fontWeight: FontWeight.bold),
                //       ),
                //     ),
                //
                //     Flexible(child: Text("|")),
                //     Flexible(
                //       child: Text(
                //         data.undefine.toString().padLeft(2, "0"),
                //         style: TextStyle(
                //             fontSize: 18,
                //             color: Colors.blueGrey,
                //             fontWeight: FontWeight.bold),
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
