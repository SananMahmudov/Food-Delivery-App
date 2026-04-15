import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/home_page/cubit/cubit/ad_cubit.dart';
import 'package:food_app/features/home_page/widgets/all_categories.dart';
import 'package:food_app/features/home_page/widgets/home_page_app_bar.dart';
import 'package:food_app/features/home_page/widgets/open_restaurants.dart';
import 'package:food_app/features/home_page/widgets/show_ad.dart';
import 'package:food_app/features/home_page/widgets/search_field.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdCubit()..setupAd(),
      child: BlocListener<AdCubit, AdState>(
        listener: (context, state) {
          if (state is AdVisible) {
            showAd(context);
          }
        },
        child: Scaffold(
          appBar: HomePageAppBar(),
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
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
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
        ),
      ),
    );
  }
}
