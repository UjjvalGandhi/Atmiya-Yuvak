
import 'package:atmiyayuvak/Alerts/alerts_screen.dart';
import 'package:atmiyayuvak/Home/home_screen.dart';
import 'package:atmiyayuvak/Sabha/sabha_screen.dart';
import 'package:atmiyayuvak/Task/task_screen.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyNevBar extends StatefulWidget {
  @override
  _MyNevBarState createState() => _MyNevBarState();
}

class _MyNevBarState extends State<MyNevBar>
{
  var body;
  int currentIndex=0;

  @override
  void initState() {
    body = YuvakHome(yid: Preferences.yid.toString(),title: Global.appName,kk_level: Preferences.kkLevel.toString(),tid: Preferences.tid.toString(),isDrawer: true,kkId: Preferences.yid.toString(),);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: body,

      bottomNavigationBar: BottomNavyBar(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        showElevation: true,

        selectedIndex: currentIndex,
        onItemSelected: (index){
          setState(() {
            currentIndex = index;
            if(currentIndex == 0){
              body = YuvakHome(yid: Preferences.yid.toString(),title: Global.appName,kk_level: Preferences.kkLevel.toString(),tid: Preferences.tid.toString(),isDrawer: true,kkId: Preferences.yid.toString(),);
            }
            else if(currentIndex == 1){

              body = SabhaHomeScreen(title: Global.sabha);
            }
            else if(currentIndex == 2){
              body = AlertsHome(yid: Preferences.yid.toString(),title: "Sampark",kk_level: Preferences.kkLevel.toString(),tid: Preferences.tid.toString(),isDrawer: true,kkId: Preferences.yid.toString(),);


            }
            else if(currentIndex == 3){

              body = TaskScreen(title: Global.task);
            }
          });

        },
        items: <BottomNavyBarItem>[
          BottomNavyBarItem(
            inactiveColor: Colors.blueGrey,
            activeColor: Colors.blueAccent,
            textAlign: TextAlign.center,
            icon: Icon(Icons.people_alt_outlined),
            title:  Center(child: Text('Yuvak',style: TextStyle(letterSpacing: 1),)),
          ),
          BottomNavyBarItem(
            inactiveColor: Colors.blueGrey,
            activeColor: Colors.blueAccent,
            textAlign: TextAlign.center,
            icon: Icon(Icons.contact_page_outlined),
            title:  Center(child: Text('Sabha',style: TextStyle(letterSpacing: 1),)),
          ),
          BottomNavyBarItem(
            inactiveColor: Colors.blueGrey,
            activeColor: Colors.blueAccent,
            textAlign: TextAlign.center,
            icon: Icon(Icons.circle_notifications),
            title:  Center(child: Text('Sampark',style: TextStyle(letterSpacing: 1),)),
          ),
          BottomNavyBarItem(
            inactiveColor: Colors.blueGrey,
            activeColor: Colors.blueAccent,
            textAlign: TextAlign.center,
            icon: Icon(Icons.add_task),
            title:  Center(child: Text('Task',style: TextStyle(letterSpacing: 1),)),

          ),
        ],
      ),
    );
  }
}