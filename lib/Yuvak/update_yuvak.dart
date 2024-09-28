import 'dart:convert';
import 'dart:io';
import 'package:atmiyayuvak/Model/Yuvak.dart';
import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/button_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:atmiyayuvak/Model/Edu.dart' as EduData;

class UpdateYuvakScreen extends StatefulWidget {
  Data? yuvak;
  String? title;

  UpdateYuvakScreen({Key? key, this.yuvak, this.title}) : super(key: key);

  @override
  _UpdateYuvakScreenState createState() => _UpdateYuvakScreenState();
}

class _UpdateYuvakScreenState extends State<UpdateYuvakScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  double? gap;
  String? currentDate;
  File? image;
  ImagePicker picker = ImagePicker();
  String? selectedEdu;
  String? selectedsubEdu;
  List<EduData.Edu>? subEducation;
  String? selectedTeam;
  String? name;
  String? fname;
  String? sname;
  String? dob;
  String? phone;
  String? address;
  String? city;
  String? pincode;
  String? state;
  String? country;
  String? remark;
  String? eduremark;
  String? edumark;
  String? edesc;
  String? eyear;
  String? selectYuvakType;
  DateTime? date;

  @override
  void initState() {
    super.initState();

    date = DateTime.now();
    gap = SizeConfig.heightMultiplier! * 2;
    setState(() {
      selectedEdu = widget.yuvak!.eid.toString();
      selectYuvakType = widget.yuvak!.type.toString();
      selectedsubEdu = widget.yuvak!.seid.toString() == "0"
          ? null
          : widget.yuvak!.seid.toString();
      print(selectedsubEdu);

      dob = widget.yuvak!.dob.toString();
    });
  }

  Future<void> selectDob(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        helpText: "Select Dob ",
        initialDate: date!,
        firstDate: DateTime(1900),
        lastDate: date!);
    if (date != null && picked != date) {
      setState(
        () {
          dob = DateFormat(Global.dateFormat).format(picked!).toString();
        },
      );
    }
  }

  @override
  Widget build(BuildContext? context) {
    return Scaffold(
      backgroundColor: Global.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          context: context,
          title: widget.title,
          isDrawer: false,
          isActions: true,
          Actions: [
            IconButton(
              onPressed: () async {
                bool? confirmDelete = await showDialog(
                  context: context!,
                  builder: (context) => AlertDialog(
                    title: Text(
                      "Are you sure you want to delete?",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    // content: Text("This action cannot be undone."),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(false);
                        },
                        child: Text(
                          "Cancel",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          await Services.deleteYuvak(
                            context: context,
                            isDelete: "1",
                            yid: widget.yuvak!.yid.toString(),
                          );
                          Navigator.of(context).pop(true);
                          Navigator.of(context).pop();
                        },
                        child: Text("Delete"),
                      ),
                    ],
                  ),
                );

                if (confirmDelete == true) {
                  // Perform delete action here
                  print("Deleted");
                } else {
                  print("Delete cancelled");
                }
              },
              icon: Icon(Icons.delete_outline_outlined),
            ),
          ],
          onPressed: () {
            Navigator.pop(context!);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
            top: SizeConfig.widthMultiplier! * 5,
            right: SizeConfig.widthMultiplier! * 5,
            left: SizeConfig.widthMultiplier! * 5),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                image != null
                    ? GestureDetector(
                        onTap: () async {
                          await showFileOptionPicker(context!, setState);
                        },
                        child: Card(
                          shape: Global.cardBorder,
                          child: Container(
                            width: SizeConfig.imageSizeMultiplier! * 40,
                            height: SizeConfig.heightMultiplier! * 20,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: FileImage(image!),
                              ),
                            ),
                          ),
                        ),
                      )
                    : widget.yuvak!.img.toString() != ""
                        ? GestureDetector(
                            onTap: () async {
                              await showFileOptionPicker(context!, setState);
                            },
                            child: Card(
                              shape: Global.cardBorder,
                              child: Container(
                                width: SizeConfig.imageSizeMultiplier! * 40,
                                height: SizeConfig.heightMultiplier! * 20,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: NetworkImage(Global.imgUrl +
                                        widget.yuvak!.img.toString()),
                                  ),
                                ),
                              ),
                            ),
                          )
                        : GestureDetector(
                            onTap: () async {
                              await showFileOptionPicker(context!, setState);
                            },
                            child: Card(
                              shape: Global.cardBorder,
                              child: Container(
                                width: SizeConfig.imageSizeMultiplier! * 40,
                                height: SizeConfig.heightMultiplier! * 20,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: AssetImage(Global.noImage),
                                  ),
                                ),
                              ),
                            ),
                          ),
                SizedBox(
                  height: SizeConfig.heightMultiplier! * 2,
                ),

                DropdownButtonFormField(
                  value: selectYuvakType,
                  borderRadius: BorderRadius.circular(15),
                  decoration: inputDecoration(labelText: "Yuvak Category")
                      .copyWith(
                          fillColor: Colors.redAccent.withOpacity(0.05),
                          filled: true),
                  onChanged: (value) {
                    setState(() {
                      selectYuvakType = value.toString();
                      // subEducation = Global.edu!.data![0].subData;
                    });
                  },
                  items: Global.yuvakType!.data!
                      .map((e) => DropdownMenuItem(
                            value: e.toString(),
                            child: Text(e.toString()),
                          ))
                      .toList(),
                ),
                SizedBox(height: gap),
                TextFormField(
                  initialValue: widget.yuvak!.name.toString(),
                  onSaved: (newValue) {
                    setState(() {
                      name = newValue;
                    });
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return Global.req;
                    }
                    return null;
                  },
                  cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                  decoration: inputDecoration(labelText: "Yuvak Name").copyWith(
                      fillColor: Colors.redAccent.withOpacity(0.05),
                      filled: true),
                ),
                SizedBox(height: gap),
                TextFormField(
                  initialValue: widget.yuvak!.fname.toString(),
                  onSaved: (newValue) {
                    setState(() {
                      fname = newValue;
                    });
                  },
                  // validator: (value) {
                  //   if (value!.isEmpty) {
                  //     return Global.req;
                  //   }
                  //   return null;
                  // },
                  cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                  decoration: inputDecoration(labelText: "Father Name"),
                ),
                SizedBox(height: gap),
                TextFormField(
                  initialValue: widget.yuvak!.surname.toString(),
                  onSaved: (newValue) {
                    setState(() {
                      sname = newValue;
                    });
                  },
                  // validator: (value) {
                  //   if (value!.isEmpty) {
                  //     return Global.req;
                  //   }
                  //   return null;
                  // },
                  cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                  decoration: inputDecoration(labelText: "Surname"),
                ),
                SizedBox(height: gap),
                TextFormField(
                  onTap: () {
                    selectDob(context!);
                  },
                  controller: TextEditingController(text: dob),
                  onSaved: (newValue) {
                    setState(() {
                      dob = newValue;
                    });
                  },
                  // validator: (value) {
                  //   if (value!.isEmpty) {
                  //     return Global.req;
                  //   }
                  //   return null;
                  // },
                  readOnly: true,
                  cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                  decoration: inputDecoration(labelText: "Date of Birth"),
                ),
                SizedBox(height: gap),
                TextFormField(
                  //readOnly: true,
                  initialValue: widget.yuvak!.mobile.toString(),
                  onSaved: (newValue) {
                    setState(() {
                      phone = newValue;
                    });
                  },

                  validator: (value) {
                    if (value!.isEmpty) {
                      return Global.req;
                    } else if (value.length != 10) {
                      return 'Mobile Number must be of 10 digit';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'[0-9]'),
                    ),
                  ],

                  cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                  decoration: inputDecoration(labelText: "Phone Number")
                      .copyWith(
                          fillColor: Colors.redAccent.withOpacity(0.05),
                          filled: true),
                ),
                SizedBox(height: gap),
                TextFormField(
                  initialValue: widget.yuvak!.address.toString(),
                  onSaved: (newValue) {
                    setState(() {
                      address = newValue;
                    });
                  },
                  // validator: (value) {
                  //   if (value!.isEmpty) {
                  //     return Global.req;
                  //   }
                  //   return null;
                  // },
                  cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                  decoration: inputDecoration(labelText: "Address"),
                ),
                SizedBox(height: gap),
                Row(
                  children: [
                    Flexible(
                      child: TextFormField(
                        initialValue: widget.yuvak!.city.toString(),
                        onSaved: (newValue) {
                          setState(() {
                            city = newValue;
                          });
                        },
                        // validator: (value) {
                        //   if (value!.isEmpty) {
                        //     return Global.req;
                        //   }
                        //   return null;
                        // },
                        cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                        decoration:
                            inputDecoration(labelText: "City / Village"),
                      ),
                    ),
                    SizedBox(width: gap),
                    Flexible(
                      child: TextFormField(
                        initialValue: widget.yuvak!.pincode.toString(),
                        onSaved: (newValue) {
                          setState(() {
                            pincode = newValue;
                          });
                        },
                        // validator: (value) {
                        //   if (value!.isEmpty) {
                        //     return Global.req;
                        //   }
                        //   return null;
                        // },
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[0-9]'),
                          ),
                        ],
                        cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                        decoration: inputDecoration(labelText: "Pin Code"),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: gap),
                Row(
                  children: [
                    Flexible(
                      child: TextFormField(
                        initialValue: widget.yuvak!.state.toString(),
                        onSaved: (newValue) {
                          setState(() {
                            state = newValue;
                          });
                        },
                        // validator: (value) {
                        //   if (value!.isEmpty) {
                        //     return Global.req;
                        //   }
                        //   return null;
                        // },
                        cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                        decoration: inputDecoration(labelText: "State"),
                      ),
                    ),
                    SizedBox(width: gap),
                    Flexible(
                      child: TextFormField(
                        initialValue: widget.yuvak!.country.toString(),
                        onSaved: (newValue) {
                          setState(() {
                            country = newValue;
                          });
                        },
                        // validator: (value) {
                        //   if (value!.isEmpty) {
                        //     return Global.req;
                        //   }
                        //   return null;
                        // },
                        cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                        decoration: inputDecoration(labelText: "Country"),
                      ),
                    ),
                  ],
                ),
                //SizedBox(height: gap),
                // Row(
                //   children: [
                //     Flexible(
                //       child: TextFormField(
                //
                //         onSaved: (newValue) {
                //           setState(() {
                //             remark = newValue;
                //           });
                //         },
                //         // validator: (value) {
                //         //   if (value!.isEmpty) {
                //         //     return Global.req;
                //         //   }
                //         //   return null;
                //         // },
                //         maxLines: null,
                //         minLines: 2,
                //         cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                //         decoration: inputDecoration(labelText: "Yuvak Remarks"),
                //       ),
                //     ),
                //   ],
                // ),
                SizedBox(height: gap),
                DropdownButtonFormField(
                  value: selectedEdu,
                  borderRadius: BorderRadius.circular(15),
                  decoration: inputDecoration(labelText: "Select Education")
                      .copyWith(
                          fillColor: Colors.redAccent.withOpacity(0.05),
                          filled: true),
                  onChanged: (value) {
                    setState(() {
                      selectedEdu = value.toString();
                      // subEducation = Global.edu!.data![0].subData;
                    });
                  },
                  items: Global.edu!.data!
                      .map((e) => DropdownMenuItem(
                            value: e.eid.toString(),
                            child: Text(e.name.toString()),
                          ))
                      .toList(),
                ),
                if (selectedEdu != null) SizedBox(height: gap),
                if (selectedEdu != null &&
                    (Global.edu!.data!
                                .singleWhere((item) =>
                                    item.eid.toString() == selectedEdu)
                                .subData
                                ?.length ??
                            0) !=
                        0)
                  DropdownButtonFormField(
                    value: selectedsubEdu,
                    borderRadius: BorderRadius.circular(15),
                    decoration:
                        inputDecoration(labelText: "Select Education Category")
                            .copyWith(
                                fillColor: Colors.redAccent.withOpacity(0.05),
                                filled: true),
                    onChanged: (value) {
                      setState(() {
                        selectedsubEdu = value.toString();
                      });
                    },
                    items: Global.edu!.data!
                        .singleWhere(
                            (item) => item.eid.toString() == selectedEdu)
                        .subData!
                        .map((e) => DropdownMenuItem(
                              value: e.eid.toString(),
                              child: Text(e.name.toString()),
                            ))
                        .toList(),
                  ),

                SizedBox(height: gap),
                Row(
                  children: [
                    Flexible(
                      child: TextFormField(
                        initialValue: widget.yuvak!.edesc.toString(),
                        onSaved: (newValue) {
                          setState(() {
                            edesc = newValue;
                          });
                        },
                        // validator: (value) {
                        //   if (value!.isEmpty) {
                        //     return Global.req;
                        //   }
                        //   return null;
                        // },
                        maxLines: null,
                        minLines: 2,
                        cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                        decoration:
                            inputDecoration(labelText: "Edu description..."),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: gap),
                Row(
                  children: [
                    Flexible(
                      child: TextFormField(
                        initialValue: widget.yuvak!.eyear.toString(),
                        onSaved: (newValue) {
                          setState(() {
                            eyear = newValue;
                          });
                        },
                        // validator: (value) {
                        //   if (value!.isEmpty) {
                        //     return Global.req;
                        //   }
                        //   return null;
                        // },
                        cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                        decoration: inputDecoration(labelText: "Edu Year"),
                      ),
                    ),
                    SizedBox(width: gap),
                    Flexible(
                      child: TextFormField(
                        initialValue: widget.yuvak!.emark.toString(),
                        onSaved: (newValue) {
                          setState(() {
                            edumark = newValue;
                          });
                        },
                        // validator: (value) {
                        //   if (value!.isEmpty) {
                        //     return Global.req;
                        //   }
                        //   return null;
                        // },
                        cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                        decoration:
                            inputDecoration(labelText: "Edu Last Grade"),
                      ),
                    ),
                  ],
                ),
                //SizedBox(height: gap),
                // Row(
                //   children: [
                //     Flexible(
                //       child: TextFormField(
                //
                //         onSaved: (newValue) {
                //           setState(() {
                //             eduremark = newValue;
                //           });
                //         },
                //         // validator: (value) {
                //         //   if (value!.isEmpty) {
                //         //     return Global.req;
                //         //   }
                //         //   return null;
                //         // },
                //         maxLines: null,
                //         minLines: 2,
                //         cursorColor: const Color.fromRGBO(25, 118, 218, 1),
                //         decoration:
                //             inputDecoration(labelText: "Education Remarks"),
                //       ),
                //     ),
                //   ],
                // ),
                if (widget.yuvak!.lat.toString() != "")
                  SizedBox(height: gap! + gap!),
                if (widget.yuvak!.lat.toString() != "")
                  Card(
                    elevation: 5,
                    shadowColor: Colors.blue.withOpacity(0.3),
                    child: Container(
                      height: SizeConfig.heightMultiplier! * 25,
                      width: SizeConfig.widthMultiplier! * 90,
                      child: GoogleMap(
                        mapType: MapType.terrain,
                        myLocationButtonEnabled: false,
                        zoomControlsEnabled: false,
                        initialCameraPosition: CameraPosition(
                          target: LatLng(
                            double.parse(widget.yuvak!.lat.toString()),
                            double.parse(widget.yuvak!.longi.toString()),
                          ),
                          zoom: 15.5,
                        ),
                        buildingsEnabled: true,
                        markers: Set<Marker>.from([
                          Marker(
                            markerId: MarkerId(widget.yuvak!.yid.toString()),
                            infoWindow: InfoWindow(
                                title: widget.yuvak!.name.toString() +
                                    " " +
                                    widget.yuvak!.surname.toString()),
                            position: LatLng(
                                double.parse(widget.yuvak!.lat.toString()),
                                double.parse(widget.yuvak!.longi.toString())),
                            icon: BitmapDescriptor.defaultMarkerWithHue(
                                BitmapDescriptor.hueOrange),
                          ),
                        ]),
                      ),
                    ),
                  ),
                SizedBox(height: gap! + gap! + gap!),
                SizedBox(
                  width: SizeConfig.widthMultiplier! * 40,
                  height: SizeConfig.heightMultiplier! * 5,
                  child: ButtonWidget(
                    title: 'Save',
                    hasBorder: false,
                    color: Colors.green,
                    press: () async {
                      if (selectedEdu == null) {
                        EasyLoading.showError("Please select education.");
                      } else {
                        formKey.currentState!.save();
                        if (formKey.currentState!.validate()) {
                          if (image != null) {
                            print(image!.path);

                            await Services.updateYuvak(
                                    context: context,
                                    isImg: true,
                                    seid: selectedsubEdu.toString(),
                                    image: image!.path.toString(),
                                    selectedEdu: selectedEdu,
                                    name: name,
                                    fname: fname,
                                    sname: sname,
                                    dob: dob,
                                    phone: phone,
                                    address: address,
                                    city: city,
                                    pincode: pincode,
                                    state: state,
                                    country: country,
                                    remark: remark,
                                    eduremark: eduremark,
                                    newMobileNumber:
                                        widget.yuvak!.mobile.toString(),
                                    aid: widget.yuvak!.aid.toString(),
                                    kkLevel: widget.yuvak!.kkLevel.toString(),
                                    yid: widget.yuvak!.yid.toString(),
                                    kkId: widget.yuvak!.kkId.toString(),
                                    tid: widget.yuvak!.tid.toString(),
                                    edesc: edesc.toString(),
                                    edumark: edumark.toString(),
                                    yuvakType: selectYuvakType.toString(),
                                    eyear: eyear.toString())
                                .then((value) async {
                              value.stream
                                  .bytesToString()
                                  .asStream()
                                  .listen((event) async {
                                if (jsonDecode(event.toString())['error']
                                        .toString() ==
                                    "false") {
                                  Navigator.pop(context!);
                                } else {
                                  EasyLoading.showError(
                                      "Other user used the same mobile number.");
                                }
                              });
                            });
                          } else {
                            print("sds");
                            print(phone.toString());
                            print(widget.yuvak!.mobile.toString());
                            await Services.updateYuvak(
                                    context: context,
                                    isImg: false,
                                    selectedEdu: selectedEdu,
                                    name: name,
                                    fname: fname,
                                    sname: sname,
                                    seid: selectedsubEdu.toString(),
                                    dob: dob,
                                    phone: phone,
                                    address: address,
                                    city: city,
                                    pincode: pincode,
                                    state: state,
                                    country: country,
                                    remark: remark,
                                    eduremark: eduremark,
                                    newMobileNumber:
                                        widget.yuvak!.mobile.toString(),
                                    yid: widget.yuvak!.yid.toString(),
                                    kkLevel: widget.yuvak!.kkLevel.toString(),
                                    kkId: widget.yuvak!.kkId.toString(),
                                    tid: widget.yuvak!.tid.toString(),
                                    aid: widget.yuvak!.aid.toString(),
                                    edesc: edesc.toString(),
                                    edumark: edumark.toString(),
                                    yuvakType: selectYuvakType.toString(),
                                    eyear: eyear.toString())
                                .then((value) async {
                              value.stream
                                  .bytesToString()
                                  .asStream()
                                  .listen((event) async {
                                print(event.toString());
                                if (jsonDecode(event.toString())['error']
                                        .toString() ==
                                    "false") {
                                  Navigator.pop(context!);
                                } else {
                                  EasyLoading.showError(
                                      "Other user used the same mobile number.");
                                }
                              });
                            });
                          }
                        }
                      }
                    },
                  ),
                ),
                SizedBox(height: gap! + gap! + gap!),
              ],
            ),
          ),
        ),
      ),
    );
  }

  showFileOptionPicker(BuildContext context, StateSetter setState) async {
    await showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: Colors.lightBlue,
                ),
                title: const Text('Photo Library'),
                onTap: () async {
                  Navigator.of(context).pop();
                  EasyLoading.show();
                  await picker
                      .pickImage(source: ImageSource.gallery)
                      .then((value) async {
                    EasyLoading.dismiss();
                    await ImageCropper().cropImage(
                      sourcePath: value!.path,
                      compressFormat: ImageCompressFormat.jpg,
                      compressQuality: 50,
                      uiSettings: [
                        AndroidUiSettings(
                            toolbarTitle: Global.appName,
                            toolbarColor: Global.light,
                            toolbarWidgetColor: Colors.white,
                            initAspectRatio: CropAspectRatioPreset.original,
                            lockAspectRatio: false),
                        IOSUiSettings(
                            title: Global.appName,
                            aspectRatioLockEnabled: false)
                      ],
                    ).then((finalImage) {
                      setState(() {
                        if (finalImage != null) {
                          image = File(finalImage.path.toString());
                        }
                      });
                    });
                  });
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo_camera,
                  color: Colors.pink,
                ),
                title: const Text('Camera'),
                onTap: () async {
                  Navigator.of(context).pop();
                  EasyLoading.show();
                  await picker
                      .pickImage(source: ImageSource.camera)
                      .then((value) async {
                    EasyLoading.dismiss();
                    await ImageCropper().cropImage(
                      sourcePath: value!.path.toString(),
                      compressFormat: ImageCompressFormat.jpg,
                      compressQuality: 50,
                      uiSettings: [
                        AndroidUiSettings(
                            toolbarTitle: Global.appName,
                            toolbarColor: Global.light,
                            toolbarWidgetColor: Colors.white,
                            initAspectRatio: CropAspectRatioPreset.original,
                            lockAspectRatio: false),
                        IOSUiSettings(
                            title: Global.appName,
                            aspectRatioLockEnabled: false)
                      ],
                    ).then((finalImage) {
                      setState(() {
                        if (finalImage != null) {
                          image = File(finalImage.path.toString());
                        }
                      });
                    });
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
