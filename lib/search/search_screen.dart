import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class SearchYuvakScreen extends StatefulWidget {
  const SearchYuvakScreen({Key? key}) : super(key: key);

  @override
  _SearchYuvakScreenState createState() => _SearchYuvakScreenState();
}

class _SearchYuvakScreenState extends State<SearchYuvakScreen> {
  double? gap;

  List<String> searchBy = [
    'Name',
    'Mobile',
    'Remark',
    'Education',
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
          physics: NeverScrollableScrollPhysics(),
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
                              labelText: "Enter keyword to search",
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
                    child:   DropdownButtonFormField(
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
                    child:  Container(
                      decoration: BoxDecoration(
                        color: Colors.lightGreen,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 13),
                        child: Center(child: Text("Search",style: TextStyle(fontSize: 18,color: Colors.white),)),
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

            ],
          ),
        ),
      ),
    );
  }
}
