import 'package:atmiyayuvak/Model/SearchYuvak.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lottie/lottie.dart';

class SearchYuvakScreen extends StatefulWidget {
  const SearchYuvakScreen({Key? key}) : super(key: key);

  @override
  _SearchYuvakScreenState createState() => _SearchYuvakScreenState();
}

class _SearchYuvakScreenState extends State<SearchYuvakScreen> {
  double? gap;
  bool isSearch = false;
  List<String> searchBy = [
    'Name',
    'Mobile',
    // 'Remark',
    // 'Education',
  ];

  String dropBy = "Name";
  String? search = "";

  TextEditingController? textEditingController;

  @override
  void initState() {
    super.initState();
    gap = SizeConfig.heightMultiplier! * 2;
    textEditingController = TextEditingController(text: "");
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        EasyLoading.dismiss();
        return false;
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: AppBarWidget(
            context: context,
            title: "Search Yuvak",
            isDrawer: false,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        backgroundColor: Global.white,
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Flexible(
                      flex: 3,
                      fit: FlexFit.tight,
                      child: Column(
                        children: [
                          Text("  "),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 1,
                          ),
                          TextFormField(
                            controller: textEditingController,
                            onChanged: (newValue) {
                              setState(() {
                                search = newValue;
                              });
                            },
                            cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                    color: Color.fromRGBO(25, 118, 218, 1)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                    color: Color.fromRGBO(25, 118, 218, 1)),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              labelText:
                                  "Enter keyword to search",
                              labelStyle: const TextStyle(
                                color: Colors.blueGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: gap),
              Row(
                children: [
                  SizedBox(
                    width: gap,
                  ),
                  Flexible(
                    flex: 3,
                    fit: FlexFit.tight,
                    child: DropdownButtonFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: const Color.fromRGBO(25, 118, 218, 1)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color.fromRGBO(25, 118, 218, 1)),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        labelStyle: const TextStyle(
                          color: Colors.blueGrey,
                        ),
                      ),
                      value: dropBy,
                      onChanged: (String? Value) {
                        setState(() {
                          dropBy = Value!;
                        });
                      },
                      items: searchBy
                          .map((title) => DropdownMenuItem(
                              value: title, child: Text(title)))
                          .toList(),
                    ),
                  ),
                  SizedBox(width: gap),
                  Flexible(
                    flex: 2,
                    fit: FlexFit.tight,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isSearch = true;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.lightGreen,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12.0, vertical: 13),
                          child: Center(
                              child: Text(
                            "Search",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          )),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: gap),
                ],
              ),
              SizedBox(height: gap),
              Divider(
                color: Colors.black,
                thickness: 1,
              ),
              if (isSearch)
                FutureBuilder<SearchYuvak>(
                  future: Services.getSearchYuvak(
                      query: search.toString(), type: dropBy.toLowerCase()),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(
                        child: CupertinoActivityIndicator(
                          radius: 18,
                        ),
                      );
                    }
                    if (snapshot.data!.error == null) {
                      return Center(
                        child: Lottie.asset(Global.nodata,
                            height: SizeConfig.heightMultiplier! * 50,
                            width: SizeConfig.heightMultiplier! * 50),
                      );
                    }
                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: snapshot.data!.data!.length,
                      itemBuilder: (context, index) {
                        SearchYuvak yuvak = snapshot.data!;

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
                                          Container(
                                            child: Text(
                                              "${yuvak.data![index].name.toString()} ${yuvak.data![index].surname.toString()}",
                                              style: TextStyle(
                                                fontSize: 18,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            "${yuvak.data![index].mobile.toString()} | ${yuvak.data![index].tname.toString()}",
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
                                                        shape:
                                                            Global.cardBorder,
                                                        alignment:
                                                            Alignment.center,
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
                                                                    .all(8.0),
                                                            child: InkWell(
                                                              onTap: () async {
                                                                await callNumber(yuvak
                                                                        .data![
                                                                            index]
                                                                        .mobile
                                                                        .toString())
                                                                    .whenComplete(() =>
                                                                        Navigator.pop(
                                                                            context));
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
                    );
                  },
                ),
              if (!isSearch)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Search Yuvak By \nname or mobile number",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black.withOpacity(0.3),
                      ),
                      textAlign: TextAlign.center,
                    )
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }
}
