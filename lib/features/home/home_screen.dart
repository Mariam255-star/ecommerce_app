import 'package:ecommerce_app/core/functions/navigation.dart';
import 'package:ecommerce_app/core/utils/colors.dart';
import 'package:ecommerce_app/core/utils/text_style.dart';
import 'package:ecommerce_app/features/home/product_details_screen.dart';
import 'package:ecommerce_app/features/widgets/combo_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // عدد التابات
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColor.whitecolor,
          elevation: 0,
          leading: Icon(
            Icons.menu,
            color: AppColor.fontcolor,
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Icon(
                Icons.shopping_basket,
                color: AppColor.primarycolor,
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello Tony, What fruit salad combo do you want today?',
                style: TextStyless.bodyStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColor.fontcolor,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColor.graycolor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: AppColor.fontcolor),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search for fruit salad combos',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Icon(Icons.tune, color: AppColor.primarycolor),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Recommended Combo',
                style: TextStyless.titleStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ComboCard(
                      title: "Honey lime combo",
                      price: "₦ 2,000",
                      imagePath: "assets/images/1.png",
                      onTap: () {
                        pushTo(context, const ProductDetails(title: "Honey lime combo",
              price: "₦ 2,000",
              imagePath: "assets/images/1.png",));
                      },
                    ),
                    ComboCard(
                      title: "Berry mango combo",
                      price: "₦ 8,000",
                      imagePath: "assets/images/2.png",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // التابات
              TabBar(
                labelColor: AppColor.primarycolor,
                unselectedLabelColor: Colors.grey,
                isScrollable: true,
                indicatorColor: AppColor.primarycolor,
                tabs: const [
                  Tab(text: "Hottest"),
                  Tab(text: "Popular"),
                  Tab(text: "New combo"),
                  Tab(text: "Top"),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TabBarView(
                  children: [
                    // Hottest
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      children: const [
                        ComboCard(
                          title: "Quinoa fruit salad",
                          price: "₦ 10,000",
                          imagePath: "assets/images/3.png",
                        ),
                        ComboCard(
                          title: "Tropical fruit salad",
                          price: "₦ 10,000",
                          imagePath: "assets/images/4.png",
                        ),
                      ],
                    ),
                    // Popular
                    Center(child: Text("Popular items")),
                    // New combo
                    Center(child: Text("New combos")),
                    // Top
                    Center(child: Text("Top items")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 