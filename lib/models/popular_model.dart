import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PopularModel {
  String name;
  String imagePath;
  String level;
  String duration;
  String calorie;
  Color boxColor;
  Icon icon;
  bool viewSelection;

  PopularModel(
      {required this.calorie, required this.duration, required this.level, required this.imagePath, required this.name, required this.icon, required this.viewSelection, required this.boxColor});

  static List<PopularModel> getPopulars() {
    List<PopularModel> populars = [];

    populars.add(
        PopularModel(
            name: "Honey Pancake",
            level: 'Easy',
            duration: '20mins',
            calorie: '100cal',
            viewSelection: true,
            imagePath: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEnyksdZvchWk1CW4yrImBLHTwe0TxgMoE3g&s',
            icon: Icon(Icons.keyboard_arrow_right_sharp,color: Colors.black26,),
            boxColor: Color(0xffC588F2))
    );

    populars.add(
        PopularModel(
            name: "Italian Pizza",
            level: 'Medium',
            duration: '30mins',
            calorie: '300cal',
            viewSelection: false,
            imagePath: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEnyksdZvchWk1CW4yrImBLHTwe0TxgMoE3g&s',
            icon: Icon(Icons.keyboard_arrow_right_sharp, color: Colors.black26,),
            boxColor: Color(0xff92A3FD))
    );


    return populars;
  }

}
