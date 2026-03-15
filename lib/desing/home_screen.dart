import 'package:contact_assign/desing/custom_bottom_text.dart';
import 'package:contact_assign/desing/custom_contact_widget.dart';
import 'package:contact_assign/desing/custom_text_feild.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  List<bool> visiable = [false, false, false];

  // bool visiable_Item_1=false;
  // bool visiable_Item_2=false;
  // bool visiable_Item_3=false;
  List<String> name = ['', '', ''];
  List<String> phone = ['', '', ''];

  // String name_1='a';
  // String name_2='a';
  // String name_3='a';
  // String phone_1='a';
  // String phone_2='a';
  // String phone_3='a';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Contacts Screen",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        shadowColor: Colors.black,
        elevation: 10,
      ),
      backgroundColor: Colors.white60,
      body: Column(
        children: [
          CustomTextFeild(
            hintText: "Enter Your Name Here",
            iconTextField: Icons.edit,
            controller: nameController,
            keyboardType: TextInputType.name,
          ),
          CustomTextFeild(
              hintText: "Enter Your phone Here",
              iconTextField: Icons.phone,
              controller: phoneController,
              keyboardType: TextInputType.phone),
          SizedBox(
            height: 40,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                CustomBottomText(
                  textBottom: "Add",
                  colorBottom: Colors.blue,
                  onClicked: add,
                ),
                CustomBottomText(
                  textBottom: "Delete",
                  colorBottom: Colors.red,
                  onClicked: delete,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40,
          ),
          Column(
            children: [
              CustomContactWidget(
                name: "Name : ${name[0]}",
                phone: "Phone: ${phone[0]}",
                isVisibale: visiable[0],
              ),
              CustomContactWidget(
                  name: "Name : ${name[1]}",
                  phone: "Phone: ${phone[1]}",
                  isVisibale: visiable[1]),
              CustomContactWidget(
                  name: "Name : ${name[2]}",
                  phone: "Phone: ${phone[2]}",
                  isVisibale: visiable[2]),
            ],
          )
        ],
      ),
    );
  }

  int increment = 0;

  void add() {
    increment++;
    checkVaild();
    print("add");
    if (increment == 1) {
      // visiable_Item_1=true;
      // name_1=nameController.text;
      // phone_1=phoneController.text;
      visiable[0] = true;
      name[0] = nameController.text;
      phone[0] = phoneController.text;
    } else if (increment == 2) {
      // visiable_Item_2=true;
      // name_2=nameController.text;
      // phone_2=phoneController.text;
      visiable[1] = true;
      name[1] = nameController.text;
      phone[1] = phoneController.text;
    } else if (increment == 3) {
      visiable[2] = true;
      // name_3=nameController.text;
      // phone_3=phoneController.text;
      name[2] = nameController.text;
      phone[2] = phoneController.text;
    } else {
      print("over contact");
    }
    if (increment > 3) {
      increment = 3;
    }

    setState(() {
      print('increment :$increment');
    });
  }

  void delete() {
    print('increment in delete = $increment');
    increment--;

    if (increment == 2) {
      visiable[2] = false;
    } else if (increment == 1) {
      visiable[1] = false;
    } else if (increment == 0) {
      visiable[0] = false;
    } else {
      print('no item any more');
    }
    if (increment < 0) {
      increment = 0;
    }
    setState(() {});
  }

  void checkVaild() {
    if (nameController.text.isEmpty && phoneController.text.isEmpty) {
      print("the text is empty");
    }
  }
}
