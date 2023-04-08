import 'dart:math';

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
import 'package:lottie/lottie.dart';

class ChnageTeamScreen extends StatefulWidget {
  final String title;
  final String yid;

  ChnageTeamScreen({
    super.key,
    required this.title,
    required this.yid,
  });

  @override
  State<ChnageTeamScreen> createState() => _ChnageTeamScreenState();
}

class _ChnageTeamScreenState extends State<ChnageTeamScreen> {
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
          isDrawer: false,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Scaffold(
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
                      hintText: 'Search by name, number....',
                      prefixIconData: Icons.search,
                      obscureText: false,
                      onSaved: (value) {
                        //email = value;
                      },
                    ),
                  ),
                ),
                FutureBuilder<Yuvak>(
                  future: Services.getOnlyKK(
                      context: context, yid: widget.yid.toString()),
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
                                      "Do you want to join ${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}'s team?",
                                      style: TextStyle(
                                          fontSize: 20),
                                    ),
                                    actions: [
                                      Padding(
                                        padding:
                                        const EdgeInsets
                                            .all(8.0),
                                        child: InkWell(
                                          onTap: ()async{
                                            await Services.changeTeam(context: context,
                                              new_kk: yuvak.data![index].yid.toString(),
                                              old_kk:widget.yid.toString(),
                                            );
                                          },
                                          child: Text(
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
                                                FontWeight
                                                    .bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                            );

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
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    if (yuvak.data![index].img.toString() == "")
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
                                    if (yuvak.data![index].img.toString() != "")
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

                                            Text(
                                              "${yuvak.data![index].tname
                                                  .toString()}",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.teal),
                                            ),
                                            Text(
                                              "${yuvak.data![index].name
                                                  .toString()} ${yuvak
                                                  .data![index].surname
                                                  .toString()}",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.black),
                                            ),
                                            Text(
                                              "${yuvak.data![index].mobile
                                                  .toString()}",
                                              style: TextStyle(
                                                  color: Colors.blueGrey,
                                                  fontSize: 16),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
