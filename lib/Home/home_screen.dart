import 'dart:math';

import 'package:atmiyayuvak/Model/Yuvak.dart';
import 'package:atmiyayuvak/Remark/remark_screen.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Task/task_yuvak_screen.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/drawer_screen.dart';
import 'package:atmiyayuvak/Ui/widgets/textfield_widget.dart';
import 'package:atmiyayuvak/Yuvak/add_yuvak.dart';
import 'package:atmiyayuvak/Yuvak/update_yuvak.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class YuvakHome extends StatefulWidget {
  final String title;
  final String kk_level;
  final String tid;
  final String kkId;
  final String yid;
  final bool isDrawer;

  YuvakHome({
    super.key,
    required this.title,
    required this.kk_level,
    required this.tid,
    required this.kkId,
    required this.yid,
    required this.isDrawer,
  });

  @override
  State<YuvakHome> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<YuvakHome> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Random random = Random(10000);

  String? totalCount = "0";
  String? totalRegular = "0";
  String? totalIrregular = "0";

  Future<void> removeUrlFromCache(String photoUrl) async {
    await CachedNetworkImage.evictFromCache(photoUrl);
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  getData() async {
    await Services.getYuvakByTeam(
            kk_level: widget.kk_level.toString(),
            kk_id: widget.yid.toString(),
            tid: widget.tid.toString())
        .then((value) {
      setState(() {
        totalCount = value.totalCount.toString();
        totalRegular = value.totalRegular.toString();
        totalIrregular = value.totalIrregular.toString();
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
          scaffoldKey: scaffoldKey,
          isDrawer: widget.isDrawer,
          onPressed: () {
            if (widget.isDrawer) {
              print(scaffoldKey.currentState!.isDrawerOpen);
              if (scaffoldKey.currentState!.isDrawerOpen) {
                Navigator.pop(context);
              } else {
                scaffoldKey.currentState!.openDrawer();
              }
            } else {
              Navigator.pop(context);
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
          mini: true,
          onPressed: () {
            Navigator.push(
                context,
                CupertinoPageRoute(
                    builder: (BuildContext context) => AddYuvakScreen(
                          title: "New Yuvak",
                          kkLevel: widget.kk_level.toString(),
                          tid: widget.tid.toString(),
                          kkId: widget.kkId,
                          yid: widget.yid,
                        ))).then((value) => setState(() {}));
          },
          child: Icon(Icons.add)),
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
                  padding: const EdgeInsets.only(
                      left: 8.0, right: 8, top: 15, bottom: 0),
                  child: Card(
                    elevation: Global.elevation,
                    shape: Global.cardBorder,
                    shadowColor: Global.shadowColor,
                    child: TextFieldWidget(
                      isEmail: false,
                      isPassword: false,
                      inputAction: TextInputAction.next,
                      hintText: 'Search by name, number....',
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
                              totalCount.toString().padLeft(2, "0"),
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Flexible(child: Text("|")),
                          Flexible(
                            child: Text(
                              totalRegular
                                  .toString()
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
                              totalIrregular
                                  .toString()
                                  .toString()
                                  .padLeft(2, "0"),
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                FutureBuilder<Yuvak>(
                  future: Services.getYuvakByTeam(
                      kk_level: widget.kk_level.toString(),
                      kk_id: widget.yid.toString(),
                      tid: widget.tid.toString()),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return CupertinoActivityIndicator(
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
                        return GestureDetector(
                          onTap: () async {
                            Navigator.push(
                                context,
                                CupertinoPageRoute(
                                  builder: (context) => YuvakHome(
                                      title:
                                          yuvak.data![index].tname.toString(),
                                      kk_level:
                                          yuvak.data![index].kkLevel.toString(),
                                      tid: yuvak.data![index].tid.toString(),
                                      isDrawer: false,
                                      yid: yuvak.data![index].yid.toString(),
                                      kkId: yuvak.data![index].kkId.toString()),
                                ));
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0, vertical: 0),
                            child: Card(
                              elevation: Global.elevation,
                              shape: Global.cardBorder,
                              shadowColor: Global.shadowColor,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        if (yuvak.data![index].img.toString() ==
                                            "")
                                          Flexible(
                                            fit: FlexFit.tight,
                                            flex: 2,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Container(
                                                  height: 90,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    image:
                                                        const DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: AssetImage(
                                                        Global.noImage,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        if (yuvak.data![index].img.toString() !=
                                            "")
                                          Flexible(
                                            fit: FlexFit.tight,
                                            flex: 2,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Container(
                                                  height: 90,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: NetworkImage(
                                                        Global.imgUrl +
                                                            yuvak.data![index]
                                                                .img
                                                                .toString(),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        Flexible(
                                          fit: FlexFit.tight,
                                          flex: 5,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8.0, vertical: 5),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  child: Text(
                                                    yuvak.data![index].kkLevel
                                                                .toString() ==
                                                            "2"
                                                        ? yuvak
                                                            .data![index].tname
                                                            .toString()
                                                        : "${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}",
                                                    style: yuvak.data![index]
                                                                .kkLevel
                                                                .toString() ==
                                                            "2"
                                                        ? TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.red,
                                                            letterSpacing: 1)
                                                        : TextStyle(
                                                            fontSize: 16,
                                                            color:
                                                                Colors.black),
                                                  ),
                                                ),
                                                Text(
                                                  yuvak.data![index].kkLevel
                                                              .toString() ==
                                                          "2"
                                                      ? "${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}"
                                                      : "${yuvak.data![index].mobile.toString()}",
                                                  style: TextStyle(
                                                      color: Colors.blueGrey,
                                                      fontSize: 14),
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Flexible(
                                                      child: IconButton(
                                                        onPressed: () {
                                                          Navigator.push(
                                                              context,
                                                              CupertinoPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        RemarksScreen(
                                                                  title:
                                                                      "Remarks",
                                                                  yuvak: yuvak
                                                                          .data![
                                                                      index],
                                                                ),
                                                              ));
                                                        },
                                                        padding:
                                                            EdgeInsets.zero,
                                                        splashRadius: 20,
                                                        icon: const Icon(
                                                          Icons.history_edu,
                                                          color:
                                                              Colors.blueGrey,
                                                        ),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: IconButton(
                                                        onPressed: () {
                                                          Navigator.push(
                                                            context,
                                                            CupertinoPageRoute(
                                                              builder: (BuildContext
                                                                      context) =>
                                                                  TaskYuvakScreen(
                                                                    yid: yuvak.data![index].yid.toString(),
                                                                title:
                                                                    "${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}'s Tasks",
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                        padding:
                                                            EdgeInsets.zero,
                                                        splashRadius: 20,
                                                        icon: const Icon(
                                                          Icons.add_task,
                                                          color:
                                                              Colors.deepOrange,
                                                        ),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: IconButton(
                                                        onPressed: () {
                                                          Navigator.push(
                                                              context,
                                                              CupertinoPageRoute(
                                                                  builder: (BuildContext
                                                                          context) =>
                                                                      UpdateYuvakScreen(
                                                                        yuvak: yuvak
                                                                            .data![index],
                                                                        title:
                                                                            "${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}",
                                                                      ))).then(
                                                              (value) =>
                                                                  setState(
                                                                      () {}));
                                                        },
                                                        padding:
                                                            EdgeInsets.zero,
                                                        splashRadius: 20,
                                                        icon: const Icon(
                                                          Icons.edit,
                                                          color: Colors.purple,
                                                        ),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: IconButton(
                                                        onPressed: () async {
                                                          showDialog(
                                                            context: context,
                                                            builder:
                                                                (context) =>
                                                                    AlertDialog(
                                                              shape: Global
                                                                  .cardBorder,
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              actionsAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceEvenly,
                                                              title: Text(
                                                                "Are you sure calling to ${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}?",
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        20),
                                                              ),
                                                              actions: [
                                                                Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                              .all(
                                                                          8.0),
                                                                  child:
                                                                      InkWell(
                                                                    onTap:
                                                                        () async {
                                                                      await callNumber(yuvak
                                                                              .data![
                                                                                  index]
                                                                              .mobile
                                                                              .toString())
                                                                          .whenComplete(() =>
                                                                              Navigator.pop(context));
                                                                    },
                                                                    child: Text(
                                                                      "Yes",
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
                                                                  padding:
                                                                      const EdgeInsets
                                                                              .all(
                                                                          8.0),
                                                                  child:
                                                                      InkWell(
                                                                    onTap: () {
                                                                      Navigator.pop(
                                                                          context);
                                                                    },
                                                                    child: Text(
                                                                      "No",
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                              18,
                                                                          color: Colors
                                                                              .red,
                                                                          fontWeight:
                                                                              FontWeight.bold),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                        splashRadius: 20,
                                                        padding:
                                                            EdgeInsets.zero,
                                                        icon: const Icon(
                                                          Icons.call,
                                                          color: Colors.blue,
                                                        ),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: GestureDetector(
                                                        onTap: () async {
                                                          await launchInBrowser(
                                                              "https://wa.me/+91${yuvak.data![index].mobile}");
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
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        // if (int.parse(yuvak
                                        //         .data![index].totalSubYuvak
                                        //         .toString()) !=
                                        //     0)
                                        //   Flexible(
                                        //     fit: FlexFit.tight,
                                        //     flex: 2,
                                        //     child: Column(
                                        //       mainAxisAlignment:
                                        //           MainAxisAlignment.center,
                                        //       children: [
                                        //         Text(
                                        //           yuvak.data![index].totalSubYuvak
                                        //               .toString()
                                        //               .padLeft(2, "0"),
                                        //           style: TextStyle(
                                        //               fontSize: 18,
                                        //               color: Colors.blue,
                                        //               fontWeight: FontWeight.bold),
                                        //         ),
                                        //         Divider(),
                                        //         Row(
                                        //           mainAxisAlignment:
                                        //               MainAxisAlignment.center,
                                        //           children: [
                                        //             Text(
                                        //               yuvak
                                        //                   .data![index].subIrregular
                                        //                   .toString()
                                        //                   .padLeft(2, "0"),
                                        //               style: TextStyle(
                                        //                   fontSize: 14,
                                        //                   color: Colors.red,
                                        //                   fontWeight:
                                        //                       FontWeight.bold),
                                        //             ),
                                        //             Text(
                                        //               " / ",
                                        //               style: TextStyle(
                                        //                   fontSize: 14,
                                        //                   color: Colors.blueGrey,
                                        //                   fontWeight:
                                        //                       FontWeight.bold),
                                        //             ),
                                        //             Text(
                                        //               yuvak.data![index].subRegular
                                        //                   .toString()
                                        //                   .padLeft(2, "0"),
                                        //               style: TextStyle(
                                        //                   fontSize: 14,
                                        //                   color: Colors.green,
                                        //                   fontWeight:
                                        //                       FontWeight.bold),
                                        //             ),
                                        //           ],
                                        //         ),
                                        //       ],
                                        //     ),
                                        //   ),
                                      ],
                                    ),
                                    if (int.parse(yuvak
                                            .data![index].totalSubYuvak
                                            .toString()) !=
                                        0)
                                      SizedBox(
                                        height: 5,
                                      ),
                                    if (int.parse(yuvak
                                            .data![index].totalSubYuvak
                                            .toString()) !=
                                        0)
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              yuvak.data![index].totalSubYuvak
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
                                              yuvak.data![index].subRegular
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
                                              yuvak.data![index].subIrregular
                                                  .toString()
                                                  .padLeft(2, "0"),
                                              style: TextStyle(
                                                  fontSize: 18,
                                                  color: Colors.red,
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
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
