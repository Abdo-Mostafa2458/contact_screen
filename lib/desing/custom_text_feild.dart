import 'package:flutter/material.dart';

class CustomTextFeild extends StatelessWidget {
  String hintText;
  IconData iconTextField;
  TextEditingController controller;
  TextInputType keyboardType;

  CustomTextFeild(
      {required this.hintText,
      required this.iconTextField,
      required this.controller,
      required this.keyboardType});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 22, right: 12, left: 12),
      child: TextField(
        keyboardAppearance: Brightness.light,
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(color: Colors.black),
        showCursor: true,
        cursorColor: Colors.black,
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(fontWeight: FontWeight.w900),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(60)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(60)),
            fillColor: Colors.white,
            filled: true,
            suffixIcon: Icon(
              iconTextField,
              color: Colors.blueAccent,
            )),
      ),
    );
  }
}
