import 'package:blinkit_ui/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Categoryscreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> groceryKitchen = [
    {"img": "image41.png", "text": "Vegetables & \nFruits"},
    {"img": "image42.png", "text": "Atta, Dal & \nRice"},
    {"img": "image43.png", "text": "Oil, Ghee & \nMasala"},
    {"img": "image44.png", "text": "Dairy, Bread & \nMilk"},
    {"img": "image45.png", "text": "Biscuits & \nBakery"},
  ];

  final List<Map<String, String>> secondGrocery = [
    {"img": "image21.png", "text": "Dry Fruits &\n Cereals"},
    {"img": "image22.png", "text": "Kitchen &\n Appliances"},
    {"img": "image23.png", "text": "Tea & \nCoffee"},
    {"img": "image24.png", "text": "Ice Cream & \nmuch more"},
    {"img": "image25.png", "text": "Noodles & \nPacket Food"},
  ];

  final List<Map<String, String>> snacksandDrinks = [
    {"img": "image31.png", "text": "Chips &\n Namkeens"},
    {"img": "image32.png", "text": "Sweets &\n Chocolates"},
    {"img": "image33.png", "text": "Drinks &\n Juices"},
    {"img": "image34.png", "text": "Sauces &\n Spreads"},
    {"img": "image35.png", "text": "Beauty &\n Cosmetics"}
  ];

  final List<Map<String, String>> houseHold = [
    {"img": "image36.png", "text": ""},
    {"img": "image37.png", "text": ""},
    {"img": "image38.png", "text": ""},
    {"img": "image39.png", "text": ""},
    {"img": "image40.png", "text": ""},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 40),
          // Header Section
          Stack(
            children: [
              Container(
                height: 160,
                width: double.infinity,
                color: const Color(0XFFF7CB45),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UiHelper.customText(
                        text: "Blinkit in",
                        color: const Color(0XFF000000),
                        fontweight: FontWeight.bold,
                        fontsize: 14,
                        fontfamily: "bold",
                      ),
                      UiHelper.customText(
                        text: "16 minutes",
                        color: const Color(0XFF000000),
                        fontweight: FontWeight.bold,
                        fontsize: 20,
                        fontfamily: "bold",
                      ),
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: "HOME ",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            TextSpan(
                              text: "- Hari Pathak, Bharatpur, Chitwan",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                right: 20,
                top: 20,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Colors.black, size: 20),
                ),
              ),
              Positioned(
                bottom: 8,
                left: 20,
                right: 20,
                child: UiHelper.customTextField(controller: searchController),
              ),
            ],
          ),

          SizedBox(height: 10,),

          // Categories Sections
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategorySection("Grocery & Kitchen", groceryKitchen),
                  _buildCategorySection("More Grocery Items", secondGrocery),
                  _buildCategorySection("Snacks & Drinks", snacksandDrinks),
                  _buildHouseholdSection(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(String title, List<Map<String, String>> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: UiHelper.customText(
              text: title,
              color: Colors.black,
              fontweight: FontWeight.bold,
              fontsize: 14,
              fontfamily: "bold",
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 120,
            child: ListView.builder(
              padding: const EdgeInsets.only(left: 20),
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 15.0),
                  child: Column(
                    children: [
                      Container(
                        height: 78,
                        width: 71,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0XFFD9EBEB),
                        ),
                        child: UiHelper.customImage(
                          img: items[index]["img"]!,
                        ),
                      ),
                      const SizedBox(height: 5),
                      if (items[index]["text"]!.isNotEmpty)
                        Text(
                          items[index]["text"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHouseholdSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: UiHelper.customText(
              text: "Household Essentials",
              color: Colors.black,
              fontweight: FontWeight.bold,
              fontsize: 14,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 90, // Slightly smaller height since there's no text
            child: ListView.builder(
              padding: const EdgeInsets.only(left: 20),
              scrollDirection: Axis.horizontal,
              itemCount: houseHold.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 15.0),
                  child: Container(
                    height: 78,
                    width: 71,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color(0XFFD9EBEB),
                    ),
                    child: UiHelper.customImage(
                      img: houseHold[index]["img"]!,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}