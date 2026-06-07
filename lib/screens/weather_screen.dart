import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController cityController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Hava Durumu (Cubit)")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: cityController,
              decoration: const InputDecoration(
                labelText: "Sehir Girin (Orn: Izmir, Oslo)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            
            ElevatedButton(
              onPressed: () {
                context.read<WeatherCubit>().fetchWeather(cityController.text);
              },
              child: const Text("Hava Durumunu Getir"),
            ),
            const SizedBox(height: 32),

            BlocBuilder<WeatherCubit, WeatherState>(
              builder: (context, state) {
                if (state is WeatherInitial) {
                  return const Text("Hava durumunu ogrenmek için bir sehir girin.");
                } 
                else if (state is WeatherLoading) {
                  return const CircularProgressIndicator(); // Dönen tekerlek
                } 
                else if (state is WeatherLoaded) {
                  return Column(
                    children: [
                      Text(
                        "${state.cityName.toUpperCase()}",
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "${state.temperature}°C",
                        style: const TextStyle(fontSize: 48),
                      ),
                    ],
                  );
                } 
                else if (state is WeatherError) {
                  return Text(
                    state.message,
                    style: const TextStyle(color: Colors.red, fontSize: 16),
                  );
                }
                
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}