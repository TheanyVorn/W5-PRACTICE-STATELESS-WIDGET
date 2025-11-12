import 'package:flutter/material.dart';

enum City {
  phonPenh(
    'PhnomPenh',
    'Min 10.0°C\nMax 30.0°C',
    12.2,
    'assets/ex4/sunnyCloudy.png',
    Colors.purple,
  ),
  paris(
    'Paris',
    'Min 10.0°C\nMax 40.0°C',
    22.2,
    'assets/ex4/cloudy.png',
    Colors.cyan,
  ),
  rome(
    'Rome',
    'Min 10.0°C\nMax 40.0°C',
    45.2,
    'assets/ex4/sunny.png',
    Colors.red,
  ),
  toulouse(
    'Toulouse',
    'Min 11°C\nMax 40.0°C',
    45.2,
    'assets/ex4/cloudy.png',
    Colors.orange,
  );

  final String name;
  final String temps;
  final double current;
  final String image;
  final Color color;

  const City(this.name, this.temps, this.current, this.image, this.color);
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 40,
                color: Colors.blue,
                child: const Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: Icon(Icons.menu, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    for (var city in City.values)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [city.color, city.color.withOpacity(0.5)],
                              begin: Alignment.bottomRight,
                              end: Alignment.topLeft,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: city.color.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.white,
                                backgroundImage: AssetImage(city.image),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      city.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      city.temps,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${city.current}°C',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
