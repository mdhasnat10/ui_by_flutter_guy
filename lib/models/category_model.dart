import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';

class CategoryModel {
  String name;
  String imagePath;
  Color boxColor;

  CategoryModel({required this.name, required this.boxColor, required this.imagePath});

  static List<CategoryModel> getCategories(){
    List<CategoryModel> categories = [];
    
    categories.add(
      CategoryModel(
          name: "Salad",
          boxColor: Color(0xff92A3FD),
          imagePath: 'https://static.vecteezy.com/system/resources/previews/027/276/920/non_2x/plates-icon-in-illustration-vector.jpg')
    );

    categories.add(
        CategoryModel(
            name: "Cake",
            boxColor: Color(0xffC588F2),
            imagePath: 'https://cdn-icons-png.flaticon.com/512/6213/6213218.png')
    );

    categories.add(
        CategoryModel(
            name: "Pie",
            boxColor: Color(0xff92A3FD),
            imagePath: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR13TyLwjZi7Hv6n0TriRBxBTHitIngiNpLCQ&s')
    );

    categories.add(
        CategoryModel(
            name: "Pizza",
            boxColor: Color(0xffC588F2),
            imagePath: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-A7G1kU5L3jLaqrRLHxfySdGYo9Lv_CgwMA&s')
    );


    
    return categories;
  }
}