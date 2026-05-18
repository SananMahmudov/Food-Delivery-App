import 'package:food_app/shared/models/restaurant_model.dart';


// Перечисления (Enums) для удобного отслеживания статусов
enum RestaurantStatus { initial, loading, success, error }
enum AdStatus { initial, visible, hidden }

class HomeState {
  // Состояния ресторанов
  final RestaurantStatus restaurantStatus;
  final List<Restaurant> restaurants;
  final String restaurantErrorMessage;

  // Состояния рекламы
  final AdStatus adStatus;

  HomeState({
    required this.restaurantStatus,
    required this.restaurants,
    required this.restaurantErrorMessage,
    required this.adStatus,
  });

  // Начальное состояние экрана
  factory HomeState.initial() {
    return HomeState(
      restaurantStatus: RestaurantStatus.initial,
      restaurants: [],
      restaurantErrorMessage: '',
      adStatus: AdStatus.initial,
    );
  }

  // Метод copyWith позволяет обновлять только одно поле, не трогая остальные
  HomeState copyWith({
    RestaurantStatus? restaurantStatus,
    List<Restaurant>? restaurants,
    String? restaurantErrorMessage,
    AdStatus? adStatus,
  }) {
    return HomeState(
      restaurantStatus: restaurantStatus ?? this.restaurantStatus,
      restaurants: restaurants ?? this.restaurants,
      restaurantErrorMessage: restaurantErrorMessage ?? this.restaurantErrorMessage,
      adStatus: adStatus ?? this.adStatus,
    );
  }
}