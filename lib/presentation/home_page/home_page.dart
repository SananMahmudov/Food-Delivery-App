import 'package:flutter/material.dart';
import 'package:food_app/presentation/home_page/widgets/all_categories.dart';
import 'package:food_app/presentation/home_page/widgets/home_page_app_bar.dart';
import 'package:food_app/presentation/home_page/widgets/open_restaurants.dart';
import 'package:food_app/presentation/home_page/widgets/search_field.dart';
import 'package:food_app/core/constants/app_texts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomePageAppBar(
        
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SafeArea(
          child: ListView(
            children: [
              SizedBox(height: 24),
              Row(
                children: [
                  Text(AppTexts.heyHalal, style: TextStyle(fontSize: 16)),
                  Text(
                    AppTexts.goodAfternoon,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              SizedBox(height: 16),
              SearchField(),
              SizedBox(height: 32),
              AllCategories(),
              SizedBox(height: 32),
              OpenRestaurants(),
            ],
          ),
        ),
      ),
    );
  }
}
