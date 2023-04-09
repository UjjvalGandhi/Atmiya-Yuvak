import 'dart:async';

import 'package:atmiyayuvak/global.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';


class TextFieldWidget extends StatelessWidget {
  final String? hintText;
  final IconData? prefixIconData;
  final IconData? suffixIconData;
  TextInputAction? inputAction = TextInputAction.next;
  bool? isEmail = false;
  bool? isPassword = false;
  bool? isPhone = false;
  bool? isFill = false;

  final bool? obscureText;
  Function(dynamic value)? onSaved;
  Function(dynamic value)? onChange;

  TextFieldWidget(
      {this.hintText,
      this.prefixIconData,
      this.suffixIconData,
      this.obscureText,
      this.onSaved,
      this.isPassword,
      this.isEmail,
      this.isPhone,
      this.onChange,
      this.isFill,
      this.inputAction});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: false,
      textInputAction: inputAction,
      obscureText: obscureText!,
      cursorColor: Global.themeColor,
      style: const TextStyle(
        fontSize: 14.0,
      ),
      decoration: InputDecoration(

        labelStyle: const TextStyle(color: Global.themeColor),
        focusColor: Global.themeColor,
        filled: isFill,
        enabledBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Global.themeColor),
        ),
        labelText: hintText,
        prefixIcon: Icon(
          prefixIconData,
          size: 18,
          color: Global.themeColor,
        ),
        suffixIcon: GestureDetector(
          onTap: () {
            //  model.isVisible = !model.isVisible;
          },
          child: Icon(
            suffixIconData,
            size: 18,
            color: Global.themeColor,
          ),
        ),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return Global.req;
        } else if (isEmail == true) {
          final bool isValid = EmailValidator.validate(value);
          if (!isValid) {
            return "Enter correct email.";
          }
        } else if (isPassword == true) {
          if (value.length <= 7) {
            return "Password Must be more than 8 characters.";
          }
        }
        return null;
      },
      onSaved: onSaved,
      onChanged: onChange,
    );
  }
}
