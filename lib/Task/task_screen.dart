import 'package:atmiyayuvak/Model/KKTask.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/drawer_screen.dart';
import 'package:atmiyayuvak/Ui/widgets/textfield_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class TaskScreen extends StatefulWidget {
  TaskScreen({this.title});

  String? title;

  @override
  _TaskScreenState createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? reason;
  DateTime? date;
  String? sabhaDate;
  String? remark;
  bool? isCom = true;
  var isExpanded = false;
  List<Data> taskData = [];
  List<Data> taskMainData = [];

  @override
  void initState() {
    super.initState();
    date = DateTime.now();

    sabhaDate = DateFormat(Global.dateFormat).format(DateTime.now()).toString();

    isCom = true;
    getData();
  }


  getData() async {
    await Services.getAllTaskByKK(
        context: context,
        tid: Preferences.tid,
        kk_level: Preferences.kkLevel,
        kk_id: Preferences.kkId).then((value) {
      setState(() {
        if(value.data != null){
          taskMainData = value.data!;
        }
      });
    });
  }


  void onSearch(String text) {
    setState(() {
      taskData = [];
    });
    print(text);
    if (text == "") {
      return;
    }


    taskMainData.forEach((e) {
      if (e.subYuvak!.tname.toString().toLowerCase().contains(
          text.toLowerCase().toString())) {
        setState(() {
          taskData.add(e);
        });
      }
      if (e.subYuvak!.name.toString().toLowerCase().contains(
          text.toLowerCase().toString())) {
        setState(() {
          taskData.add(e);
        });
      }
      if (e.taskname.toString().toLowerCase().contains(
          text.toLowerCase().toString())) {
        setState(() {
          taskData.add(e);
        });
      }
      if (e.lastdate.toString().toLowerCase().contains(
          text.toLowerCase().toString())) {
        setState(() {
          taskData.add(e);
        });
      }
    });

    setState(() {
      taskData.toList().toSet();
    });


    print("sssss" + taskData.toString());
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
            if (scaffoldKey.currentState!.isDrawerOpen) {
              Navigator.pop(context);
            } else {
              scaffoldKey.currentState!.openDrawer();
            }
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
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
                      hintText: 'Search by task name,date....',
                      prefixIconData: Icons.search,
                      obscureText: false,
                      onChange: (value) {
                        onSearch(value);
                      },
                    ),
                  ),
                ),
                FutureBuilder<KKTask>(
                  future: Services.getAllTaskByKK(
                      context: context,
                      tid: Preferences.tid,
                      kk_level: Preferences.kkLevel,
                      kk_id: Preferences.kkId),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const CupertinoActivityIndicator(
                        radius: 18,
                      );
                    }
                    KKTask task = snapshot.data!;

                    if (task.error == null) {
                      return Center(
                        child: Lottie.asset(Global.nodata,
                            height: SizeConfig.heightMultiplier! * 50,
                            width: SizeConfig.heightMultiplier! * 50),
                      );
                    }

                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: taskData.length != 0?taskData.length:task.data!.length,
                      itemBuilder: (context, index) {
                        if(taskData.length != 0){
                          return showData(taskData[index]);
                        }
                        return showData(task.data![index]);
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

  Widget showData(Data? data) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        if (data.kkRemarks!.length != 0) {
          showBottomSheet(
              context,
              data.kkRemarks!,
              data.taskname,
              DateFormat(Global.dateFormat)
                  .parse(
                  data.lastdate.toString())
                  .toString()
                  .split(" ")
                  .first
                  .toString());
        } else {
          EasyLoading.showToast("No Any Reamrks.");
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: 8.0, vertical: 0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12.0, vertical: 5),
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      DateFormat(Global.dateFormat)
                          .parse(data!.cdt
                          .toString())
                          .toString()
                          .split(" ")
                          .first
                          .toString(),
                      style: const TextStyle(
                          fontSize: 14,
                          color: Colors.blueGrey),
                    ),
                  ),
                ],
              ),
            ),
            Card(
              elevation: Global.elevation,
              shape: const RoundedRectangleBorder(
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
                         // strokeAlign: StrokeAlign.inside,
                          color: data.isCompleted
                              .toString() == "1" ? Colors.green : Colors.red,
                          style: BorderStyle.solid),
                    )),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                                data.taskname
                                    .toString(),
                                maxLines: null,
                                style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black)),
                          ),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                                "${data.subYuvak!.name.toString()} ${data
                                    .subYuvak!.surname.toString()}"
                                    .toString(),
                                maxLines: null,
                                style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.blueGrey)),
                          ),
                          Flexible(
                            child: Text(
                                "${data.subYuvak!.tname}  "
                                    .toString(),
                                maxLines: null,
                                style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.blueGrey)),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        children: [
                          if (data.isCompleted
                              .toString() ==
                              "0")
                            Flexible(
                              fit: FlexFit.loose,
                              child: IconButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        AlertDialog(
                                          titlePadding: const EdgeInsets
                                              .symmetric(
                                              horizontal: 15,
                                              vertical: 15),
                                          contentPadding:
                                          const EdgeInsets
                                              .symmetric(
                                              horizontal:
                                              20,
                                              vertical:
                                              0),
                                          actionsPadding:
                                          const EdgeInsets
                                              .symmetric(
                                              vertical:
                                              20),
                                          shape:
                                          Global.cardBorder,
                                          alignment:
                                          Alignment.center,
                                          actionsAlignment:
                                          MainAxisAlignment
                                              .spaceEvenly,
                                          title: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment
                                                .center,
                                            children: [
                                              const Text(
                                                "New Remark",
                                                style: TextStyle(
                                                    fontSize: 20),
                                              ),
                                            ],
                                          ),
                                          content: Form(
                                            key: formKey,
                                            child: TextFormField(
                                              onSaved:
                                                  (newValue) {
                                                setState(() {
                                                  remark =
                                                      newValue;
                                                });
                                              },
                                              validator: (value) {
                                                if (value!
                                                    .isEmpty) {
                                                  return Global
                                                      .req;
                                                }
                                                return null;
                                              },
                                              minLines: 3,
                                              maxLines: null,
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
                                                  "Remark....."),
                                            ),
                                          ),
                                          actions: [
                                            Padding(
                                              padding:
                                              const EdgeInsets
                                                  .symmetric(
                                                  horizontal:
                                                  3.0),
                                              child: InkWell(
                                                onTap: () async {
                                                  formKey
                                                      .currentState!
                                                      .save();

                                                  if (formKey
                                                      .currentState!
                                                      .validate()) {
                                                    await Services.addNewRemark(
                                                        context:
                                                        context,
                                                        remark: remark
                                                            .toString(),
                                                        remarkType:
                                                        "3",
                                                        taskid: data
                                                            .taskid
                                                            .toString(),
                                                        yid: data.subYuvak!.yid
                                                            .toString())
                                                        .whenComplete(() =>
                                                        Navigator.pop(
                                                            context));
                                                    // print(remark);
                                                  }
                                                },
                                                child: const Text(
                                                  "Add",
                                                  style: TextStyle(
                                                      fontSize:
                                                      18,
                                                      color: Colors
                                                          .green,
                                                      fontWeight:
                                                      FontWeight
                                                          .bold),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                              const EdgeInsets
                                                  .symmetric(
                                                  horizontal:
                                                  8.0,
                                                  vertical:
                                                  0),
                                              child: InkWell(
                                                onTap: () async {
                                                  Navigator.pop(
                                                      context);
                                                },
                                                child: const Text(
                                                  "Cancel",
                                                  style: TextStyle(
                                                      fontSize:
                                                      16,
                                                      color: Colors
                                                          .red,
                                                      fontWeight:
                                                      FontWeight
                                                          .bold),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                  );
                                },
                                padding: EdgeInsets.zero,
                                splashRadius: 20,
                                icon: const Icon(
                                  Icons.history_edu,
                                  color: Colors.blueGrey,
                                ),
                              ),
                            ),
                          if (data.isCompleted
                              .toString() ==
                              "0")
                            Flexible(
                              fit: FlexFit.loose,
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    sabhaDate = data.lastdate
                                        .toString();
                                    reason = data.taskname
                                        .toString();
                                  });
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        StatefulBuilder(
                                          builder: (context,
                                              ssetState) {
                                            return AlertDialog(
                                              titlePadding: const EdgeInsets
                                                  .symmetric(
                                                  horizontal:
                                                  15,
                                                  vertical:
                                                  15),
                                              contentPadding:
                                              const EdgeInsets
                                                  .symmetric(
                                                  horizontal:
                                                  20,
                                                  vertical:
                                                  0),
                                              actionsPadding:
                                              const EdgeInsets
                                                  .symmetric(
                                                  vertical:
                                                  20),
                                              shape: Global
                                                  .cardBorder,
                                              alignment: Alignment
                                                  .center,
                                              actionsAlignment:
                                              MainAxisAlignment
                                                  .spaceEvenly,
                                              title: Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment
                                                    .center,
                                                children: [
                                                  const Text(
                                                    "Edit Task",
                                                    style: TextStyle(
                                                        fontSize:
                                                        20),
                                                  ),
                                                ],
                                              ),
                                              content: Form(
                                                key: formKey,
                                                child: Column(
                                                  mainAxisSize:
                                                  MainAxisSize
                                                      .min,
                                                  children: [
                                                    TextFormField(
                                                      initialValue:
                                                      reason
                                                          .toString(),
                                                      onSaved:
                                                          (newValue) {
                                                        ssetState(
                                                                () {
                                                              reason =
                                                                  newValue;
                                                            });
                                                      },
                                                      validator:
                                                          (value) {
                                                        if (value!
                                                            .isEmpty) {
                                                          return Global
                                                              .req;
                                                        }
                                                        return null;
                                                      },
                                                      minLines: 2,
                                                      maxLines:
                                                      null,
                                                      cursorColor:
                                                      const Color.fromRGBO(
                                                          25,
                                                          118,
                                                          218,
                                                          1),
                                                      decoration: inputDecoration(
                                                          labelText:
                                                          "Title....."),
                                                    ),
                                                    const SizedBox(
                                                      height: 10,
                                                    ),
                                                    TextFormField(
                                                      onTap:
                                                          () async {
                                                        final DateTime? picked = await showDatePicker(
                                                            context:
                                                            context,
                                                            helpText:
                                                            "Select Last Date ",
                                                            initialDate:
                                                            date!,
                                                            firstDate:
                                                            date!,
                                                            lastDate:
                                                            DateTime(2100));
                                                        if (date !=
                                                            null &&
                                                            picked !=
                                                                null) {
                                                          ssetState(
                                                                () {
                                                              sabhaDate =
                                                                  DateFormat(
                                                                      Global
                                                                          .dateFormat)
                                                                      .format(
                                                                      picked)
                                                                      .toString();
                                                            },
                                                          );
                                                          print(
                                                              sabhaDate);
                                                        }
                                                      },
                                                      controller:
                                                      TextEditingController(
                                                          text:
                                                          sabhaDate),
                                                      onSaved:
                                                          (newValue) {
                                                        ssetState(
                                                                () {
                                                              sabhaDate =
                                                                  newValue;
                                                            });
                                                      },
                                                      validator:
                                                          (value) {
                                                        if (value!
                                                            .isEmpty) {
                                                          return Global
                                                              .req;
                                                        }
                                                        return null;
                                                      },
                                                      readOnly:
                                                      true,
                                                      cursorColor:
                                                      const Color.fromRGBO(
                                                          25,
                                                          118,
                                                          218,
                                                          1),
                                                      decoration: inputDecoration(
                                                          labelText:
                                                          "Select Last Date"),
                                                    ),
                                                    const SizedBox(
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
                                                                  .circular(3)),
                                                          value:
                                                          isCom,
                                                          onChanged:
                                                              (value) {
                                                            ssetState(
                                                                    () {
                                                                  isCom =
                                                                  !isCom!;
                                                                });
                                                          },
                                                        ),
                                                        const Text(
                                                            "Task Completed ?"),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                              actions: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal:
                                                      8.0,
                                                      vertical:
                                                      0),
                                                  child: InkWell(
                                                    onTap:
                                                        () async {
                                                      formKey
                                                          .currentState!
                                                          .save();

                                                      if (formKey
                                                          .currentState!
                                                          .validate()) {
                                                        await Services
                                                            .updateTaskByYuvak(
                                                          context:
                                                          context,
                                                          taskid: data
                                                              .taskid
                                                              .toString(),
                                                          title: reason
                                                              .toString(),
                                                          lastDate:
                                                          sabhaDate.toString(),
                                                          isComp: isCom ==
                                                              true
                                                              ? "1"
                                                              : "0",
                                                        ).whenComplete(() =>
                                                            Navigator.pop(
                                                                context));
                                                        print(
                                                            reason);
                                                        print(
                                                            sabhaDate);
                                                      }
                                                    },
                                                    child:
                                                    const Text(
                                                      "Edit",
                                                      style: TextStyle(
                                                          fontSize:
                                                          18,
                                                          color: Colors
                                                              .green,
                                                          fontWeight:
                                                          FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal:
                                                      8.0,
                                                      vertical:
                                                      0),
                                                  child: InkWell(
                                                    onTap:
                                                        () async {
                                                      ssetState(
                                                              () {
                                                            sabhaDate =
                                                            "";

                                                            isCom =
                                                            true;
                                                          });
                                                      Navigator.pop(
                                                          context);
                                                    },
                                                    child:
                                                    const Text(
                                                      "Cancel",
                                                      style: TextStyle(
                                                          fontSize:
                                                          16,
                                                          color: Colors
                                                              .red,
                                                          fontWeight:
                                                          FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                  ).whenComplete(
                                          () => setState(() {}));
                                },
                                padding: EdgeInsets.zero,
                                splashRadius: 20,
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.purple,
                                ),
                              ),
                            ),
                          Flexible(
                            flex: 4,
                            fit: FlexFit.tight,
                            child: Text(
                              DateFormat(Global.viewDateFormat)
                                  .format(DateTime.parse(data.lastdate
                                  .toString()))
                                  .toString()
                                  .split(" ")
                                  .first
                                  .toString(),
                              style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.blueGrey),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showBottomSheet(BuildContext context, List<KkRemarks> taskRemark,
      String? title, String? lastDate) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            color: const Color.fromRGBO(0, 0, 0, 0.001),
            child: GestureDetector(
              onTap: () {},
              child: DraggableScrollableSheet(
                initialChildSize: 0.4,
                minChildSize: 0.2,
                maxChildSize: 0.75,
                builder: (_, controller) {
                  return Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25.0),
                        topRight: Radius.circular(25.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.remove,
                          color: Colors.grey[600],
                        ),
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          child: Row(
                            children: [
                              const Text(
                                "Task: ",
                                style: TextStyle(fontSize: 16),
                              ),
                              Text(
                                title.toString(),
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          child: Row(
                            children: [
                              const Text(
                                "Last Date: ",
                                style: TextStyle(fontSize: 16),
                              ),
                              Text(
                                  DateFormat(Global.viewDateFormat)
                                      .format(DateTime.parse(lastDate
                                      .toString())).toString(),
                                style: const TextStyle(
                                    fontSize: 16, color: Colors.deepOrange),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            controller: controller,
                            itemCount: taskRemark.length,
                            itemBuilder: (_, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                child: Card(
                                  elevation: Global.elevation,
                                  shape: Global.cardBorder,
                                  shadowColor: Global.shadowColor,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    child: Text("${index + 1}) " +
                                        taskRemark[index].remark.toString()),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
