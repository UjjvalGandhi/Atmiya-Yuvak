import 'package:atmiyayuvak/global.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget {
  double? fontSize;
  double? letterSpacing;
  bool? isDrawer;
  BuildContext? context;
  String? title;
  bool? isActions;
  List<Widget>? Actions;

  GlobalKey<ScaffoldState>? scaffoldKey;

  // Function(void)? onPressed;
  final VoidCallback? onPressed;

  AppBarWidget(
      {this.title, this.isDrawer, this.context, this.fontSize, this.letterSpacing, this.scaffoldKey, this.onPressed, this.isActions,this.Actions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: Text(
        title!,
        style: TextStyle(
          overflow: TextOverflow.ellipsis,
          fontSize: fontSize ?? 20,
          letterSpacing: letterSpacing ?? 1,
        ),
      ),
      actions: isActions?? false ? Actions : [],
      leading: isDrawer!
          ? IconButton(
              splashRadius: 20,
              onPressed: onPressed,
              icon: Icon(Icons.menu),
            )
          : Container(
              child: IconButton(
              splashRadius: 20,
              onPressed: onPressed,
              icon: Icon(
                Icons.keyboard_arrow_left,
                color: Colors.white,
                size: 28,
              ),
            )),
    );
  }
}
