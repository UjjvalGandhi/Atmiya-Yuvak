import 'dart:convert';
import 'dart:io';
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
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class AddYuvakScreen extends StatefulWidget {
  String? title;
  String? kkLevel;
  String? tid;
  String? kkId;
  String? yid;

  AddYuvakScreen({Key? key, this.title, this.kkLevel, this.tid, this.kkId, this.yid}) : super(key: key);

  @override
  _AddYuvakScreenState createState() => _AddYuvakScreenState();
}

class _AddYuvakScreenState extends State<AddYuvakScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  double? gap;
  String? currentDate;
  File? image;
  ImagePicker picker = ImagePicker();
  String? selectedEdu;
  String? selectedsubEdu;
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
  }

  Future<void> selectDob(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context, helpText: "Select Dob ", initialDate: date!, firstDate: DateTime(1900), lastDate: date!);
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
          onPressed: () {
            Navigator.pop(context!);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
            top: SizeConfig.widthMultiplier! * 5, right: SizeConfig.widthMultiplier! * 5, left: SizeConfig.widthMultiplier! * 5),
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
                if (widget.kkLevel == "1")
                  DropdownButtonFormField(
                    menuMaxHeight: 280,
                    borderRadius: BorderRadius.circular(15),
                    decoration: inputDecoration(labelText: "Select Team").copyWith(
                        fillColor: Colors.redAccent.withOpacity(0.05),
                        filled: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 10)),
                    onChanged: (value) {
                      setState(() {
                        selectedTeam = value.toString();
                      });
                      print(selectedTeam);
                    },
                    items: Global.teams.data!
                        .map((e) => DropdownMenuItem(
                              value: e.tid,
                              child: Text(e.tname.toString()),
                            ))
                        .toList(),
                  ),
                if (widget.kkLevel == "1") SizedBox(height: gap),

                DropdownButtonFormField(
                  value: selectYuvakType,
                  borderRadius: BorderRadius.circular(15),
                  decoration: inputDecoration(labelText: "Yuvak Category")
                      .copyWith(fillColor: Colors.redAccent.withOpacity(0.05), filled: true),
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
                  decoration:
                      inputDecoration(labelText: "Yuvak Name").copyWith(fillColor: Colors.redAccent.withOpacity(0.05), filled: true),
                ),
                SizedBox(height: gap),
                TextFormField(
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
                  onSaved: (newValue) {
                    setState(() {
                      phone = newValue.toString().trim();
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
                  decoration:
                      inputDecoration(labelText: "Phone Number").copyWith(fillColor: Colors.redAccent.withOpacity(0.05), filled: true),
                ),
                SizedBox(height: gap),
                TextFormField(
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
                        decoration: inputDecoration(labelText: "City / Village"),
                      ),
                    ),
                    SizedBox(width: gap),
                    Flexible(
                      child: TextFormField(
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
                  borderRadius: BorderRadius.circular(15),
                  decoration: inputDecoration(labelText: "Select Education")
                      .copyWith(fillColor: Colors.redAccent.withOpacity(0.05), filled: true),
                  onChanged: (value) {
                    setState(() {
                      selectedEdu = value.toString();
                    });
                  },
                  items: Global.edu!.data!
                      .map((e) => DropdownMenuItem(
                            value: e.eid,
                            child: Text(e.name.toString()),
                          ))
                      .toList(),
                ),

                if (selectedEdu != null) SizedBox(height: gap),
                if (selectedEdu != null &&
                    (Global.edu!.data!.singleWhere((item) => item.eid.toString() == selectedEdu).subData?.length ?? 0) != 0)
                  DropdownButtonFormField(
                    borderRadius: BorderRadius.circular(15),
                    decoration: inputDecoration(labelText: "Select Education Category")
                        .copyWith(fillColor: Colors.redAccent.withOpacity(0.05), filled: true),
                    onChanged: (value) {
                      setState(() {
                        selectedsubEdu = value.toString();
                        // print(Global.edu!.data!
                        //     .singleWhere((item) => item.eid.toString() == selectedEdu)
                        //     .subData!.toString());
                      });
                    },
                    items: Global.edu!.data!
                        .singleWhere((item) => item.eid.toString() == selectedEdu)
                        .subData!
                        .map((e) => DropdownMenuItem(
                              value: e.eid.toString(),
                              child: Text(e.name.toString()),
                            ))
                        .toList(),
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
                SizedBox(height: gap),
                Row(
                  children: [
                    Flexible(
                      child: TextFormField(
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
                        decoration: inputDecoration(labelText: "Edu description..."),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: gap),
                Row(
                  children: [
                    Flexible(
                      child: TextFormField(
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
                        decoration: inputDecoration(labelText: "Edu Last Grade"),
                      ),
                    ),
                  ],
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
                      print(widget.kkId);
                      print(widget.kkLevel);
                      print(widget.tid);

                      if (widget.kkLevel.toString() == "1" && selectedTeam == null) {
                        EasyLoading.showError("Please select team.");
                      } else if (selectedEdu == null) {
                        EasyLoading.showError("Please select education.");
                      } else {
                        formKey.currentState!.save();
                        if (formKey.currentState!.validate()) {
                          if (image != null) {
                            print(image!.path);
                            await Services.addYuvak(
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
                                    kkLevel: widget.kkLevel,
                                    kkId: widget.yid,
                                    tid: selectedTeam == null ? widget.tid : selectedTeam.toString(),
                                    date: date.toString(),
                                    edesc: edesc.toString(),
                                    edumark: edumark.toString(),
                                    yuvakType: selectYuvakType.toString(),
                                    eyear: eyear.toString())
                                .then((value) async {
                              value.stream.bytesToString().asStream().listen((event) async {
                                if (jsonDecode(event.toString())['error'].toString() == "false") {
                                  Navigator.pop(context!);
                                } else {
                                  EasyLoading.showError("Other user used the same mobile number.");
                                }
                              });
                            });
                          } else {
                            print("sds");
                            await Services.addYuvak(
                                    context: context,
                                    isImg: false,
                                    selectedEdu: selectedEdu,
                                    name: name,
                                    seid: selectedsubEdu.toString(),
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
                                    kkLevel: widget.kkLevel,
                                    kkId: widget.yid,
                                yuvakType: selectYuvakType.toString(),
                                    tid: selectedTeam == null ? widget.tid : selectedTeam.toString(),
                                    edesc: edesc.toString(),
                                    edumark: edumark.toString(),
                                    eyear: eyear.toString())
                                .then((value) async {
                              value.stream.bytesToString().asStream().listen((event) async {
                                print(jsonDecode(event.toString()));
                                if (jsonDecode(event.toString())['error'].toString() == "false") {
                                  Navigator.pop(context!);
                                } else {
                                  EasyLoading.showError("Other user used the same mobile number.");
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
                  await picker.pickImage(source: ImageSource.gallery).then((value) async {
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
                        IOSUiSettings(title: Global.appName, aspectRatioLockEnabled: false)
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
                  await picker.pickImage(source: ImageSource.camera).then((value) async {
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
                        IOSUiSettings(title: Global.appName, aspectRatioLockEnabled: false)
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
