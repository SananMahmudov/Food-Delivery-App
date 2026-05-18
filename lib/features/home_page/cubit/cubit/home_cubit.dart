import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/shared/services/restaurant_service.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final RestaurantService _restaurantService;

  HomeCubit(this._restaurantService) : super(HomeState.initial());

  Future<void> loadHomeData() async {
    emit(state.copyWith(restaurantStatus: RestaurantStatus.loading));
    
    try {
      final list = await _restaurantService.fetchRestaurants();
      emit(state.copyWith(
        restaurantStatus: RestaurantStatus.success,
        restaurants: list,
      ));
    } catch (e) {
      emit(state.copyWith(
        restaurantStatus: RestaurantStatus.error,
        restaurantErrorMessage: e.toString(),
      ));
    }
  }

  void setupAd() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!isClosed) {
      emit(state.copyWith(adStatus: AdStatus.visible));
    }
  }

  void closeAd() {
    emit(state.copyWith(adStatus: AdStatus.hidden));
  }
}