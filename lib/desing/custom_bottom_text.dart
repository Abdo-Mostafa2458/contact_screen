import 'package:flutter/material.dart';

typedef bottomFun = void Function();

class CustomBottomText extends StatelessWidget {
  String textBottom;
  Color colorBottom;
  bottomFun onClicked;

  CustomBottomText(
      {required this.textBottom,
      required this.colorBottom,
      required this.onClicked});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          onClicked.call();
        },
        child: Container(
          height: 50,
          margin: EdgeInsets.symmetric(horizontal: 2),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colorBottom,
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          child: Text(
            textBottom,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
        ),
      ),
    );
  }
}
