import 'package:flutter_bloc/flutter_bloc.dart';
import 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  
  WeatherCubit() : super(WeatherInitial());

  Future<void> fetchWeather(String cityName) async {
    try {
      emit(WeatherLoading());

      await Future.delayed(const Duration(seconds: 2));

      if (cityName.trim().isEmpty) {
        emit(WeatherError("Lutfen gecerli bir sehir girin!"));
        return;
      }

      double simulatedTemp = 24.5; 
      
      if (cityName.toLowerCase() == "izmir") {
        simulatedTemp = 32.0; 
      } else if (cityName.toLowerCase() == "oslo") {
        simulatedTemp = -5.0;
      }

      emit(WeatherLoaded(cityName, simulatedTemp));

    } catch (e) {
      emit(WeatherError("Hava durumu alinirken sistemsel bir hata olustu."));
    }
  }
}