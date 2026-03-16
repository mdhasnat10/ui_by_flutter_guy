import 'package:flutter/material.dart';
import 'package:ui_by_flutter_guy/models/category_model.dart';

import '../models/diet_model.dart';
import '../models/popular_model.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  List<CategoryModel> categories = [];
  List<DietModel> diets = [];
  List<PopularModel> populars = [];

  void _getCategory() {
    categories = CategoryModel.getCategories();
  }

  void _getDiets() {
    diets = DietModel.getDiets();
  }

  void _getPopulars() {
    populars = PopularModel.getPopulars();
  }

  void _getInitialInfo() {
    categories = CategoryModel.getCategories();
    diets = DietModel.getDiets();
    populars = PopularModel.getPopulars();
  }

  @override
  Widget build(BuildContext context) {
    _getInitialInfo();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            _searchField(),
            SizedBox(height: 20),
            _categorySection(),
            SizedBox(height: 20),
            _dietsSection(),
            SizedBox(height: 20),
            _popularSection(),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Column _popularSection() {
    return Column(
            crossAxisAlignment: .start,
            // mainAxisAlignment: .center,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  'Popular',
                  style: TextStyle(fontSize: 25, fontWeight: .bold),
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20),
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 25),
                  itemCount: populars.length,
                  shrinkWrap: true,
                  // padding: EdgeInsets.only(left: 20, right: 20),
                  itemBuilder: (context, index) {
                    return Container(
                      height: 90,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: populars[index].viewSelection ? Colors.black.withOpacity(0.1) : Colors.transparent,
                            offset: Offset(0, 10),
                            blurRadius: 40,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Image.network(populars[index].imagePath),
                          ),
                          Column(
                            mainAxisAlignment: .center,
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                populars[index].name,
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                populars[index].level +
                                    ' | ' +
                                    populars[index].duration +
                                    ' | ' +
                                    populars[index].calorie,
                                style: TextStyle(
                                  color: Colors.black26,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Container(
                            height: 30,
                            width: 30,

                            decoration: BoxDecoration(
                              // color: Colors.purple,
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: 2,
                                color: Colors.black26,
                              ),
                            ),
                            child: populars[index].icon,
                          ),
                          SizedBox(width: 20),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
  }

  Column _dietsSection() {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Padding(
          padding: EdgeInsetsGeometry.only(left: 20),
          child: Text(
            'Recommandation\nfor Diet',
            style: TextStyle(fontSize: 25, fontWeight: .bold),
          ),
        ),
        SizedBox(height: 15),
        Container(
          // color: Colors.blue,
          height: 240,
          child: ListView.separated(
            itemBuilder: (context, index) {
              return Container(
                width: 240,
                decoration: BoxDecoration(
                  color: diets[index].boxColor.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: .spaceEvenly,
                  children: [
                    Container(
                      clipBehavior: Clip.antiAlias,
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Image.network(
                          diets[index].imagePath,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          diets[index].name,
                          style: TextStyle(
                            fontWeight: .bold,
                            color: Colors.black,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          diets[index].level +
                              ' | ' +
                              diets[index].duration +
                              ' | ' +
                              diets[index].calorie,
                          style: TextStyle(
                            color: Colors.black26,
                            fontWeight: .w500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 40,
                      width: 110,
                      child: Center(
                        child: Text(
                          'View',
                          style: TextStyle(
                            color: diets[index].viewSelection
                                ? Colors.white
                                : Colors.black26,
                            fontWeight: .w700,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            diets[index].viewSelection
                                ? Color(0xff9DCEFF)
                                : Colors.transparent,
                            diets[index].viewSelection
                                ? Color(0xff92A3FD)
                                : Colors.transparent,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ],
                ),
              );
            },
            padding: EdgeInsets.only(left: 20, right: 20),
            separatorBuilder: (context, index) => SizedBox(width: 25),
            scrollDirection: Axis.horizontal,
            itemCount: diets.length,
          ),
        ),
      ],
    );
  }

  Column _categorySection() {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            'Category',
            style: TextStyle(fontSize: 25, fontWeight: .bold),
          ),
        ),
        SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Container(
            height: 120,
            // color: Colors.green,
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(width: 25),
              itemCount: categories.length,
              scrollDirection: Axis.horizontal,

              itemBuilder: (context, index) {
                return Container(
                  width: 100,
                  decoration: BoxDecoration(
                    color: categories[index].boxColor.withOpacity(.3),
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Column(
                    mainAxisAlignment: .spaceEvenly,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image.network(categories[index].imagePath),
                        ),
                      ),
                      Text(
                        categories[index].name,
                        style: TextStyle(
                          fontWeight: .bold,
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

Container _searchField() {
  return Container(
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Color(0xff1D1617).withOpacity(0.11),
          blurRadius: 40,
          spreadRadius: 0.0,
        ),
      ],
    ),
    margin: EdgeInsets.only(top: 40, bottom: 0, left: 20, right: 20),
    child: TextField(
      decoration: InputDecoration(
        hintText: 'Search Pancake',
        hintStyle: TextStyle(color: Colors.black12),
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        prefixIcon: IconButton(
          onPressed: () {},
          icon: Icon(Icons.search, color: Colors.black12, size: 30),
        ),
        suffixIcon: Container(
          width: 100,
          child: IntrinsicHeight(
            child: Row(
              mainAxisAlignment: .end,
              children: [
                VerticalDivider(
                  endIndent: 10,
                  indent: 10,
                  color: Colors.black12,
                  thickness: 0.1,
                ),

                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.filter_list,
                    color: Colors.black12,
                    size: 30,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

AppBar appBar() {
  return AppBar(
    backgroundColor: Colors.white,
    // backgroundColor: Colors.blue,
    title: Text(
      'Breakfast',
      style: TextStyle(color: Colors.black, fontWeight: .bold, fontSize: 20),
    ),
    centerTitle: true,
    leading: GestureDetector(
      onTap: () {},
      child: Container(
        margin: EdgeInsets.all(10),
        child: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios, size: 20),
        ),
        decoration: BoxDecoration(
          color: Color(0xffF7F8F8),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
    actions: [
      GestureDetector(
        onTap: () {},
        child: Container(
          width: 35,
          margin: EdgeInsets.all(10),
          child: IconButton(onPressed: () {}, icon: Icon(Icons.menu, size: 20)),
          decoration: BoxDecoration(
            color: Color(0xffF7F8F8),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    ],
  );
}
