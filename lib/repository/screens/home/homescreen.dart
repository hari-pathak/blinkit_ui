import 'package:blinkit_ui/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();

  var data = [
    {"img": "image50.png", "text": "Lights, Doyas \n & Candles"},
    {"img": "image51.png", "text": "Diwali \n Gifts"},
    {"img": "image52.png", "text": "Appliances \n& Gadgets"},
    {"img": "image53.png", "text": "Home \n& Living"},
  ];

  var category = [
    {
      "img": "image54.png",
      "text": "Golden Glass \n Candel ",
    },
    {"img": "image57.png", "text": "Royal Gulab Jamun \n & Gadgets"},
    {"img": "image63.png", "text": "Bikaji Bhujiya\n Bhujiya"},
  ];

  var groceryKitchen = [
    {"img": "image41.png", "text": "Vegetables & \nFruits"},
    {"img": "image42.png", "text": "Atta, Dal & \nRice"},
    {"img": "image43.png", "text": "Oil, Ghee & \nMasala"},
    {"img": "image44.png", "text": "Dairy, Bread & \nMilk"},
    {"img": "image45.png", "text": "Biscuits & \nBakery"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // Wrap the entire content in SingleChildScrollView
        child: Column(
          children: [
            SizedBox(height: 40),
            Stack(
              children: [
                Container(
                  height: 190,
                  width: double.infinity,
                  color: Color(0XFFEC0505),
                  child: Column(
                    children: [
                      SizedBox(height: 30),
                      Row(
                        children: [
                          SizedBox(width: 20),
                          UiHelper.customText(
                            text: "Blinkit in",
                            color: Colors.white,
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
                            color: Colors.white,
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
                            color: Colors.white,
                            fontweight: FontWeight.bold,
                            fontsize: 14,
                          ),
                          UiHelper.customText(
                            text: "- Hari Pathak, Bharatpur, Chitwan",
                            color: Colors.white,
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
                    backgroundColor: Colors.black,
                    child: Icon(Icons.person, color: Colors.white, size: 20),
                  ),
                ),
                Positioned(
                  bottom: 30,
                  left: 20,
                  child: UiHelper.customTextField(controller: searchController),
                ),
              ],
            ),
            Container(height: 2, width: double.infinity, color: Colors.white),
            Container(
              height: 196,
              width: double.infinity,
              color: Color(0XFFEC0505),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      UiHelper.customImage(img: "image60.png"),
                      UiHelper.customImage(img: "image55.png"),
                      UiHelper.customText(
                        text: "Mega Dewali Sale",
                        color: Colors.white,
                        fontweight: FontWeight.bold,
                        fontsize: 20,
                      ),
                      UiHelper.customImage(img: "image55.png"),
                      UiHelper.customImage(img: "image61.png"),
                    ],
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: ListView.builder(
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 108,
                              width: 86,
                              decoration: BoxDecoration(
                                color: Color(0XFFEAD3D3),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  UiHelper.customText(
                                    text: data[index]["text"].toString(),
                                    color: Colors.black,
                                    fontweight: FontWeight.bold,
                                    fontsize: 10,
                                  ),
                                  UiHelper.customImage(
                                    img: data[index]["img"].toString(),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        itemCount: data.length,
                        scrollDirection: Axis.horizontal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Category Section
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                children: [
                  UiHelper.customText(
                    text: "Categories",
                    color: Colors.black,
                    fontweight: FontWeight.bold,
                    fontsize: 18,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: category.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          height: 200,
                          width: 120,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              UiHelper.customImage(
                                img: category[index]["img"].toString(),
                              ),
                              SizedBox(height: 10),

                              UiHelper.customText(

                                text: category[index]["text"].toString(),
                                color: Colors.black,
                                fontweight: FontWeight.bold,
                                fontsize: 9,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Grocery & Kitchen Section
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                children: [
                  UiHelper.customText(
                    text: "Grocery & Kitchen",
                    color: Colors.black,
                    fontweight: FontWeight.bold,
                    fontsize: 18,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: groceryKitchen.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          height: 130,
                          width: 120,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              UiHelper.customImage(
                                img: groceryKitchen[index]["img"].toString(),
                              ),
                              SizedBox(height: 8),
                              UiHelper.customText(
                                text: groceryKitchen[index]["text"].toString(),
                                color: Colors.black,
                                fontweight: FontWeight.bold,
                                fontsize: 12,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20), // Add some bottom padding
          ],
        ),
      ),
    );
  }
}
