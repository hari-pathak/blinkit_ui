import 'package:blinkit_ui/repository/screens/cart/cartscreen.dart';
import 'package:blinkit_ui/repository/screens/category/categoryscreen.dart';
import 'package:blinkit_ui/repository/screens/home/homescreen.dart';
import 'package:blinkit_ui/repository/screens/print/printscreen.dart';
import 'package:blinkit_ui/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class BottomNavScreen extends StatefulWidget {
  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int currentIndex = 0;

  List<Widget> pages = [
    Homescreen(),
    Cartscreen(),
    Categoryscreen(),
    Printscreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex,
      children: pages, //now pages will show
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: UiHelper.customImage(img: 'home1.png'),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: UiHelper.customImage(img: 'shopping_bag1.png'),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: UiHelper.customImage(img: 'category1.png'),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: UiHelper.customImage(img: 'printer1.png'),
            label: "Print",
          ),
        ], type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex, onTap: (index){
          setState(() {
            currentIndex = index;
          });

      },
      ),
    );
  }
}
