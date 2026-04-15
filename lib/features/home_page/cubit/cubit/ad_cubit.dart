import 'package:bloc/bloc.dart';

part 'ad_state.dart';

class AdCubit extends Cubit<AdState> {
  AdCubit() : super(AdInitial());

  void setupAd() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!isClosed) {
      emit(AdVisible());
    }
  }

  void closeAd() {
    emit(AdHidden());
  }
}
