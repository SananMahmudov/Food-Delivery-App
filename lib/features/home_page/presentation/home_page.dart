import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/home_page/cubit/cubit/home_cubit.dart';
import 'package:food_app/features/home_page/cubit/cubit/home_state.dart';
import 'package:food_app/features/home_page/widgets/all_categories.dart';
import 'package:food_app/features/home_page/widgets/home_page_app_bar.dart';
import 'package:food_app/features/home_page/widgets/open_restaurants.dart';
import 'package:food_app/features/home_page/widgets/show_ad.dart';
import 'package:food_app/features/home_page/widgets/search_field.dart';
import 'package:food_app/shared/constants/app_texts.dart';
import 'package:food_app/shared/services/restaurant_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // 1. Инициализируем кубит и каскадно запускаем методы загрузки и рекламы
      create: (context) => HomeCubit(RestaurantService())
        ..loadHomeData()
        ..setupAd(),
      child: BlocListener<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state.adStatus == AdStatus.visible) {
            showAd(context);
          }
        },
        child: Scaffold(
          appBar: const HomePageAppBar(),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SafeArea(
              child: ListView(
                children: [
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Text(
                        AppTexts.heyHalal,
                        style: const TextStyle(fontSize: 16),
                      ),
                      Text(
                        AppTexts.goodAfternoon,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const SearchField(),
                  const SizedBox(height: 32),
                  const AllCategories(),
                  const SizedBox(height: 32),

                  // 2. Используем BlocBuilder для динамического отображения списка ресторанов
                  BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      // Если идет загрузка через Dio
                      if (state.restaurantStatus == RestaurantStatus.loading) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 40),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      // If an error occurs (e.g. timeout or network issue in Dio)
                      if (state.restaurantStatus == RestaurantStatus.error) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                            child: Column(
                              children: [
                                Text(
                                  state.restaurantErrorMessage,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(color: Colors.red),
                                ),
                                const SizedBox(height: 8),
                                ElevatedButton(
                                  onPressed: () =>
                                      context.read<HomeCubit>().loadHomeData(),
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      // Если статус success — передаем реальный массив ресторанов из стейта
                      if (state.restaurantStatus == RestaurantStatus.success) {
                        return OpenRestaurants(restaurants: state.restaurants);
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
