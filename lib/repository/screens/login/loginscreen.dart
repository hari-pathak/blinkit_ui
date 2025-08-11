import 'package:blinkit_ui/repository/screens/buttonnav/bottomnavscreen.dart';
import 'package:blinkit_ui/repository/widgets/uihelper.dart';

import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            UiHelper.customImage(img: "blinkit_onboarding_screen.png"),
            SizedBox(height: 5),
            UiHelper.customImage(img: "image10.png"),
            SizedBox(height: 5),
            UiHelper.customText(
              text: "Nepal's last minute app",
              color: Color(0XFF000000),
              fontweight: FontWeight.bold,
              fontsize: 20,
              fontfamily: "bold",
            ),
            SizedBox(height: 5),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Container(
                height: 200,
                width: 350,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0XFFFFFFFF),
                ),

                child: Column(
                  children: [
                    SizedBox(height: 20),
                    UiHelper.customText(
                      text: 'Hari',
                      color: Color(0XFF000000),
                      fontweight: FontWeight.normal,
                      fontsize: 14,
                    ),

                    SizedBox(height: 5),
                    UiHelper.customText(
                      text: "9865008822",
                      color: Color(0XFF000000),
                      fontweight: FontWeight.bold,
                      fontsize: 14,
                      fontfamily: "bold",
                    ),

                    SizedBox(height: 20),
                    SizedBox(
                      height: 48,
                      width: 295,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0XFFE23744),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BottomNavScreen(),
                            ),
                          );
                        },
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              UiHelper.customText(
                                text: 'Login with',
                                color: Color(0XFFFFFFFF),
                                fontweight: FontWeight.bold,
                                fontsize: 16,
                              ),

                              SizedBox(width: 10),

                              UiHelper.customImage(img: "image9.png"),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 5),
                    UiHelper.customText(
                      text:
                          "Access your saved address from Zomato automatically!",
                      color: Color(0XFF9C9C9C),
                      fontweight: FontWeight.normal,
                      fontsize: 10,
                    ),

                    SizedBox(height: 10),

                    UiHelper.customText(
                      text: "or login with phone number",
                      color: Color(0XFF269237),
                      fontweight: FontWeight.normal,
                      fontsize: 14,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
