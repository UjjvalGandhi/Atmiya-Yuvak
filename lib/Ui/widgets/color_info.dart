import 'package:atmiyayuvak/size_config.dart';
import 'package:flutter/material.dart';

class ColorInfoDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Yuvak Category',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: <Widget>[
            Row(
              children: [
                Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: Colors.blueAccent),
                ),
                SizedBox(
                  width: SizeConfig.widthMultiplier! * 2,
                ),
                Text("New Yuvak")
              ],
            ),
            SizedBox(
              height: SizeConfig.heightMultiplier! * 2,
            ),

            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.green.shade400,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  width: 25,
                  height: 25,
                ),
                SizedBox(
                  width: SizeConfig.widthMultiplier! * 2,
                ),
                Text("Sabha Bharta")
              ],
            ),
            SizedBox(
              height: SizeConfig.heightMultiplier! * 2,
            ),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.orangeAccent.shade100,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  width: 25,
                  height: 25,
                ),
                SizedBox(
                  width: SizeConfig.widthMultiplier! * 2,
                ),
                Text("On-Off")
              ],
            ),

            SizedBox(
              height: SizeConfig.heightMultiplier! * 2,
            ),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.red.shade300,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  width: 25,
                  height: 25,
                ),
                SizedBox(
                  width: SizeConfig.widthMultiplier! * 2,
                ),
                Text("Not Attending")
              ],
            ),
            SizedBox(
              height: SizeConfig.heightMultiplier! * 2,
            ),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue,width: 2),

                    borderRadius: BorderRadius.circular(5),
                  ),
                  width: 25,
                  height: 25,
                ),
                SizedBox(
                  width: SizeConfig.widthMultiplier! * 2,
                ),
                Text("Yuvak Mandal")
              ],
            ),SizedBox(
              height: SizeConfig.heightMultiplier! * 2,
            ),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.brown,width: 2),

                    borderRadius: BorderRadius.circular(5),
                  ),
                  width: 25,
                  height: 25,
                ),
                SizedBox(
                  width: SizeConfig.widthMultiplier! * 2,
                ),
                Text("Kishor Mandal")
              ],
            ),SizedBox(
              height: SizeConfig.heightMultiplier! * 2,
            ),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.lightGreen,width: 2),

                    borderRadius: BorderRadius.circular(5),
                  ),
                  width: 25,
                  height: 25,
                ),
                SizedBox(
                  width: SizeConfig.widthMultiplier! * 2,
                ),
                Text("Bal Mandal")
              ],
            ),
          ],
        ),
      ),
    );
  }
}
