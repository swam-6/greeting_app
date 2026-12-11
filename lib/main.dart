
import 'package:flutter/material.dart';
import 'package:greeting_app/screens/greeting_screens.dart';

import 'package:greeting_app/screens/home_screen.dart';

import 'package:greeting_app/screens/details_screen.dart';
import 'package:greeting_app/screens/profile_screen.dart';

import 'package:get/get.dart';

void main() {
  runApp(const GreetingApp());
}

class GreetingApp extends StatelessWidget {
  const GreetingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Greeting App',

      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 0, 0, 0),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const HomeScreen(),

        '/greeting': (context) => const GreetingScreen(),

        '/details': (context) => const DetailsScreen(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == '/profile') {
          final args =
              settings.arguments as Map<String, String>;

          return MaterialPageRoute(
            builder: (context) => ProfileScreen(
              name: args['name']!,
              email: args['email']!,
            ),
          );
        }

        return null;
      },
    );
  }
}
