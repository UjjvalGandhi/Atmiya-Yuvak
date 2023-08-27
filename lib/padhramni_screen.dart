import 'package:atmiyayuvak/Map/map_screen.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/textfield_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart' as lottie;
import 'Model/Padharamani.dart';

class PadhramniPage extends StatefulWidget {
  String? sid;

  PadhramniPage({this.sid});

  @override
  _PadhramniPageState createState() => _PadhramniPageState();
}

class _PadhramniPageState extends State<PadhramniPage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? remark;
  Padharamani? padharamani;
  List<Data> searchData = [];
  Position? currentPosition;
  bool isButtonShow = false;

  @override
  void initState() {
    getData();
    getLocation();
    super.initState();
  }

  getLocation() async {
    LocationPermission permission;
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse) {
      await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.high)
          .then((value) {
        setState(() {
          currentPosition = value;
        });
      });
    } else {
      EasyLoading.showInfo("Please Accept Location Permission.");
    }
  }

  getData() async {
    setState(() {
      searchData = [];
    });

    await Services.getPresentYuvak(context: context, sid: widget.sid)
        .then((value) {
      setState(() {
        isButtonShow = true;
      });
      setState(() {
        padharamani = value;
      });
    });

    print(padharamani!.data!.length);
  }

  void onSearch(String text) {
    setState(() {
      searchData = [];
    });
    print(text);
    if (text == "") {
      return;
    }

    padharamani!.data!.forEach((e) {
      if (e.tname
          .toString()
          .toLowerCase()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          searchData.add(e);
        });
      }
      if (e.name
          .toString()
          .toLowerCase()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          searchData.add(e);
        });
      }
      if (e.surname
          .toString()
          .toLowerCase()
          .contains(text.toLowerCase().toString())) {
        setState(() {
          searchData.add(e);
        });
      }
    });

    setState(() {
      searchData.toList().toSet();
    });

    print("sssss" + searchData.toString());
  }

  void onSearchTap(int index) {
    setState(() {
      searchData = [];
    });

    padharamani!.data!.forEach((ele) {
      if (ele.st.toString() == "2" && index == 2) {
        setState(() {
          searchData.add(ele);
        });
      } else if (ele.st.toString() == "3" && index == 3) {
        setState(() {
          searchData.add(ele);
        });
      } else if (!(ele.st.toString() == "2" || ele.st.toString() == "3") &&
          index == 4) {
        setState(() {
          searchData.add(ele);
        });
      }
    });

    print(searchData.length);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBar(
          centerTitle: true,
          title: const Text(
            "Padharamani",
            style: TextStyle(
              overflow: TextOverflow.ellipsis,
              fontSize: 20,
              letterSpacing: 1,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () async {
                await Services.yuvakXlPadhramniReport(
                        sid: "s" + widget.sid.toString(),
                        kk_id: Preferences.yid,
                        kk_level: Preferences.kkLevel,
                        tid: Preferences.tid,
                        context: context)
                    .then((value) async {
                  await launchInBrowser(value.downloadUrl.toString());
                });
              },
              splashRadius: 20,
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.history_edu,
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
      floatingActionButton: Visibility(
        visible: isButtonShow,
        child: FloatingActionButton(
          onPressed: () async {
            Navigator.push(
                context,
                CupertinoPageRoute(
                  builder: (context) => MapScreen(
                      currentPosition: currentPosition!,
                      padharamani: padharamani!),
                ));

            // MapsSheet.show(
            //   context: context,
            //   onMapTap: (map) {
            //     map.showDirections(
            //       destination: Coords(
            //         markers.last.position.latitude,
            //         markers.last.position.longitude,
            //       ),
            //       destinationTitle:markers.last.infoWindow.title.toString(),
            //       origin: Coords(
            //         markers.first.position.latitude,
            //         markers.first.position.longitude,
            //       ),
            //       originTitle: markers.first.infoWindow.title.toString(),
            //       waypoints: coords,
            //
            //       directionsMode: DirectionsMode.driving,
            //     );
            //   },
            // );
            // Navigator.push(
            //     context,
            //     CupertinoPageRoute(
            //       builder: (context) => ShowDirections(),
            //     ));
          },
          child: const Icon(
            Icons.location_on_outlined,
          ),
        ),
      ),
      body: FutureBuilder<Padharamani>(
          future: Services.getPresentYuvak(context: context, sid: widget.sid),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CupertinoActivityIndicator(
                  radius: 18,
                ),
              );
            }
            if (snapshot.data == null) {
              return Center(
                child: lottie.Lottie.asset(Global.nodata,
                    height: SizeConfig.heightMultiplier! * 50,
                    width: SizeConfig.heightMultiplier! * 50),
              );
            }
            Padharamani padharamani = snapshot.data!;

            return GestureDetector(
              onTap: () {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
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
                          hintText: 'Search by name....',
                          prefixIconData: Icons.search,
                          obscureText: false,
                          onChange: (value) {
                            onSearch(value.toString());
                          },
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 10),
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
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      searchData = [];
                                    });
                                  },
                                  child: Text(
                                    padharamani.total
                                        .toString()
                                        .padLeft(2, "0"),
                                    style: const TextStyle(
                                        fontSize: 18,
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              const Flexible(child: Text("|")),
                              Flexible(
                                child: InkWell(
                                  onTap: () {
                                    onSearchTap(2);
                                  },
                                  child: Text(
                                    padharamani.doneP
                                        .toString()
                                        .padLeft(2, "0"),
                                    style: const TextStyle(
                                        fontSize: 18,
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              const Flexible(child: Text("|")),
                              Flexible(
                                child: InkWell(
                                  onTap: () {
                                    onSearchTap(3);
                                  },
                                  child: Text(
                                    padharamani.cancel
                                        .toString()
                                        .padLeft(2, "0"),
                                    style: const TextStyle(
                                        fontSize: 18,
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              const Flexible(child: Text("|")),
                              Flexible(
                                child: InkWell(
                                  onTap: () {
                                    onSearchTap(4);
                                  },
                                  child: Text(
                                    padharamani.remaining
                                        .toString()
                                        .padLeft(2, "0"),
                                    style: const TextStyle(
                                        fontSize: 18,
                                        color: Colors.blueGrey,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: searchData.length != 0
                          ? searchData.length
                          : padharamani.data!.length,
                      itemBuilder: (context, index) {
                        if (searchData.length != 0) {
                          return showData(searchData[index]);
                        }
                        return showData(padharamani.data![index]);
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    )
                  ],
                ),
              ),
            );
          }),
    );
  }

  Widget showData(Data? yuvak) {
    return GestureDetector(
      onTap: () {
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
                  "${yuvak.name} ${yuvak.surname}",
                  style: const TextStyle(fontSize: 20),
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
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () async {
                    formKey.currentState!.save();

                    if (remark.toString() != "") {
                      await Services.addNewRemark(
                          context: context,
                          yid: yuvak.yid.toString(),
                          remark: remark.toString(),
                          sid: widget.sid.toString(),
                          remarkType: "6");
                    }

                    await Services.updateAtt(
                            context: context,
                            yid: yuvak.yid.toString(),
                            sid: widget.sid.toString(),
                            status: "2")
                        .whenComplete(() => Navigator.pop(context))
                        .whenComplete(() => setState(() {}));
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

                    if (remark.toString() != "") {
                      await Services.addNewRemark(
                          context: context,
                          yid: yuvak.yid.toString(),
                          remark: remark.toString(),
                          sid: widget.sid.toString(),
                          remarkType: "6");
                    }

                    await Services.updateAtt(
                            context: context,
                            yid: yuvak.yid.toString(),
                            sid: widget.sid.toString(),
                            status: "3")
                        .whenComplete(() => Navigator.pop(context))
                        .whenComplete(() => setState(() {}));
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
                            yid: yuvak.yid.toString(),
                            sid: widget.sid.toString(),
                            status: "1")
                        .whenComplete(() => Navigator.pop(context))
                        .whenComplete(() => setState(() {}));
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
        ).whenComplete(() async => getData());
      },
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Padding(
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (yuvak!.img.toString() == "")
                          Flexible(
                            fit: FlexFit.tight,
                            flex: 2,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  height: 90,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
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
                        if (yuvak.img.toString() != "")
                          Flexible(
                            fit: FlexFit.tight,
                            flex: 2,
                            child: GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      contentPadding: const EdgeInsets.all(5),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(0)),
                                      content: Image.network(
                                        Global.imgUrl + yuvak.img.toString(),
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
                                      borderRadius: BorderRadius.circular(15),
                                      image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: NetworkImage(
                                          Global.imgUrl + yuvak.img.toString(),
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
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: Text(
                                    "${yuvak.name.toString()} ${yuvak.surname.toString()}",
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        letterSpacing: 1),
                                  ),
                                ),
                                Text(
                                  "${yuvak.mobile.toString()} | ${yuvak.tname.toString()} ",
                                  style: const TextStyle(
                                      color: Colors.blueGrey, fontSize: 14),
                                ),
                                Text(
                                  "${yuvak.kname.toString()} ${yuvak.ksname.toString()} ",
                                  style: const TextStyle(
                                      color: Colors.blueGrey, fontSize: 14),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: IconButton(
                                        onPressed: () async {
                                          showDialog(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              shape: Global.cardBorder,
                                              alignment: Alignment.center,
                                              actionsAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              title: Text(
                                                "Are you sure calling to ${yuvak.name.toString()} ${yuvak.surname.toString()}?",
                                                style: const TextStyle(
                                                    fontSize: 20),
                                              ),
                                              actions: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: InkWell(
                                                    onTap: () async {
                                                      await callNumber(yuvak
                                                              .mobile
                                                              .toString())
                                                          .whenComplete(() =>
                                                              Navigator.pop(
                                                                  context));
                                                    },
                                                    child: const Text(
                                                      "Yes",
                                                      style: TextStyle(
                                                          fontSize: 18,
                                                          color: Colors.green,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: InkWell(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: const Text(
                                                      "No",
                                                      style: TextStyle(
                                                          fontSize: 18,
                                                          color: Colors.red,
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
                                        visualDensity: VisualDensity.compact,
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
                                          height: 20,
                                          child: Center(
                                            child: Image.asset(Global.wp),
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
                  ],
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding:
                    EdgeInsets.all(yuvak.longi.toString() == "" ? 15.0 : 20),
                child: Icon(
                  Icons.circle,
                  size: 8,
                  color: yuvak.st.toString() == "2" ? Colors.green : Colors.red,
                ),
              ),
              //SizedBox(height: 20,),
              if (yuvak.longi.toString() == "")
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Icon(
                    Icons.location_off_outlined,
                    size: 22,
                    color: Colors.black.withOpacity(0.5),
                  ),
                ),
            ],
          )
        ],
      ),
    );
  }
}
