import 'package:flutter/material.dart';

class CustomContactWidget extends StatelessWidget {
  String name;
  String phone;
  bool isVisibale;

  CustomContactWidget(
      {required this.name, required this.phone, required this.isVisibale});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisibale,
      child: Container(
        width: double.infinity,
        height: 110,
        padding: EdgeInsets.only(top: 20, bottom: 20, left: 40),
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(40)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: Text(
              name,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.w600),
            )),
            Expanded(
                child: Text(
              phone,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.w600),
            )),
          ],
        ),
      ),
    );
  }
}
