import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/Ui/widgets/drawer_screen.dart';
import 'package:atmiyayuvak/Ui/widgets/textfield_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:flutter/material.dart';

class TaskScreen extends StatefulWidget {
  TaskScreen({this.title});

  String? title;

  @override
  _TaskScreenState createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
            context: context,
            title: widget.title,
            scaffoldKey: scaffoldKey,
            isDrawer: true,
            onPressed: () {
              print(scaffoldKey.currentState!.isDrawerOpen);
              if (scaffoldKey.currentState!.isDrawerOpen) {
                Navigator.pop(context);
              } else {
                scaffoldKey.currentState!.openDrawer();
              }
            }),
      ),
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(mini: true,onPressed: (){},child: Icon(Icons.add)),
      body: Scaffold(
        key: scaffoldKey,
        drawer: DrawerWidget(),
        body:  RefreshIndicator(
          onRefresh: () async {},
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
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
                      hintText: 'Search by task name,date....',
                      prefixIconData: Icons.search,
                      obscureText: false,
                      onSaved: (value) {
                        //email = value;
                      },
                    ),
                  ),
                ),
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8.0, vertical: 0),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 5),
                            child: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    "01/04/2023",
                                    style: TextStyle(
                                        fontSize: 14, color: Colors.blueGrey),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Card(
                            elevation: Global.elevation,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(15),
                                  bottomRight: Radius.circular(15),),),
                            shadowColor: Global.shadowColor,
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border(
                                top: BorderSide(
                                    width: 3.0,
                                    strokeAlign: StrokeAlign.inside,
                                    color: Colors.lightBlue.shade600,
                                    style: BorderStyle.solid),
                              )),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text("Create New Task",
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.black)),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5,),
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          "04/04/2023",
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.blueGrey),
                                        ),
                                      ),
                                    ],
                                  )
                                ]),
                              ),
                            ),
                          ),
                        ],
                      ),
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
