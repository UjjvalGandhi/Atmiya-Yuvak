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
import 'package:flutter_easyloading/flutter_easyloading.dart';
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

  List<Data> yuvakData = [];
  List<Data> yuvakMainData = [];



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
        yuvakMainData = value.data!;
        totalCount = value.totalCount.toString();
        totalRegular = value.totalRegular.toString();
        totalIrregular = value.totalIrregular.toString();
      });
    });
  }


  void onSearch(String text){

    setState((){
      yuvakData = [];
    });
    print(text);
    if(text == ""){
      return;
    }


    yuvakMainData.forEach((e) {
      if(e.tname.toString().toLowerCase().contains(text.toLowerCase().toString())){
       setState(() {
         yuvakData.add(e);
       });

      }
      if(e.name.toString().toLowerCase().contains(text.toLowerCase().toString())){
        setState(() {
          yuvakData.add(e);
        });

      }
      if(e.surname.toString().toLowerCase().contains(text.toLowerCase().toString())){
        setState(() {
          yuvakData.add(e);
        });

      }
      if(e.mobile.toString().toLowerCase().contains(text.toLowerCase().toString())){
        setState(() {
          yuvakData.add(e);
        });

      }
    });

    setState(() {
      yuvakData.toList().toSet();
    });


    print("sssss"+yuvakData.toString());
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
            FocusManager.instance.primaryFocus?.unfocus();

            Navigator.push(
                context,
                CupertinoPageRoute(
                    builder: (BuildContext context) => AddYuvakScreen(
                          title: "New Yuvak",
                          kkLevel: widget.kk_level.toString(),
                          tid: widget.tid.toString(),
                          kkId: widget.kkId,
                          yid: widget.yid,
                        ))).then((value) async {
                          if(Preferences.kkLevel == "1"){
                            await Services.getTeamsOption();
                          }

              setState(() {});
            } );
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
                      onChange: (value) {
                        onSearch(value.toString());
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
padding:EdgeInsets.only(bottom: 70),
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: yuvakData.length != 0 ?yuvakData.length :yuvak.data!.length,
                      itemBuilder: (context, index) {

                        if(yuvakData.length != 0){
                          return showData(yuvakData[index]);
                        }
                        return showData(yuvak.data![index]);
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

  Widget showData(Data? yuvak){
    return GestureDetector(
      onLongPress: (){
        FocusManager.instance.primaryFocus?.unfocus();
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
                  "Do you want ${yuvak.name.toString()} ${yuvak.surname.toString()} to login??",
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
                            Navigator.pop(context);
                           await Services.updateLogin( yid: yuvak.yid.toString(),status: "1").then((value){
                             if(value == true){
                               EasyLoading.showSuccess("${yuvak.name.toString()} ${yuvak.surname.toString()}'s account is now activate.");
                             }
                           });
                      },
                      child: Text(
                        "Activate",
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
                      onTap: () async{
                        Navigator.pop(context);
                        await Services.updateLogin( yid: yuvak.yid.toString(),status: "0").then((value){
                          if(value == true){
                            EasyLoading.showSuccess("${yuvak.name.toString()} ${yuvak.surname.toString()}'s account is now deactivate.");
                          }
                        });
                      },
                      child: Text(
                        "Deactivate",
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
      onTap: () async {
        FocusManager.instance.primaryFocus?.unfocus();
        Navigator.push(
            context,
            CupertinoPageRoute(
              builder: (context) => YuvakHome(
                  title:
                  yuvak.tname.toString(),
                  kk_level:
                  yuvak.kkLevel.toString(),
                  tid: yuvak.tid.toString(),
                  isDrawer: false,
                  yid: yuvak.yid.toString(),
                  kkId: yuvak.kkId.toString()),
            ));
      },
      child: Stack(
        children: [
          Padding(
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
                        if (yuvak!.img.toString() ==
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
                        if (yuvak.img.toString() !=
                            "")
                          Flexible(
                            fit: FlexFit.tight,
                            flex: 2,
                            child: GestureDetector(
                              onTap: (){
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      contentPadding: EdgeInsets.all(5),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                                      content: Image.network(
                                        Global.imgUrl +
                                            yuvak
                                                .img
                                                .toString(),

                                        fit: BoxFit.cover,
                                      ),
                                    );
                                  },
                                );
                              },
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
                                              yuvak
                                                  .img
                                                  .toString(),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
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
                                    yuvak.kkLevel
                                        .toString() ==
                                        "2"
                                        ? yuvak.tname
                                        .toString()
                                        : "${yuvak.name.toString()} ${yuvak.surname.toString()}",
                                    style: yuvak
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
                                  yuvak.kkLevel
                                      .toString() ==
                                      "2"
                                      ? "${yuvak.name.toString()} ${yuvak.surname.toString()}"
                                      : "${yuvak.mobile.toString()}",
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
                                          FocusManager.instance.primaryFocus?.unfocus();
                                          Navigator.push(
                                              context,
                                              CupertinoPageRoute(
                                                builder:
                                                    (context) =>
                                                    RemarksScreen(
                                                      title:
                                                      "Remarks",
                                                      yuvak: yuvak,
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
                                          FocusManager.instance.primaryFocus?.unfocus();
                                          Navigator.push(
                                            context,
                                            CupertinoPageRoute(
                                              builder: (BuildContext
                                              context) =>
                                                  TaskYuvakScreen(
                                                    yid: yuvak.yid.toString(),
                                                    title:
                                                    "${yuvak.name.toString()} ${yuvak.surname.toString()}'s Tasks",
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
                                          FocusManager.instance.primaryFocus?.unfocus();
                                          Navigator.push(
                                              context,
                                              CupertinoPageRoute(
                                                  builder: (BuildContext
                                                  context) =>
                                                      UpdateYuvakScreen(
                                                        yuvak: yuvak
                                                            ,
                                                        title:
                                                        "${yuvak.name.toString()} ${yuvak.surname.toString()}",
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
                                                    "Are you sure calling to ${yuvak.name.toString()} ${yuvak.surname.toString()}?",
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
                                              "https://wa.me/+91${yuvak.mobile}");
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
                        //         .data[index].totalSubYuvak
                        //         .toString()) =
                        //     0)
                        //   Flexible(
                        //     fit: FlexFit.tight,
                        //     flex: 2,
                        //     child: Column(
                        //       mainAxisAlignment:
                        //           MainAxisAlignment.center,
                        //       children: [
                        //         Text(
                        //           yuvak.totalSubYuvak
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
                        //                   .data[index].subIrregular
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
                        //               yuvak.subRegular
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
                    if (int.parse(yuvak.totalSubYuvak
                        .toString()) !=
                        0)
                      SizedBox(
                        height: 5,
                      ),
                    if (int.parse(yuvak.totalSubYuvak
                        .toString()) !=
                        0)
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceAround,
                        children: [
                          Flexible(
                            child: Text(
                              yuvak.totalSubYuvak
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
                              yuvak.subRegular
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
                              yuvak.subIrregular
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
          Positioned(top: 8,right: 15,child: Icon(Icons.circle,size: 14,color: yuvak.sabhaSta.toString() == "1"?Colors.green:Colors.red,)),
        ],
      ),
    );
  }
}
