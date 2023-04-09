import 'package:atmiyayuvak/Services/services.dart';
import 'package:atmiyayuvak/Ui/widgets/appbar_widget.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ReportHomeScreen extends StatefulWidget {
  const ReportHomeScreen({super.key});

  @override
  State<ReportHomeScreen> createState() => _ReportHomeScreenState();
}

class _ReportHomeScreenState extends State<ReportHomeScreen> {
  List<String> reports = ["All Yuvak"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          context: context,
          title: "Reports",
          isDrawer: false,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: reports.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return   GestureDetector(
              onTap: ()async{
                await Services.yuvakXlReport(kk_id: Preferences.yid,kk_level: Preferences.kkLevel,tid: Preferences.tid,context: context).then((value) async{
                  await launchInBrowser(value.downloadUrl.toString());
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Card(
                  color: Colors.white70,
                  elevation: Global.elevation,
                  shape: Global.cardBorder,
                  shadowColor: Global.shadowColor,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Padding(
                         padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 20),
                         child: Text(reports[index].toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18,letterSpacing: 2),),
                       ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
