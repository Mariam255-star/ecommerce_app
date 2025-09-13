import 'package:ecommerce_app/core/functions/navigation.dart';
import 'package:ecommerce_app/core/utils/colors.dart';
import 'package:ecommerce_app/core/utils/text_style.dart';
import 'package:ecommerce_app/features/home/home_screen.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // الجزء العلوي للصورة
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: AppColor.primarycolor,
              child: Center(
                child: Image.asset(
                  'assets/images/first.png',
                  fit: BoxFit.contain,
                  height: 200,
                ),
              ),
            ),
          ),

          // الجزء السفلي للنصوص والزرار
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColor.whitecolor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Get The Freshest Fruit Salad Combo',
                    textAlign: TextAlign.center,
                    style: TextStyless.titleStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColor.fontcolor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'We deliver the best and freshest fruit salad in town. Order for a combo today!!!',
                    textAlign: TextAlign.center,
                    style: TextStyless.smallStyle(
                      fontSize: 16,
                      color: AppColor.fontcolor,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        pushTo(context, const HomeScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primarycolor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Let’s Continue',
                        style: TextStyless.smallStyle(
                          fontSize: 18,
                          color: AppColor.whitecolor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
