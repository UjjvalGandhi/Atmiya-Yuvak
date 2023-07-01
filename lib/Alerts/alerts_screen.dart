import 'dart:math';

import 'package:atmiyayuvak/Model/Alerts.dart';
import 'package:atmiyayuvak/Model/BirthDay.dart';
import 'package:atmiyayuvak/Model/Yuvak.dart';
import 'package:atmiyayuvak/Remark/remark_screen.dart';
import 'package:atmiyayuvak/Services/services.dart';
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
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class AlertsHome extends StatefulWidget {
  final String title;
  final String kk_level;
  final String tid;
  final String kkId;
  final String yid;
  final bool isDrawer;

  AlertsHome({
    super.key,
    required this.title,
    required this.kk_level,
    required this.tid,
    required this.kkId,
    required this.yid,
    required this.isDrawer,
  });

  @override
  State<AlertsHome> createState() => _AlertsHomeState();
}

class _AlertsHomeState extends State<AlertsHome> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Random random = Random(10000);

  Future<void> removeUrlFromCache(String photoUrl) async {
    await CachedNetworkImage.evictFromCache(photoUrl);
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
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Today's Sampark",
                        style: TextStyle(
                            fontSize: 18,
                            letterSpacing: 1,
                            color: Colors.red),
                      ),
                    ],
                  ),
                ),
                FutureBuilder<Alerts>(
                  future: Services.getAltersByKK(
                      context: context, kk_id: widget.kkId.toString()),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(
                        child: CupertinoActivityIndicator(
                          radius: 18,
                        ),
                      );
                    }

                    Alerts yuvak = snapshot.data!;

                    if (yuvak.error == null) {
                      return Center(
                        child: Lottie.asset(Global.nodata,
                            height: SizeConfig.heightMultiplier! * 50,
                            width: SizeConfig.heightMultiplier! * 50),
                      );
                    }
                    return Column(
                      children: [

                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: yuvak.data!.length,
                          itemBuilder: (context, index) {

                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 0),
                              child: Card(
                                elevation: Global.elevation,
                                shape: Global.cardBorder,
                                shadowColor: Global.shadowColor,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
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
                                                      BorderRadius.circular(15),
                                                  image: const DecorationImage(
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
                                                      BorderRadius.circular(15),
                                                  image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: NetworkImage(
                                                      Global.imgUrl +
                                                          yuvak.data![index].img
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
                                                  "${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}",
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    color: Colors.blue,

                                                  ),
                                                ),
                                              ),
                                              Text(
                                                "${yuvak.data![index].tname.toString()} | ${yuvak.data![index].kk!.name.toString()} ${yuvak.data![index].kk!.surname.toString()}",
                                                style: TextStyle(
                                                    color: Colors.blueGrey,
                                                    fontSize: 14),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  // Flexible(
                                                  //   child: IconButton(
                                                  //     onPressed: () {
                                                  //
                                                  //      // Navigator.push(context, CupertinoPageRoute(builder: (context) => RemarksScreen(title: "Remarks",yuvak: yuvak.data![index],),));
                                                  //     },
                                                  //     padding: EdgeInsets.zero,
                                                  //     splashRadius: 20,
                                                  //     icon: const Icon(
                                                  //       Icons.history_edu,
                                                  //       color: Colors.blueGrey,
                                                  //     ),
                                                  //   ),
                                                  // ),

                                                  Flexible(
                                                    child: IconButton(
                                                      onPressed: () async {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) =>
                                                              AlertDialog(
                                                            shape: Global
                                                                .cardBorder,
                                                            alignment: Alignment
                                                                .center,
                                                            actionsAlignment:
                                                                MainAxisAlignment
                                                                    .spaceEvenly,
                                                            title: Text(
                                                              "Are you sure calling to ${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}?",
                                                              style: TextStyle(
                                                                  fontSize: 20),
                                                            ),
                                                            actions: [
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .all(
                                                                        8.0),
                                                                child: InkWell(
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
                                                                child: InkWell(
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
                                                      padding: EdgeInsets.zero,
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
                                      // Flexible(
                                      //   child: Column(
                                      //     mainAxisAlignment:
                                      //     MainAxisAlignment.center,
                                      //     children: [
                                      //       Text(
                                      //         "22",
                                      //         style: TextStyle(
                                      //             fontSize: 18,
                                      //             color: Colors.green,
                                      //             fontWeight: FontWeight.bold),
                                      //       ),
                                      //       Divider(),
                                      //       Text(
                                      //         "02",
                                      //         style: TextStyle(
                                      //             fontSize: 18,
                                      //             color: Colors.red,
                                      //             fontWeight: FontWeight.bold),
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        if(yuvak.alters != null && yuvak.alters != [] && yuvak.alters.toString() != "[]" && yuvak.alters.toString() != "null")
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Till today's Birthdays",
                                style: TextStyle(
                                    fontSize: 18,
                                    letterSpacing: 1,
                                    color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: yuvak.alters!.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 0),
                              child: Card(
                                elevation: DateFormat("dd-MM").format(DateTime(0000,DateTime.now().month, DateTime.now().day )).toString() ==
                                    DateFormat("dd-MM").format(DateTime.parse(yuvak.alters![index].dob.toString())).toString()
                                    ? 0
                                    : Global.elevation,
                                shape: Global.cardBorder,
                                shadowColor: Global.shadowColor,
                                color: DateFormat("dd-MM").format(DateTime(0000,DateTime.now().month, DateTime.now().day )).toString() ==
                            DateFormat("dd-MM").format(DateTime.parse(yuvak.alters![index].dob.toString())).toString()
                                    ? Colors.blue.withOpacity(0.1)
                                    : Colors.white,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      if (yuvak.alters![index].img.toString() ==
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
                                                      BorderRadius.circular(15),
                                                  image: const DecorationImage(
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
                                      if (yuvak.alters![index].img.toString() !=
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
                                                      BorderRadius.circular(15),
                                                  image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: NetworkImage(
                                                      Global.imgUrl +
                                                          yuvak.alters![index]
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
                                                  "${yuvak.alters![index].name.toString()} ${yuvak.alters![index].surname.toString()}",
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.black,
                                                      letterSpacing: 1),
                                                ),
                                              ),
                                              Text(
                                                "${DateFormat(Global.viewDateFormat).format(DateTime.parse(yuvak.alters![index].dob.toString()))} | ${yuvak.alters![index].tname.toString()}",
                                                style: TextStyle(
                                                    color: Colors.blueGrey,
                                                    fontSize: 14),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  if(yuvak.alters![index].isForward.toString() =="0" && (DateTime.parse(yuvak.alters![index].dob.toString()).day == DateTime.now().day && DateTime.parse(yuvak.alters![index].dob.toString()).month == DateTime.now().month))
                                                  Flexible(
                                                    child: GestureDetector(
                                                      onTap: () async {
                                                        EasyLoading.show();
                                                        await Services.sendBdayNotificationToKK(context: context,yid: yuvak.alters![index].yid.toString(),new_kk_id: Preferences.kkId,nid: yuvak.alters![index].nid.toString()).then((value) => setState((){}));
                                                        EasyLoading.dismiss();
                                                        },
                                                      child: Container(
                                                        width: 50,
                                                        height: 25,
                                                        child: Center(
                                                            child: Icon(Icons.arrow_upward,color: Colors.redAccent,)
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                                  Flexible(
                                                    child: IconButton(
                                                      onPressed: () async {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) =>
                                                              AlertDialog(
                                                            shape: Global
                                                                .cardBorder,
                                                            alignment: Alignment
                                                                .center,
                                                            actionsAlignment:
                                                                MainAxisAlignment
                                                                    .spaceEvenly,
                                                            title: Text(
                                                              "Are you sure calling to ${yuvak.alters![index].name.toString()} ${yuvak.alters![index].surname.toString()}?",
                                                              style: TextStyle(
                                                                  fontSize: 20),
                                                            ),
                                                            actions: [
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .all(
                                                                        8.0),
                                                                child: InkWell(
                                                                  onTap:
                                                                      () async {
                                                                    await callNumber(yuvak
                                                                            .alters![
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
                                                                child: InkWell(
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
                                                      padding: EdgeInsets.zero,
                                                      icon: const Icon(
                                                        Icons.call,
                                                        color: Colors.blue,
                                                      ),
                                                    ),
                                                  ),
                                                  Flexible(
                                                    child: GestureDetector(
                                                      onTap: () async {
                                                        EasyLoading.show();
                                                        await Services.getDefaultMsg().then((value)async{
                                                          EasyLoading.dismiss();
print(value.data);
                                                          if(value.data.toString() == "null"){
                                                            await launchInBrowser(
                                                                "https://wa.me/+91${yuvak.alters![index].mobile}");
                                                          }else{
                                                            String temp = (value.data!.first.message).toString().replaceAll('name',yuvak.alters![index].name.toString() );
                                                            await launchInBrowser(
                                                                "https://wa.me/+91${yuvak.alters![index].mobile}?text=${temp}");
                                                          }

                                                        });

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
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                      ],
                    );
                  },
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Upcoming Birthdays",
                        style: TextStyle(
                            fontSize: 18,
                            letterSpacing: 1,
                            color: Colors.red),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier! * 15,
                  child: FutureBuilder<BirthDay>(
                    future: Services.getUpcomingBday(
                        context: context,
                        kk_id: widget.kkId.toString(),
                        kk_level: widget.kk_level.toString(),
                        tid: widget.tid.toString()),
                    builder: (context, shot) {
                      if (!shot.hasData) {
                        return Center(
                          child: CupertinoActivityIndicator(
                            radius: 18,
                          ),
                        );
                      }
                      BirthDay birth = shot.data!;

                      if (birth.error == null) {
                        return Center(
                          child: Lottie.asset(Global.nodata,
                              height: SizeConfig.heightMultiplier! * 50,
                              width: SizeConfig.heightMultiplier! * 50),
                        );
                      }


                      return ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: birth.data!.length,
                        itemBuilder: (context, index) {
                          //print(DateFormat(Global.viewDateFormat).format(DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day + 1)).toString());
                          return SizedBox(
                            width: SizeConfig.widthMultiplier! * 90,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 0),
                              child: Card(
                      elevation: DateFormat(Global.viewDateFormat).format(DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day + 1)).toString() ==
                      birth.data![index].newDob.toString()
                      ? 0
                          : Global.elevation,
                      shape: Global.cardBorder,
                      shadowColor: Global.shadowColor,
                      color:DateFormat(Global.viewDateFormat).format(DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day + 1)).toString() ==
                          birth.data![index].newDob.toString()
                      ? Colors.lightGreenAccent.withOpacity(0.1)
                          : Colors.white,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      if (birth.data![index].img.toString() ==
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
                                                      BorderRadius.circular(15),
                                                  image: const DecorationImage(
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
                                      if (birth.data![index].img.toString() !=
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
                                                      BorderRadius.circular(15),
                                                  image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: NetworkImage(
                                                      Global.imgUrl +
                                                          birth.data![index].img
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
                                                  "${birth.data![index].name.toString()} ${birth.data![index].surname.toString()}",
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.black,
                                                      letterSpacing: 1),
                                                ),
                                              ),
                                              Text(
                                                "${birth.data![index].newDob.toString()} | ${birth.data![index].tname.toString()}",
                                                style: TextStyle(
                                                    color: Colors.blueGrey,
                                                    fontSize: 14),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  // Flexible(
                                                  //   child: IconButton(
                                                  //     onPressed: () {
                                                  //
                                                  //   //    Navigator.push(context, CupertinoPageRoute(builder: (context) => RemarksScreen(title: "Remarks",birth: birth.alters![index],),));
                                                  //     },
                                                  //     padding: EdgeInsets.zero,
                                                  //     splashRadius: 20,
                                                  //     icon: const Icon(
                                                  //       Icons.history_edu,
                                                  //       color: Colors.blueGrey,
                                                  //     ),
                                                  //   ),
                                                  // ),

                                                  Flexible(
                                                    child: IconButton(
                                                      onPressed: () async {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) =>
                                                              AlertDialog(
                                                            shape: Global
                                                                .cardBorder,
                                                            alignment: Alignment
                                                                .center,
                                                            actionsAlignment:
                                                                MainAxisAlignment
                                                                    .spaceEvenly,
                                                            title: Text(
                                                              "Are you sure calling to ${birth.data![index].name.toString()} ${birth.data![index].surname.toString()}?",
                                                              style: TextStyle(
                                                                  fontSize: 20),
                                                            ),
                                                            actions: [
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .all(
                                                                        8.0),
                                                                child: InkWell(
                                                                  onTap:
                                                                      () async {
                                                                    await callNumber(birth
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
                                                                child: InkWell(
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
                                                      padding: EdgeInsets.zero,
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
                                                            "https://wa.me/+91${birth.data![index].mobile}");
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
                ),

                SizedBox(height: SizeConfig.heightMultiplier! * 3,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
