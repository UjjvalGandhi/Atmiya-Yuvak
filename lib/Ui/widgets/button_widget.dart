import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:atmiyayuvak/global.dart';

class ButtonWidget extends StatelessWidget {
  final String? title;
  final bool? hasBorder;
  final bool? isBadges;
  final Function()? press;
  final Color? color;

  ButtonWidget({
    @required this.title,
    @required this.hasBorder,
    @required this.press,
    @required this.color,
    this.isBadges = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Ink(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
          border: hasBorder!
              ? Border.all(
                  color: Global.themeColor,
                  width: 1.0,
                )
              : Border.fromBorderSide(BorderSide.none),
        ),
        child: InkWell(
          onTap: press,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 60.0,
            child: Center(
              child: Text(
                title!,
                style: TextStyle(
                  letterSpacing: 1,
                  color: hasBorder! ? Global.themeColor : Global.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.0,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
