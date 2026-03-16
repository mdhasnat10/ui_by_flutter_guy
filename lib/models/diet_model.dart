import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';

class DietModel {
  String name;
  String imagePath;
  String level;
  String duration;
  String calorie;
  Color boxColor;
  bool viewSelection;

  DietModel({required this.name, required this.level, required this.imagePath, required this.calorie, required this.duration, required this.viewSelection, required this.boxColor});

  static List<DietModel> getDiets(){
    List<DietModel> diets = [];

    diets.add(
       DietModel(
            name: "Honey Pancake",
            level: 'Easy',
            duration: '20mins',
            calorie: '100cal',
            viewSelection: true,
            boxColor: Color(0xff92A3FD),
            imagePath: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEnyksdZvchWk1CW4yrImBLHTwe0TxgMoE3g&s')
    );

    diets.add(
       DietModel(
            name: "Pizza",
            level: 'Medium',
            duration: '40mins',
            calorie: '100cal',
            viewSelection: false,
            boxColor: Color(0xffC588F2),
            imagePath: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTb29O88iOjuzLO5smC_R0_umbxuDF374gn-g&s')
    );







    return diets;
  }
}