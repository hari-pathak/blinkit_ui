import 'package:blinkit_ui/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';


class Cartscreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 40),
          Stack(
            children: [
              Container(
                height: 190,
                width: double.infinity,
                color: Color(0XFFF7CB45),
                child: Column(
                  children: [
                    SizedBox(height: 30),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        UiHelper.customText(
                          text: "Blinkit in",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                          fontfamily: "bold",
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        SizedBox(width: 20),
                        UiHelper.customText(
                          text: "16 minutes",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 20,
                          fontfamily: "bold",
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        SizedBox(width: 20),
                        UiHelper.customText(
                          text: "HOME ",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                        ),

                        UiHelper.customText(
                          text: "- Hari Pathak, Bharatpur, Chitwan",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Positioned(
                right: 20,
                bottom: 100,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Colors.black, size: 20),
                ),
              ),

              Positioned(
                bottom: 30,
                left: 20,
                child: UiHelper.customTextField(controller: searchController),
              ),
            ],
          ),

          SizedBox(height: 20),

          UiHelper.customImage(img: "cart.png"),

          SizedBox(height: 20),

          UiHelper.customText(
            text: "Reordering will be easy",
            color: Color(0XFF000000),
            fontweight: FontWeight.bold,
            fontsize: 16,
            fontfamily: "bold",
          ),

          UiHelper.customText(
            text: "Items you order will show up here so you can buy",
            color: Color(0XFF000000),
            fontweight: FontWeight.normal,
            fontsize: 12,
          ),

          UiHelper.customText(
            text: "them again easily",
            color: Color(0XFF000000),
            fontweight: FontWeight.normal,
            fontsize: 12,
          ),

          SizedBox(height: 30),

          Row(
            children: [
              SizedBox(width: 20),
              UiHelper.customText(
                text: "Best Sellers",
                color: Color(0XFF000000),
                fontweight: FontWeight.bold,
                fontsize: 16,
                fontfamily: "bold",
              ),
            ],
          ),

          SizedBox(height: 20),

          Row(
            children: [
              SizedBox(width: 20),
              Stack(
                children: [
                  UiHelper.customImage(img: "milk.png"),
                  Padding(
                    padding: EdgeInsets.only(top: 98, left: 65),
                    child: UiHelper.customButton(() {}),
                  ),
                  UiHelper.customText(
                    text: "Amul Taaza Toned",
                    color: Colors.white,
                    fontweight: FontWeight.normal,
                    fontsize: 8,
                  ),
                ],
              ),

              SizedBox(width: 15),

              Stack(
                children: [
                  UiHelper.customImage(img: "potato.png"),
                  Padding(
                    padding: EdgeInsets.only(top: 98, left: 65),
                    child: UiHelper.customButton(() {}),
                  ),

                ],
              ),

              SizedBox(width: 15),

              Stack(
                children: [
                  UiHelper.customImage(img: "tomato.png"),
                  Padding(
                    padding: EdgeInsets.only(top: 98, left: 65),
                    child: UiHelper.customButton(() {}),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
