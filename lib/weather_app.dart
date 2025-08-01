// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:weather_app/additional_info.dart';
import 'row_card.dart';

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  late Future<Map<String, dynamic>> getWeatherFunction;

  final SizedBox firstCardSizedBox = const SizedBox(height: 20);
  final TextStyle styleHeader = const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 25,
  );

  Future<Map<String, dynamic>> getCurrentWeather() async {
    final url = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/forecast',
      {
        'q': 'Lagos, NGA',
        'appid': 'cde557ba79d618e6a02a39c27d3121a6', // API key
      },
    );
    try {
      final response = jsonDecode((await http.get(url)).body);
      if (response['cod'] != '200') {
        throw 'Sorry, An Unexpected Error Occurred';
      }
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  void initState() {
    super.initState();
    getWeatherFunction = getCurrentWeather();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(
          appBar: AppBar(
            title: const Text('Weather App'),
            centerTitle: true,
            actions: [
              IconButton(
                onPressed: () {
                  setState(() {
                    getWeatherFunction = getCurrentWeather();
                  });
                },
                icon: const Icon(Icons.refresh),
              )
            ],
          ),
          body: FutureBuilder(
            future: getWeatherFunction,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const LinearProgressIndicator();
              }

              if (snapshot.hasError) {
                return Text(snapshot.error.toString());
              }

              final snapshotData = snapshot.data!;
              final weatherData = snapshotData['list'][0];
              final temp = weatherData['main']['temp'];
              final weather = weatherData['weather'][0]['main'];

              IconData getWeatherIcon(String weather) {
                switch (weather.toLowerCase()) {
                  case 'clear':
                    return Icons.cloud;
                  case 'clouds':
                    return Icons.cloud;
                  case 'rain':
                    return Icons.water_drop;
                  case 'snow':
                    return Icons.ac_unit;
                  case 'thunderstorm':
                    return Icons.flash_on;
                  case 'drizzle':
                    return Icons.grain;
                  case 'fog':
                    return Icons.blur_on;
                  default:
                    return Icons.help_outline;
                }
              }

              return Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 200,
                      child: Card(
                        elevation: 7,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                children: [
                                  Text(
                                    '${temp}K',
                                    style: const TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  firstCardSizedBox,
                                  Icon(
                                    getWeatherIcon(weather),
                                    size: 50,
                                  ),
                                  firstCardSizedBox,
                                  Text(
                                    weatherData['weather'][0]['description'],
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    firstCardSizedBox,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Weather Forecast',
                          style: styleHeader,
                        ),
                        SizedBox(
                          height: 140,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              final rowForecast =
                                  snapshotData['list'][index + 1];
                              final time =
                                  DateTime.parse(rowForecast['dt_txt']);
                              return RowCard(
                                forecastTime: DateFormat('j').format(time),
                                forecastIcon: getWeatherIcon(
                                    rowForecast['weather'][0]['main']),
                                forecastNumber: rowForecast['main']['temp'],
                              );
                            },
                          ),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Additional Information',
                            style: styleHeader,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              AdditionalInfo(
                                icon: Icons.water_drop,
                                addInfoWeather: 'Humidity',
                                addInfoValue:
                                    weatherData['main']['humidity'].toDouble(),
                              ),
                              AdditionalInfo(
                                icon: Icons.air,
                                addInfoWeather: 'Wind-Speed',
                                addInfoValue: weatherData['wind']['speed'],
                              ),
                              AdditionalInfo(
                                icon: Icons.beach_access,
                                addInfoWeather: 'Pressure',
                                addInfoValue:
                                    weatherData['main']['pressure'].toDouble(),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          )),
    );
  }
}
