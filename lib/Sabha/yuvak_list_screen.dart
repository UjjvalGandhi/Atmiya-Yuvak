import 'package:atmiyayuvak/Model/Yuvak.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/textfield_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lottie/lottie.dart';

class YuvakListScreen extends StatefulWidget {
  const YuvakListScreen({super.key,
    required this.title,
    required this.sid,
    required this.yid,
    required this.kk_level,
    required this.tid});

  final String title;
  final String sid;
  final String kk_level;
  final String yid;
  final String tid;

  @override
  State<YuvakListScreen> createState() => _YuvakListScreenState();
}

class _YuvakListScreenState extends State<YuvakListScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? remark;
  String? totalAtt = "0";
  String? P = "0";
  String? Ab = "0";
  String? Un = "0";

  @override
  void initState() {
    getData();
    super.initState();
  }

  getData() async {
    await Services.getAttYuvak(
        kk_level: widget.kk_level.toString(),
        kk_id: widget.yid.toString(),
        sid: widget.sid.toString(),
        tid: widget.tid.toString())
        .then((value) {
      setState(() {
        totalAtt = value.totalAtt.toString();
        P = value.p.toString();
        Ab = value.ab.toString();
        Un = value.un.toString();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          context: context,
          title: widget.title,
          isDrawer: false,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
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
                    hintText: 'Search by name,number....',
                    prefixIconData: Icons.search,
                    obscureText: false,
                    onSaved: (value) {
                      //email = value;
                    },
                  ),
                ),
              ),
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      width: 2,
                      color: Colors.blueGrey.withOpacity(0.3),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Flexible(
                          child: Text(
                            totalAtt.toString().padLeft(2, "0"),
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.blue,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Flexible(child: Text("|")),
                        Flexible(
                          child: Text(
                            P.toString().padLeft(2, "0"),
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.green,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Flexible(child: Text("|")),
                        Flexible(
                          child: Text(
                            Ab

                                .toString()
                                .padLeft(2, "0"),
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.red,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Flexible(child: Text("|")),
                        Flexible(
                          child: Text(
                            Un
                                .toString().toString()
                                .padLeft(2, "0"),
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.blueGrey,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              FutureBuilder<Yuvak>(
                future: Services.getAttYuvak(
                    kk_level: widget.kk_level.toString(),
                    kk_id: widget.yid.toString(),
                    sid: widget.sid.toString(),
                    tid: widget.tid.toString()),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const CupertinoActivityIndicator(
                      radius: 18,
                    );
                  }
                  Yuvak yuvak = snapshot.data!;

                  if (yuvak.error == null) {
                    return Center(
                      child: Lottie.asset(Global.nodata,
                          height: SizeConfig.heightMultiplier! * 50,
                          width: SizeConfig.heightMultiplier! * 50),
                    );
                  }
                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: yuvak.data!.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 0),
                        child: GestureDetector(
                          onTap: () async {
                            showDialog(
                              context: context,
                              builder: (context) =>
                                  AlertDialog(
                                    shape: Global.cardBorder,
                                    alignment: Alignment.center,
                                    actionsAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                    title: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "${yuvak.data![index].name} ${yuvak
                                              .data![index].surname}",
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
                                        cursorColor: const Color.fromRGBO(
                                            25, 118, 218, 1),
                                        decoration: inputDecoration(
                                            labelText: "Remark....."),
                                      ),
                                    ),
                                    actions: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: InkWell(
                                          onTap: () async {
                                            await Services.updateAtt(
                                                context: context,
                                                yid: yuvak.data![index].yid
                                                    .toString(),
                                                sid: widget.sid.toString(),
                                                status: "1")
                                                .whenComplete(() =>
                                                Navigator.pop(context))
                                                .whenComplete(
                                                    () => setState(() {}));
                                          },
                                          child: const Text(
                                            "Yes",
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
                                            formKey.currentState!.save();

                                            if (formKey.currentState!
                                                .validate()) {
                                              await Services.updateAtt(
                                                  context: context,
                                                  yid: yuvak.data![index].yid
                                                      .toString(),
                                                  sid: widget.sid.toString(),
                                                  status: "2");
                                              await Services.addNewRemark(
                                                  context: context,
                                                  yid: yuvak
                                                      .data![index].yid
                                                      .toString(),
                                                  remark: remark.toString(),
                                                  sid:
                                                  widget.sid.toString(),
                                                  remarkType: "2")
                                                  .whenComplete(() =>
                                                  Navigator.pop(context))
                                                  .whenComplete(
                                                      () => setState(() {}));
                                            }
                                          },
                                          child: const Text(
                                            "No",
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.red,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: InkWell(
                                          onTap: () async {
                                            await Services.updateAtt(
                                                context: context,
                                                yid: yuvak.data![index].yid
                                                    .toString(),
                                                sid: widget.sid.toString(),
                                                status: "0")
                                                .whenComplete(() =>
                                                Navigator.pop(context))
                                                .whenComplete(
                                                    () => setState(() {}));
                                          },
                                          child: const Text(
                                            "Clear",
                                            style: TextStyle(
                                                fontSize: 18,
                                                color: Colors.blue,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                            );
                            // if (yuvak.data![index].status.toString() != "0") {
                            //   if (yuvak.data![index].total.toString() != "0") {
                            //
                            //   } else {
                            //     EasyLoading.showToast("No Any Yuvak Found.",
                            //         duration: Duration(milliseconds: 200));
                            //   }
                            // } else {
                            //
                            // }
                          },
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
                                    crossAxisAlignment: CrossAxisAlignment
                                        .center,
                                    children: [
                                      if (yuvak.data![index].status
                                          .toString() ==
                                          "2")
                                        Flexible(
                                          fit: FlexFit.tight,
                                          flex: 1,
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: [
                                              const Icon(
                                                Icons
                                                    .cancel_presentation_outlined,
                                                size: 22,
                                                color: Colors.red,
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (yuvak.data![index].status
                                          .toString() ==
                                          "1")
                                        Flexible(
                                          fit: FlexFit.tight,
                                          flex: 1,
                                          child: Center(
                                            child: Checkbox(
                                              value: true,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(3)),
                                              onChanged: (v) {},
                                            ),
                                          ),
                                        ),
                                      if (yuvak.data![index].status
                                          .toString() ==
                                          "0")
                                        Flexible(
                                          fit: FlexFit.tight,
                                          flex: 1,
                                          child: Center(
                                            child: Checkbox(
                                              value: false,
                                              activeColor: Colors.green,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(3)),
                                              onChanged: (v) async {},
                                            ),
                                          ),
                                        ),
                                      Flexible(
                                        fit: FlexFit.tight,
                                        flex: 6,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0, vertical: 0),
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.start,
                                                children: [
                                                  Flexible(
                                                    fit: FlexFit.tight,
                                                    flex: 6,
                                                    child: Container(
                                                      child: Text(
                                                        "${yuvak.data![index]
                                                            .name} ${yuvak
                                                            .data![index]
                                                            .surname}",
                                                        style: const TextStyle(
                                                            fontSize: 16),
                                                      ),
                                                    ),
                                                  ),
                                                  IconButton(
                                                    onPressed: () async {
                                                      showDialog(
                                                        context: context,
                                                        builder: (context) =>
                                                            AlertDialog(
                                                              shape:
                                                              Global.cardBorder,
                                                              alignment:
                                                              Alignment.center,
                                                              actionsAlignment:
                                                              MainAxisAlignment
                                                                  .spaceEvenly,
                                                              title: Text(
                                                                "Are you sure calling to ${yuvak
                                                                    .data![index]
                                                                    .name
                                                                    .toString()} ${yuvak
                                                                    .data![index]
                                                                    .surname
                                                                    .toString()}?",
                                                                style:
                                                                const TextStyle(
                                                                    fontSize: 20),
                                                              ),
                                                              actions: [
                                                                Padding(
                                                                  padding:
                                                                  const EdgeInsets
                                                                      .all(8.0),
                                                                  child: InkWell(
                                                                    onTap: () async {
                                                                      await callNumber(
                                                                          yuvak
                                                                              .data![
                                                                          index]
                                                                              .mobile
                                                                              .toString())
                                                                          .whenComplete(() =>
                                                                          Navigator
                                                                              .pop(
                                                                              context));
                                                                    },
                                                                    child: const Text(
                                                                      "Yes",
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
                                                                      .all(8.0),
                                                                  child: InkWell(
                                                                    onTap: () {
                                                                      Navigator
                                                                          .pop(
                                                                          context);
                                                                    },
                                                                    child: const Text(
                                                                      "No",
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                          18,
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
                                                    icon: const Icon(
                                                      Icons.call,
                                                      color: Colors.blueAccent,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () async {
                                                      await launchInBrowser(
                                                          "https://wa.me/+91${yuvak
                                                              .data![index]
                                                              .mobile}");
                                                    },
                                                    child: Container(
                                                      width: 50,
                                                      height: 25,
                                                      child: Center(
                                                        child: Image.asset(
                                                            Global.wp),
                                                      ),
                                                    ),
                                                  ),
                                                  if(yuvak.data![index].total.toString() != "0")
                                                  IconButton(
                                                    onPressed: () async {
                                                      Navigator.push(
                                                                  context,
                                                                  CupertinoPageRoute(
                                                                    builder: (context) =>
                                                                        YuvakListScreen(
                                                                            title:
                                                                            "${yuvak.data![index]
                                                                                .name} ${yuvak.data![index]
                                                                                .surname}",
                                                                            sid: widget.sid.toString(),
                                                                            yid:
                                                                            yuvak.data![index].yid.toString(),
                                                                            kk_level: yuvak.data![index]
                                                                                .kkLevel
                                                                                .toString(),
                                                                            tid: yuvak.data![index].tid
                                                                                .toString()),
                                                                  ));
                                                    },
                                                    padding: EdgeInsets.zero,
                                                    icon: const Icon(
                                                      Icons.people_alt_outlined,
                                                      color: Colors.blueGrey,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (yuvak.data![index].status
                                                  .toString() ==
                                                  "2")
                                                const Divider(),
                                              if (yuvak.data![index].status
                                                  .toString() ==
                                                  "2")
                                                Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                                  children: [
                                                    Flexible(
                                                      fit: FlexFit.tight,
                                                      flex: 6,
                                                      child: Container(
                                                        child: Text(
                                                          yuvak
                                                              .data![index]
                                                              .remark
                                                              .toString(),
                                                          style: TextStyle(
                                                              fontSize: 16),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),


                                    ],
                                  ),
                                  if(  yuvak.data![index].total
                                      .toString() != "0")
                                    SizedBox(height: 10,),
                                  if(  yuvak.data![index].total
                                      .toString() != "0")
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          yuvak.data![index].total
                                              .toString()
                                              .padLeft(2, "0"),
                                          style: TextStyle(
                                              fontSize: 18,
                                              color: Colors.blue,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Flexible(child: Text("|")),
                                      Flexible(
                                        child: Text(
                                          yuvak.data![index].p
                                              .toString()
                                              .padLeft(2, "0"),
                                          style: TextStyle(
                                              fontSize: 18,
                                              color: Colors.green,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Flexible(child: Text("|")),
                                      Flexible(
                                        child: Text(
                                          yuvak.data![index].ab
                                              .toString()
                                              .padLeft(2, "0"),
                                          style: TextStyle(
                                              fontSize: 18,
                                              color: Colors.red,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Flexible(child: Text("|")),
                                      Flexible(
                                        child: Text(
                                          yuvak.data![index].un
                                              .toString()
                                              .padLeft(2, "0"),
                                          style: TextStyle(
                                              fontSize: 18,
                                              color: Colors.blueGrey,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },),
            ],
          ),
        ),
      ),
    );
  }
}
